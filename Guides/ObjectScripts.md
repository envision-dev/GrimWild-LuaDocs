# Object Scripts

An Object Script continues a C++ class of the game in Lua: the game gives it to objects of that class, and its functions extend or override those of the class. `Basics.md` introduces Object Scripts under `Script Kinds`. This guide covers how to declare one, how overriding works, which objects get which scripts, and how long a script lives on its object. Scripts of widgets have their own chapter in `UserInterface.md`, under `Widget Scripts`.

## Declaring an Object Script

The first line of an Object Script declares it and names the C++ class it is written for:

```lua
local This, Super = WorldObjectScript(UObjectComponent) {}
```

Object Scripts extend three kinds of objects of the game, and each has its own declaration:

| Objects | Declared as | C++ class in the declaration |
| --- | --- | --- |
| world objects and their components | `WorldObjectScript(Class) {}` | `UWorldObject` or a C++ class derived from it |
| assets, such as options | `AssetScript(Class) {}` | `UGAssetBase` or a C++ class derived from it |
| widgets | `WidgetScript(Class) {}` | `UGUserWidget` or a C++ class derived from it |

The class in the declaration is written by its global name, such as `UObjectComponent`. A Blueprint class there raises an error.

The game runs the whole file once for every object it gives the script to. Each run is a script instance: it has its own `This`, its own locals and its own delegate listeners and timers. `require()` of an Object Script raises an error, because the file belongs to the objects it is given to, not to the script that requires it.

When the class of an object is neither the class in the declaration nor derived from it, the script does not run on that object. The object is created without it.

`This` of every script instance has two functions the game sets:

| Call | Returns |
| --- | --- |
| `This.GetObject()` | the object this script instance runs on |
| `This.GetEnv()` | the Env of the script |

Do not put fields named `GetObject` or `GetEnv` into `This`: a script that does so does not run on the object.

`Content/Lua/Templates/` has a template for each declaration: `WorldObjectScript.lua`, `AssetScript.lua` and `WidgetScript.lua`. Each template lists the overridable functions of its root class with a call to `Super`.

## Overriding Functions

An overridable function is a function of the class that Blueprints and Object Scripts can replace. In C++ terms, it is a `BlueprintNativeEvent` or a `BlueprintImplementableEvent`. The API Reference marks each overridable function with a line that shows how an Object Script defines it:

```lua
-- API Reference

---Overridable from Object Scripts: function This.BeginPlay() end
function UWorldObject:BeginPlay() end
```

To override the function, define it in your script under the same name:

```lua
-- Content/Lua/Game/Examples/ShoutOnBeginPlay.lua (example)

local This, Super = WorldObjectScript(UWorldObject) {}

function This.BeginPlay()
    Super.BeginPlay()
    LogInfo(This.GetObject():GetName() .. " has begun play")
end
```

Define overridable functions with a dot, in the top-level code of the file. The game reads them from `This` once, right after the file has run for the object. A function assigned to `This` later is not called by the game. `Dots and Colons` in `Basics.md` explains why a function defined with a colon stops the script from running on the object.

The code editor does not check the names of overridable functions: a misspelled one is an ordinary function of the script, and the game never calls it. Copy the definition from the line in the API Reference.

### Super

`Super.X(...)` calls the implementation of `X` closer to the start of the chain (see `The Chain` below): the previous script on the object that defines `X`, or, before the first one, the implementation of the class, Blueprint or C++.

Call `Super` in every overridable function you define, unless you mean to replace everything closer to the start of the chain. Without it, that logic does not run, including what C++ and the Blueprint of the class do there.

`Super` has only the overridable functions of the class. Call any other function on the object itself:

```lua
local Object = This.GetObject()
LogInfo(tostring(Object:IsWorldInstance()))
```

A call on the object, `This.GetObject():X()`, always starts from the end of the chain. Inside your own `X`, that call is recursion, not a call to the class: use `Super.X()` there.

### Returned Values

A returned value passes along the chain like the return value of any function. For example, an asset script that adds an entry to the list an option offers:

```lua
-- Content/Lua/Game/Examples/ExtraOptionEntry.lua (example)

local This, Super = AssetScript(UOptionData) {}

function This.GetAvailableOptions()
    local Options = Super.GetAvailableOptions()
    Options:Add("Extra entry")
    return Options
end
```

`Super.GetAvailableOptions()` returns a `TArray`, which `Containers.md` covers.

## The Chain

The chain of an object is the order of its implementations: C++ first, then the Blueprint of its class, then its script instances. The start of the chain is C++, and the end is the last script. The game calls an overridable function at the end of the chain, and `Super` moves toward the start.

The scripts of a world object or an asset come in this order:

1. Built-in scripts: the scripts listed in the data of its asset.
2. Scripts added by class, from the root class down to the class of the object. Scripts added to the same class keep the order of the mods.
3. Scripts added by asset, from the parent asset down to the asset of the object.
4. Individual scripts, given to that one object when it was created.

`Widget Scripts` in `UserInterface.md` gives the order for widgets.

Each script runs on an object at most once. When a require path comes up again in the chain, only its first place is used.

The scripts of an object are set when it is created. A script cannot be added to an object that exists or removed from it.

The game compiles the file of an Object Script once and keeps the result until the Env of the script unloads. A changed file therefore reaches neither the objects that exist nor the objects created afterwards. For a mod, the change takes effect once the enabled mods change.

### Built-in Scripts

Built-in scripts are part of the data of the game:

| Objects | List of Built-in scripts |
| --- | --- |
| world objects | `TemplateScripts` of their asset |
| assets | `AssetScripts` of the asset |
| widgets | `WidgetScripts` in the class defaults of the widget class |

### Added Scripts

A mod adds its scripts to the content of the game and of other mods from `SetupContent()` of its Main Module, which `ModLifecycle.md` covers:

| Function | Key |
| --- | --- |
| `AddWorldObjectScript(Key, Path)` | a C++ class derived from `UWorldObject`, or an `FPrimaryAssetId` |
| `AddAssetScript(Key, Path)` | a C++ class derived from `UGAssetBase`, or an `FPrimaryAssetId` |
| `AddWidgetScript(Key, Path)` | a C++ class derived from `UGUserWidget`, or the require path of a widget script |
| `RemoveWorldObjectScript(Key, Path)` | the same keys as `AddWorldObjectScript()` |
| `RemoveAssetScript(Key, Path)` | the same keys as `AddAssetScript()` |
| `RemoveWidgetScript(Key, Path)` | the same keys as `AddWidgetScript()` |

`Path` is the require path of the script. A class as the key covers objects of that class and of every class derived from it. An `FPrimaryAssetId` as the key covers that asset and the assets that inherit from it.

```lua
-- <mod folder>/Scripts/mymod/main.lua (example)

local This = MainModule {}

function This.SetupContent()
    AddAssetScript(UOptionData, "mymod.ExtraOptionEntry")
end

return This
```

These functions raise an error anywhere but in `SetupContent()`.

They declare what is added and removed, and the game applies every declaration once all enabled mods have loaded. Because of that:

- a mod can add a script of any enabled mod, above or below it in the list;
- a declaration whose script no loaded Env owns, or whose file does not exist, is skipped;
- the result of `Remove…` does not depend on the order of the mods: everything added, minus everything removed.

`Remove…` removes the script from that key whether a mod added it or the asset or the class lists it as a Built-in script. It does not remove Individual scripts. Removing a script of a mod that is not enabled does nothing, so a mod can remove scripts of a mod that may be missing.

When two mods add the same script to the same key, only the declaration of the mod higher in the list is used.

A script added to a root class, such as `UWorldObject` or `UGAssetBase`, runs on every object of that root, templates included, and every script instance costs time and memory when its object is created. Add scripts to the narrowest class or asset that does the job.

### Individual Scripts

Individual scripts are given to one world object when a script creates it:

```lua
local Params = FObjectCreationParams()
Params.IndividualScripts:Add("mymod.SpecialTree")

local Tree = GetGameWorld():CreateNewObject(SomeAssetId, Params)
```

Only the created object gets them. The objects created together with it from its template do not. A copy of a world object made in gameplay, such as the second half of a split stack of items, keeps the Individual scripts of the original.

Assets have no Individual scripts. `UserInterface.md` covers Individual scripts of widgets.

## Script Instances and Their Life

A script instance lives exactly as long as its object:

| Objects | The script instance is created | The script instance ends |
| --- | --- | --- |
| world objects | when the object is created, before `PostCreate()` | after `PreDestroy()`; for templates, when their asset unloads |
| assets | every time the asset loads, before `PostDataLoad()` | after `PreUnload()`, when the asset unloads |
| widgets | when the widget initializes, before `BuildWidgetTree()` | when the widget is garbage collected |

When the player leaves the world, every object of the world is destroyed and gets `PreDestroy()`. When the game quits, the objects are not destroyed, and Object Scripts do not get `PreDestroy()`.

When a script instance ends, its delegate listeners and timers are removed at once. Using it afterwards through `GetScript()` (see `Reaching Another Script` below), or calling its `Super`, raises an error.

### Templates

An asset of a world object holds a template: the object that world objects of that asset are created from. Templates are objects too. They get their scripts and run the overridable functions the game calls on them, such as `PostCreate()`. Class default objects run no scripts.

Logic that needs an object in the world belongs behind a check:

```lua
function This.BeginPlay()
    Super.BeginPlay()

    if not This.GetObject():IsWorldInstance() then
        return
    end

    -- Logic for the object in the world
end
```

### State of a Script Instance

The locals and fields of a script instance are not saved. Data that has to be saved goes into the Dynamic State of the object, which `DynamicState.md` covers. All scripts of one object share its Dynamic State, so give the properties names that other mods do not use, such as names that start with your mod id.

### Lifecycle Functions

Objects of the game have lifecycle functions that the game calls at fixed moments of their life:

| Class | Lifecycle functions |
| --- | --- |
| `UWorldObject` | `PostCreate()`, `BeginPlay()`, `GameTick()`, `PreDestroy()` |
| `UGAssetBase` | `PostDataLoad()`, `LoadComplete()`, `PreUnload()` |
| `UOptionData` | `ApplyChanges()` |

What the object needs to stay consistent is done by C++ outside these functions, so an override that does not call `Super` cannot break the object itself, only the logic of the class and of the scripts before it.

`GameTick()` counts game time, so it stops while the game is paused. It runs only while the object has it enabled: call `This.GetObject():SetGameTickEnabled(true)`, usually in `BeginPlay()`. Put the gameplay logic of a world object in `GameTick()`.

## Delegate Listeners and Timers of Script Instances

Delegate listeners, timers and routines that an Object Script adds belong to its script instance and are removed when the instance ends. `ScriptLifecycle.md` covers ownership under `Who Owns a Delegate Listener, a Timer or a Routine`.

Add delegate listeners in an overridable function such as `PostCreate()` or `BeginPlay()`, not in the top-level code. Then another mod can replace your function before you add it (see below).

## Reaching Another Script

`Object:GetScript(Path)` returns the script instance with that require path on the object, or `nil` when the object does not run that script. It works on world objects, assets and widgets. To check whether an object runs a script:

```lua
if SomeObject:GetScript("othermod.Plague") ~= nil then
    LogInfo("This object has the plague")
end
```

What `GetScript()` returns gives access to the fields of that script instance, for reading and writing. A function read from it runs as that script instance, so the delegate listeners and timers it adds belong to that instance. Once the object is destroyed, any use of it raises an error. It does not keep the object alive.

### Replacing a Function of Another Script

A script later in the chain can replace a function of an earlier script:

```lua
-- Content/Lua/Game/Examples/QuietPlague.lua (example)

local This, Super = WorldObjectScript(UWorldObject) {}

local Plague = This.GetObject():GetScript("othermod.Plague")
if Plague then
    Plague.OnInfected = function()
        -- Nothing: this mod keeps the plague silent
    end
end
```

This works only if the replacement happens before the other script adds its function to a delegate. The script instances of an object are created in chain order, before the game calls `PostCreate()`, and the game calls overridable functions at the end of the chain first. So replace in the top-level code, or in your `PostCreate()` before its call to `Super`.

Replacing a function of another script, like an override without `Super`, removes logic that another mod relies on. Do it only on purpose. When the mod that replaces it is disabled, the original function works again once the enabled mods change.

## Assets

An asset loads in this order:

1. The data of the asset is read, and then the modification files of the mods are applied.
2. The script instances of the asset are created.
3. `PostDataLoad()`: the asset prepares itself, in C++, its Blueprint and its scripts.
4. Listeners added with `UGAssetLib.BindEventOnAssetEditAllowed()` run: code outside the asset may edit it.
5. `LoadComplete()`: the asset computes what depends on its final data.

After `LoadComplete()`, the data of the asset does not change.

A value that an asset computes for itself, in `PostDataLoad()` or later, is changed by an asset script that overrides that computation. A listener that writes the value in step 4 is overwritten when the asset computes it again.

Some assets, such as many options, are Blueprint classes. The game uses the class default object of such a Blueprint as the asset, and asset scripts work on it the same way as on any other asset.

## Lua Classes

Object Scripts extend classes of the game. For a hierarchy of your own, such as magic abilities with several variants, write classes in plain Lua. For example, with functions that fill a table, where the variant keeps the base version of a function in a local:

```lua
-- Content/Lua/Game/Examples/Abilities.lua (example)

local This = Module {}

function This.MakeAbility(Name)
    local Ability = {}

    function Ability.GetDamage()
        return 10
    end

    function Ability.Describe()
        return Name .. " deals " .. Ability.GetDamage()
    end

    return Ability
end

function This.MakeFireball()
    local Ability = This.MakeAbility("Fireball")

    local BaseGetDamage = Ability.GetDamage
    function Ability.GetDamage()
        return BaseGetDamage() * 2
    end

    return Ability
end

return This
```

`This.MakeFireball().Describe()` returns `"Fireball deals 20"`: `Describe()` calls `GetDamage()` through the table, so it runs the version of the variant. Classes on metatables with `self` work as well.

## When an Object Script Does Not Run

The script does not run on an object, and the object is created without it, when:

- its first line is not the declaration;
- the class of the object does not match the declaration;
- the declaration names a Blueprint class, or a class of another root;
- an overridable function is defined with a colon, or with a first parameter named `self`;
- it replaces `GetObject` or `GetEnv`;
- its top-level code raises an error;
- no loaded Env owns its require path.

An error inside an overridable function ends that call only. The script instance keeps running, and the next call runs the function again.

## See Also

- `Basics.md`: Script Kinds, and dots and colons.
- `ModLifecycle.md`: `SetupContent()` and the order in which the enabled mods load.
- `UserInterface.md`: Widget Scripts.
- `ScriptLifecycle.md`: who owns delegate listeners, timers and routines.
- `DynamicState.md`: data that a world object keeps.
