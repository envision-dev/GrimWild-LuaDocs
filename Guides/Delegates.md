# Delegates

To react to something in the game, a Script adds a listener to a delegate. A delegate is a field on a `UObject` that the game broadcasts when that thing happens. A listener is a function, called the callback, that runs on every broadcast.

Every delegate in the game works the same way, whether it was declared in C++, in a Blueprint, or by the engine itself. There is one API, and this page covers all of it.

## What a Callback Receives

A callback receives the arguments listed after `fun` in the delegate's type. For example, `UGameWorld.OnGameSpeedChanged`, which fires when the game speed changes, sends one number:

```lua
---@field public OnGameSpeedChanged MulticastDelegate|fun(NewTimeSpeed: number)
```

So its callback takes one parameter:

```lua
local function OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

GetGameWorld().OnGameSpeedChanged:Add(OnSpeedChanged)
```

A callback is defined with a dot, never with a colon; `Basics.md` explains why under `Dots and Colons`. A callback whose first parameter is named `self` is refused. The same check applies to a callback passed into a function parameter.

## Multicast Delegates: Several Listeners

A multicast delegate can have any number of listeners at once; a broadcast calls all of them. Most delegates are of this kind. The API Reference names the type `MulticastDelegate`.

| Call | What it does |
| --- | --- |
| `Delegate:Add(Callback)` | Adds a listener. Returns a `MulticastDelegateHandle`. |
| `Delegate:Remove(Callback)` | Removes that callback's listener. Returns how many were removed. |
| `Delegate:Broadcast(...)` | Calls every listener, with the arguments the signature calls for. |
| `Delegate:IsBound()` | Whether anything is listening, script, C++ or Blueprint. |
| `Delegate:RemoveLuaListeners()` | Removes every script listener, whichever Script added it. Returns how many. |
| `Delegate:RemoveAll()` | Removes every listener: script, C++ and Blueprint alike. Returns nothing. |

Adding the same function to the same delegate twice gives one listener, and one broadcast calls it once.

`Remove()` needs the same function value that was passed to `Add()`. A callback written inline has no name to pass, so `Remove()` cannot reach it.

## The Handle

`Add()` returns a `MulticastDelegateHandle`. It has one use: removing the one listener that `Add()` call created.

| Call | What it does |
| --- | --- |
| `Handle:Remove()` | Removes the listener this handle came from. Returns nothing. |

For example, a callback written inline, removed later through its handle:

```lua
local GameWorld = GetGameWorld()

local SpeedHandle = GameWorld.OnGameSpeedChanged:Add(function(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end)

SpeedHandle:Remove()
```

`Remove()` on a handle is safe to call without checking first; a listener that is already removed is left as it is.

## Single-Cast Delegates: Only One Listener

Some delegates hold only one listener. The API Reference names the type `Delegate`.

| Call | What it does |
| --- | --- |
| `Delegate:Bind(Callback)` | Binds the callback, replacing any previous listener. |
| `Delegate:Unbind()` | Removes the bound listener, whoever bound it. |
| `Delegate:IsBound()` | Whether a listener is bound, script, C++ or Blueprint. |
| `Delegate:Execute(...)` | Calls the listener. The single-listener counterpart of `Broadcast()`. |
| `Delegate:RemoveLuaListeners()` | Removes the listener if a Script bound it, leaving a C++ or Blueprint one in place. Returns how many. |

`Bind()` returns no handle, so `Unbind()` is the only way to remove the listener. Binding, unbinding and binding again works, in any order and any number of times.

### Bind() Replaces Silently

`Bind()` replaces whatever was in the slot, and nothing reports it: neither the Script binding nor the one being replaced can tell. The replaced listener may belong to C++, to a Blueprint or to another Script, and the game logic behind it stops running.

`IsBound()` reports every listener, C++ and Blueprint ones included, so checking it before `Bind()` tells you whether the slot is already taken. For example:

```lua
local This = BeginModule {}

function This.OnFinished()
    LogInfo("Finished")
end

function This:OnConstruct()
    if not SomeObject.OnFinished:IsBound() then
        SomeObject.OnFinished:Bind(This.OnFinished)
    end
end

return This
```

`Unbind()` leaves the slot empty. It does not restore a listener your `Bind()` replaced earlier, and neither does unloading your Module: both clear the slot.

### Single-Cast Delegate Parameters

A C++ function can take a callback as a parameter, for example to call it later when something changes. The API Reference writes such a parameter as `fun(...)`, and you pass a function:

```lua
---@param Handle FDynamicStateHandle
---@param PropertyName string
---@param PropertyType EStatePropertyType
---@param Event fun()
---@return boolean
function UDynamicStateLib.BindOnValueChanged(Handle, PropertyName, PropertyType, Event) end
```

The callback follows every rule on this page, and it belongs to a Module the same way a listener added with `Add()` does. `DynamicState.md` shows this function in use.

## Removing Listeners

From the narrowest to the widest:

| Call | Delegate type | Removes | Returns |
| --- | --- | --- | --- |
| `Handle:Remove()` | multicast | the one listener that handle came from | nothing |
| `Delegate:Remove(Callback)` | multicast | that callback's listener on that delegate | how many |
| `Delegate:Unbind()` | single-cast | the one listener | nothing |
| `This:RemoveModuleListenersFrom(Delegate)` | both | every listener your Module owns on that delegate | how many |
| `This:RemoveModuleListeners()` | both | every listener your Module owns, on every delegate | how many |
| `Delegate:RemoveLuaListeners()` | both | every script listener on that delegate, whichever Script added it | how many |
| `Delegate:RemoveAll()` | multicast | every listener on that delegate, script, C++ and Blueprint alike | nothing |

Prefer the handle and the Module-scoped calls. They touch only what you added.

`RemoveAll()` clears a shared field: the same delegate carries listeners of the game, of your mod and of other mods at once, so clearing it disables logic that has nothing to do with your Script.

`RemoveLuaListeners()` is a development tool, for clearing script listeners before testing something, not for everyday code.

`RemoveModuleListenersFrom(nil)` raises an error; `nil` never means "remove everything".

Which listeners count as your Module's is decided by where the callback was written. `ScriptLifecycle.md` covers this under `Who Owns a Listener, a Timer or a Routine`.

## When a Listener Is Removed Automatically

| Event | Listeners removed |
| --- | --- |
| a Module is unloaded, by `Unload()`, by a reload, with its Owner, or at the end of the session | every listener the Module owns |
| an Owner is unloaded | also every listener of that Owner's Plain Scripts |
| the `UObject` that has the delegate is destroyed | every listener on that delegate |

Removal on unload happens at that moment; nothing waits for a garbage collection. That is where listeners differ from `RefObject()`, which `ObjectsAndValues.md` covers.

A Module therefore does not need to remove its own listeners in `OnDestruct()`: the game removes them right after `OnDestruct()` returns. While `OnDestruct()` runs, they are still registered but no longer called, so a `Broadcast()` from there reaches other Modules' listeners and not the Module's own. Removing or counting them there with `This:RemoveModuleListeners()` works and returns the real number.

Every delegate method raises an error when the `UObject` that has the delegate has already been destroyed. Read the delegate from a live object each time you need it.

## Delegates Reached Through a Returned Struct

A function that returns a struct returns a copy of it. A delegate inside that copy is a copy too, and a listener added to it is added to something that is discarded right away.

```lua
-- WRONG: adds a listener to a copy that is discarded on the same line
SomeObject:GetSomeDelegate():Add(This.OnSomething)
```

The wrong version reports success, never calls back, and nothing appears in the log. Read a delegate through a field of a live object instead:

```lua
-- CORRECT: the field is the original
SomeObject.SomeDelegate:Add(This.OnSomething)
```

For the same reason, do not keep a delegate in a variable longer than the object you read it from. A delegate inside a struct has no `UObject` to check, so using it after the struct it lives in no longer exists is not caught at all.

## See Also

- `Basics.md`: the short version, and listeners from a Plain Script.
- `ScriptLifecycle.md`: which Module owns a listener, and what unloading removes.
- `ObjectsAndValues.md`: the copy rule in full, and how long a `UObject` lives.
- `DynamicState.md`: reacting to a property changing.
