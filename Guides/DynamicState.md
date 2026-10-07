# Dynamic State

A Dynamic State holds named properties on a game object. It is where the game keeps per-object data that was not decided when the class was written, and the place for data that has to outlive a Script's Owner or the session.

## What Is in One

A state holds properties, each with a name and one of three types:

| Type | Holds |
| --- | --- |
| `EStatePropertyType.Numeric` | a number |
| `EStatePropertyType.Name` | a name, the engine's short interned string |
| `EStatePropertyType.String` | a string |

The name and the type together identify a property. A numeric property called `Health` and a string property called `Health` are two different properties in the same state.

## Reaching a State

A state is reached through a state handle, an `FDynamicStateHandle`. A world object returns one directly:

```lua
local StateHandle = SomeWorldObject:GetStateHandle()
```

Everything else goes through `UDynamicStateLib`, a library of static functions that all take the state handle as their first argument:

```lua
local StateHandle = SomeWorldObject:GetStateHandle()

UDynamicStateLib.SetValue_Numeric(StateHandle, "Health", 100)
local Health = UDynamicStateLib.GetValue_Numeric(StateHandle, "Health")
```

A state handle does not keep its state alive. The state belongs to the object, and when the object is destroyed the handle stops working: every call with it does nothing, and a getter returns the default for its type. Check a handle kept across frames before using it:

```lua
if UDynamicStateLib.IsHandleAlive(StateHandle) then
    UDynamicStateLib.SetValue_Numeric(StateHandle, "Health", 100)
end
```

## Reading and Writing

| Call | What it does |
| --- | --- |
| `UDynamicStateLib.SetValue_Numeric(StateHandle, PropertyName, NewValue)` | writes a number |
| `UDynamicStateLib.SetValue_Name(StateHandle, PropertyName, NewValue)` | writes a name |
| `UDynamicStateLib.SetValue_String(StateHandle, PropertyName, NewValue)` | writes a string |
| `UDynamicStateLib.GetValue_Numeric(StateHandle, PropertyName)` | returns a number |
| `UDynamicStateLib.GetValue_Name(StateHandle, PropertyName)` | returns a name |
| `UDynamicStateLib.GetValue_String(StateHandle, PropertyName)` | returns a string |
| `UDynamicStateLib.Contains(StateHandle, PropertyName, Type)` | returns whether the property exists |
| `UDynamicStateLib.GetPropertyType(StateHandle, PropertyName)` | returns the type, or `EStatePropertyType.None` when nothing of that name exists |
| `UDynamicStateLib.Remove(StateHandle, PropertyName, Type)` | removes the property |

Writing a property that does not exist yet creates it. There is no separate call to add one.

Reading a property that does not exist writes a warning to the log and returns the default for the type: zero, `None`, or an empty string. Where the difference between absent and zero matters, ask with `Contains()` first:

```lua
if UDynamicStateLib.Contains(StateHandle, "Health", EStatePropertyType.Numeric) then
    local Health = UDynamicStateLib.GetValue_Numeric(StateHandle, "Health")
    LogInfo("Health is " .. tostring(Health))
end
```

## Looking Around a State

`UDynamicStateLib.GetPropertyNames(StateHandle, Type)` lists the properties of one type. It returns a `TArray`, which `Containers.md` covers; `pairs()` walks it:

```lua
local Names = UDynamicStateLib.GetPropertyNames(StateHandle, EStatePropertyType.Numeric)

for Index, Name in pairs(Names) do
    local Value = UDynamicStateLib.GetValue_Numeric(StateHandle, Name)
    LogInfo(Name .. " = " .. tostring(Value))
end
```

| Call | Returns |
| --- | --- |
| `UDynamicStateLib.GetValueAsString(StateHandle, PropertyName, Type)` | any property as text, which saves picking the right getter when you are only printing |
| `UDynamicStateLib.SetValueFromString(StateHandle, PropertyName, Type, NewValue)` | nothing; its counterpart, writing from text |
| `UDynamicStateLib.DebugState(StateHandle)` | the whole state as one string |

## Reacting to a Change

`UDynamicStateLib.BindOnValueChanged(StateHandle, PropertyName, PropertyType, Event)` adds a listener to one property. For example:

```lua
-- HealthWatcher.lua, a complete Module; SomeWorldObject stands for any world object

local This = BeginModule {}

local function OnHealthChanged()
    LogInfo("Health is now " .. tostring(UDynamicStateLib.GetValue_Numeric(This.StateHandle, "Health")))
end

function This:OnConstruct()
    This.StateHandle = SomeWorldObject:GetStateHandle()
    UDynamicStateLib.BindOnValueChanged(This.StateHandle, "Health", EStatePropertyType.Numeric, OnHealthChanged)
end

return This
```

The callback receives nothing. It is not told which property changed, what the new value is, or what the old one was, so it reads the value itself. That also means one callback cannot serve several properties: watching three properties needs three functions, each knowing which one it is about.

The callback follows every rule `Delegates.md` gives for callbacks, and it belongs to the Module where it is written, like any listener. Unloading the Module removes it, so `OnDestruct()` does not need to.

`UDynamicStateLib.UnbindOnValueChanged()` takes the same arguments and removes the listener. It needs the same function value that was passed in, so a callback written inline cannot be removed this way. Its return value reports whether the property exists, not whether a listener was removed; there is no way to tell the latter.

## Flags

Each property carries flags. The one that matters to a Script is `SaveToDisk`, which decides whether the property is written into the save file. A property without it lives only as long as the object does in this session.

```lua
local Flags = UDynamicStateLib.GetFlags(StateHandle, "Health", EStatePropertyType.Numeric)

UDynamicStateLib.SetFlags(StateHandle, "Health", EStatePropertyType.Numeric, EStatePropertyFlags.SaveToDisk)
```

`SetFlags()` replaces the whole set rather than adding to it, and it does not notify the property's listeners.

## Where a Script's Own Data Goes

| The data has to survive | Keep it in |
| --- | --- |
| only while the Module is loaded | a field of `This` or a local of the file |
| a reload of the same Script | the Owner's globals, as `ScriptLifecycle.md` shows under `Keeping Data Across a Reload` |
| the Owner being unloaded, or the end of the session | a Dynamic State, on a property with `SaveToDisk` for the latter |

[TEMPORARY] A mod does not have a Dynamic State of its own yet. Until it does, data that has to outlive the mod's Owner goes onto an object in the world.

## Game Options

Player-set options are reached with `GetGameOptions()`. They are a separate system from the states on world objects; the API Reference lists what `UGameOptions` offers.

## See Also

- `ScriptLifecycle.md`: what a reload does, and keeping data across one.
- `Delegates.md`: callbacks in full, including the rules the change listener follows.
- `Containers.md`: the `TArray` that `GetPropertyNames()` returns.
