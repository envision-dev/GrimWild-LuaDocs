# Delegates

`Basics.md` explains what delegates, listeners and callbacks are, how to add and remove listeners, and how to define callbacks.

Every delegate in the game works the same way, whether it was declared in C++, in a Blueprint, or by the engine itself. There is one API, and this page covers the part of it that `Basics.md` leaves out.

## Multicast Delegates

Besides the calls `Basics.md` covers, a multicast delegate has:

| Call | What it does |
| --- | --- |
| `Delegate:RemoveLuaListeners()` | Removes every script listener, whichever script added it. Returns how many. |
| `Delegate:RemoveAll()` | Removes every listener: script, C++ and Blueprint alike. Returns nothing. |

`Removing Listeners` below says when to use them.

## Single-Cast Delegates

Besides the calls `Basics.md` covers, a single-cast delegate has:

| Call | What it does |
| --- | --- |
| `Delegate:RemoveLuaListeners()` | Removes the listener if a script bound it, leaving a C++ or Blueprint one in place. Returns how many. |

`Unbind()` removes the listener whoever bound it. Binding, unbinding and binding again works, in any order and any number of times.

### Bind() Replaces Silently

`Bind()` replaces whatever was in the slot, and nothing reports it: neither the script binding nor the one being replaced can tell. The replaced listener may belong to C++, to a Blueprint or to another script, and the game logic behind it stops running.

Tip: `IsBound()` reports every listener, C++ and Blueprint ones included, so checking it before `Bind()` tells you whether the slot is already taken. For example:

```lua
local This = Module {}

function This.OnFinished()
    LogInfo("Finished")
end

function This.OnLoad()
    if not SomeObject.OnFinished:IsBound() then
        SomeObject.OnFinished:Bind(This.OnFinished)
    end
end

return This
```

`Unbind()` leaves the slot empty. It does not restore a listener your `Bind()` replaced earlier, and neither does unloading your Module: both clear the slot.

### Single-Cast Delegate Parameters

C++ functions can take a callback as a parameter, for example to call it later when something changes. The API Reference writes that parameter as `fun(...)`, and you pass a function:

```lua
---@param Handle FDynamicStateHandle
---@param PropertyName string
---@param PropertyType EStatePropertyType
---@param Event fun()
---@return boolean
function UDynamicStateLib.BindOnValueChanged(Handle, PropertyName, PropertyType, Event) end
```

The callback belongs to its script the same way a listener added with `Add()` does. `DynamicState.md` shows this function in use.

## Values a Callback Returns

Some delegates expect a value back: their signature in the API Reference ends with a returned type, such as `fun(): UWidget`. The value the callback returns reaches the code that called the delegate. `nil` leaves the default value of the caller in place, so a callback can decline. For example, the tooltip callback of a widget returns the tooltip widget, or `nil` when it has nothing to show (see `Tooltips` in `UserInterface.md`).

A returned value of a type the signature cannot take leaves the default value in place too.

## Removing Listeners

From the narrowest to the widest:

| Call | Delegate type | Removes | Returns |
| --- | --- | --- | --- |
| `Handle:Remove()` | multicast | the one listener that handle came from | nothing |
| `Delegate:Remove(Callback)` | multicast | the listener of that callback on that delegate | how many |
| `Delegate:Unbind()` | single-cast | the one listener | nothing |
| `This.RemoveModuleListenersFrom(Delegate)` | both | every listener your Module owns on that delegate | how many |
| `This.RemoveModuleListeners()` | both | every listener your Module owns, on every delegate | how many |
| `Delegate:RemoveLuaListeners()` | both | every script listener on that delegate, whichever script added it | how many |
| `Delegate:RemoveAll()` | multicast | every listener on that delegate, script, C++ and Blueprint alike | nothing |

Prefer the handle and the Module-scoped calls. They touch only what you added.

`RemoveAll()` clears a shared field: the same delegate carries listeners of the game, of your mod and of other mods at once, so clearing it disables logic that has nothing to do with your script.

`RemoveLuaListeners()` is a development tool, for clearing script listeners before testing something, not for everyday code.

`RemoveModuleListenersFrom(nil)` raises an error: `nil` never means "remove everything".

Which listeners belong to your Module is decided by where the callback is defined. `ScriptLifecycle.md` covers this under `Who Owns a Delegate Listener, a Timer or a Routine`.

## When a Listener Is Removed Automatically

| Event | Listeners removed |
| --- | --- |
| a Module is unloaded, by `Unload()`, by a reload, with its Env, or when the game quits | every listener the Module owns |
| a script instance of an Object Script ends | every listener the script instance owns |
| an Env is unloaded, which for a mod happens whenever the enabled mods change | also every listener of the Plain Scripts of that Env |
| the `UObject` that has the delegate is destroyed | every listener on that delegate |

Removal on unload happens at that moment, without waiting for a garbage collection. That is where listeners differ from `RefObject()`, which `ObjectsAndValues.md` covers.

Modules therefore do not need to remove their own listeners in `OnUnload()`: the game removes them right after `OnUnload()` returns. While `OnUnload()` runs, they are still registered but no longer called, so a `Broadcast()` from there calls the listeners of other Modules but not those of the unloading Module. Removing or counting them there with `This.RemoveModuleListeners()` works and returns the real number.

Every delegate method raises an error when the `UObject` that has the delegate has already been destroyed. Read the delegate from a live `UObject` each time you need it.

## Delegates in a Returned Struct

Functions that return a struct return a copy of it. A delegate inside that copy is a copy too, and a listener added to it is added to something that is destroyed right away.

```lua
-- WRONG: the delegate is read from a returned copy
SomeObject:GetSomeDelegate():Add(This.OnSomething)
```

The wrong version raises no error and never calls back. Read a delegate through a field of a live `UObject` instead:

```lua
-- CORRECT: the field is the original
SomeObject.SomeDelegate:Add(This.OnSomething)
```

For the same reason, do not keep a delegate in a variable longer than the `UObject` or struct you read it from. Delegates inside a struct have no `UObject` to check, so using them after the struct that holds them is destroyed is not caught at all.

## See Also

- `Basics.md`: adding and removing listeners, defining callbacks, and listeners from a Plain Script.
- `ScriptLifecycle.md`: which Module owns a listener, and what unloading removes.
- `ObjectsAndValues.md`: the copy rule in full, and how long a `UObject` lives.
- `DynamicState.md`: reacting to a property changing.
