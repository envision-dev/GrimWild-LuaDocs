# Dynamic State

A Dynamic State holds named properties on an object of the game. World objects, assets and widgets each have one: every class that implements `UDynamicStateHolder` in the API Reference. The game keeps there the data of each object that was not decided when its class was written, and scripts keep there data that has to outlive their Env or has to be saved.

## What Is in One

A state holds properties, each with a name and a type:

| Type | Holds |
| --- | --- |
| `EStatePropertyType.Numeric` | a number |
| `EStatePropertyType.Name` | an `FName`, the engine type for short interned strings |
| `EStatePropertyType.String` | a string |

The name and the type together identify a property. A numeric property called `Health` and a string property called `Health` are two different properties in the same state.

## Getting a State Handle

Scripts work with a state through a state handle, an `FDynamicStateHandle`. `GetStateHandle()` of the object returns it:

```lua
local StateHandle = SomeWorldObject:GetStateHandle()
```

Everything else goes through `UDynamicStateLib`, a library of static functions that all take the state handle as their first argument:

```lua
local StateHandle = SomeWorldObject:GetStateHandle()

UDynamicStateLib.SetValue_Numeric(StateHandle, "Health", 100)
local Health = UDynamicStateLib.GetValue_Numeric(StateHandle, "Health")
```

A state handle does not keep its state alive. The state belongs to the object, and when the object is destroyed, the handle stops working: every call with it does nothing, and getters return the default for their type. Check handles kept across frames before using them:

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

Reading a property that does not exist returns the default for the type: zero, `None`, or an empty string. Where the difference between absent and zero matters, ask with `Contains()` first:

```lua
if UDynamicStateLib.Contains(StateHandle, "Health", EStatePropertyType.Numeric) then
    local Health = UDynamicStateLib.GetValue_Numeric(StateHandle, "Health")
    LogInfo("Health is " .. tostring(Health))
end
```

## Listing Properties

`UDynamicStateLib.GetPropertyNames(StateHandle, Type)` lists the properties of one type. It returns a `TArray` (see `Containers.md`), and `pairs()` iterates over it:

```lua
local Names = UDynamicStateLib.GetPropertyNames(StateHandle, EStatePropertyType.Numeric)

for Index, Name in pairs(Names) do
    local Value = UDynamicStateLib.GetValue_Numeric(StateHandle, Name)
    LogInfo(Name .. " = " .. tostring(Value))
end
```

| Call | Returns |
| --- | --- |
| `UDynamicStateLib.GetValueAsString(StateHandle, PropertyName, Type)` | any property as text, for printing without picking the getter of its type |
| `UDynamicStateLib.SetValueFromString(StateHandle, PropertyName, Type, NewValue)` | nothing: it writes the property from text |
| `UDynamicStateLib.DebugState(StateHandle)` | the whole state as one string |

## Reacting to a Change

`UDynamicStateLib.BindOnValueChanged(StateHandle, PropertyName, PropertyType, Event)` adds a listener to one property. For example:

```lua
-- Content/Lua/Game/Examples/HealthWatcher.lua (example)
-- SomeWorldObject stands for any world object

local This = Module {}

local function OnHealthChanged()
    LogInfo("Health is now " .. tostring(UDynamicStateLib.GetValue_Numeric(This.StateHandle, "Health")))
end

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    This.StateHandle = SomeWorldObject:GetStateHandle()
    UDynamicStateLib.BindOnValueChanged(This.StateHandle, "Health", EStatePropertyType.Numeric, OnHealthChanged)
end

return This
```

The callback receives nothing. It is not told which property changed, what the new value is, or what the old one was, so it reads the value itself. That also means one callback cannot serve several properties: watching three properties needs three functions, each knowing which one it is about.

The callback belongs to the script where it is defined, like any listener. Unloading the Module removes it, so `OnUnload()` does not need to.

`UDynamicStateLib.UnbindOnValueChanged()` takes the same arguments and removes the listener. It needs the same function value that was passed in, so callbacks defined inline cannot be removed this way. Its return value reports whether the property exists, not whether a listener was removed, and there is no way to tell the latter.

## Flags

Each property carries flags. The one that matters to scripts is `SaveToDisk`, which decides whether the property of a world object is written into the save file. A property without it exists only as long as its object in this game session.

```lua
local Flags = UDynamicStateLib.GetFlags(StateHandle, "Health", EStatePropertyType.Numeric)

UDynamicStateLib.SetFlags(StateHandle, "Health", EStatePropertyType.Numeric, EStatePropertyFlags.SaveToDisk)
```

`SetFlags()` replaces the whole set rather than adding to it, and it does not notify the listeners of the property.

## Where Scripts Keep Their Data

| The data has to survive | Keep it in |
| --- | --- |
| only while the Module is loaded | a field of `This` or a local of the file |
| a reload of the same script | fields of `_ENV`, as `ScriptLifecycle.md` shows under `Keeping Data Across a Reload` |
| the Env being unloaded | a Dynamic State |
| saving the game | a Dynamic State of a world object, on a property with `SaveToDisk` |

[TEMPORARY] A mod does not have a Dynamic State of its own yet. Until it does, data that has to outlive the Env of the mod goes onto a world object.

## Object Scripts and Dynamic State

The locals and fields of an Object Script are not saved. An Object Script that needs saved data keeps it in the Dynamic State of its object, `This.GetObject():GetStateHandle()`. All scripts of one object share that Dynamic State, and so do the game and every mod. Give the properties of your mod names that no one else uses, such as names that start with your mod id.

The Dynamic State of a widget is never saved.

## Game Options

`GetGameOptions()` returns the options the player sets. They are a separate system from Dynamic State, and the API Reference lists what `UGameOptions` offers.

## See Also

- `ScriptLifecycle.md`: what a reload does, and keeping data across one.
- `Delegates.md`: callbacks in full, including the rules the change listener follows.
- `Containers.md`: the `TArray` that `GetPropertyNames()` returns.
