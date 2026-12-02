# Basics.md (черновик)

 · 

Grim Wild is written in C++ and runs on Unreal Engine 5.3.2. Part of its source code is exported to Lua 5.4.3, so you can write scripts using the game's own types and functions.

This page explains what you need to know before writing any script: how scripts run, how long they live and how they work with the objects and events of the game. Every other guide builds on this foundation and goes deeper into one subject; the table of guides in README.md lists them.

## Script Kinds

A script is Lua code the game runs: a `.lua` file, or code executed in the console with `lua.do`. There are several Script Kinds, each designed for its own use case:

- **Plain Script**: regular Lua code. Every `require()` runs the file again and gets its own copy of what it returns.
- **Module**: code and state shared by the whole game for as long as the Module is loaded.
    - **Main Module**: a special Module that the game loads itself as the entry point of a mod.

- **Object Script**: Lua code that extends or overrides a C++ class of the game. Every object gets its own copy of the script, called a script instance.

| Kind | Declared as | Run by | Exists as | Lives until |
| --- | --- | --- | --- | --- |
| Plain Script | regular Lua code | `require()` in another script; `lua.do` in the console | one per run | the run ends, but its return value lives as long as a variable holds it |
| Module | `Module {}` | the first `require()` (every `require()` after it returns the same table) | one per game | it is unloaded |
| Main Module | `MainModule {}` in `main.lua` | the game, when the mod loads | one per mod | the mod is unloaded |
| Object Script | `WorldObjectScript(``Class) {}` `AssetScript(``Class) {}` `WidgetScript(``Class) {}` | the game, when an object is created | one per object | the object is destroyed |

### Plain Scripts

Plain Scripts run on every `require()`. Each run is a separate copy with its own state and return value.

#### Example

```
-- Content/Lua/Game/Examples/ReportPawnClass.lua (example)

local PlayerPawn = GetPlayerPawn()

if PlayerPawn then
    LogInfo("Player pawn class: " .. PlayerPawn:GetClass():GetName())
else
    LogWarn("No player pawn in this world")
end
```

Running it from another script:

```lua
-- Content/Lua/Game/Examples/OtherScript.lua (example)

require("Game.Examples.ReportPawnClass") -- the file runs now

-- The run has finished, and its state was not kept. The next require() runs the file again.
```

### Modules

A Module is a script whose table is shared across the game: while the Module is loaded, every `require()` of it from any script returns the same table.

#### Example

```lua
-- Content/Lua/Game/Examples/Counter.lua (example)

local This = Module {}

local Count = 0

function This.Increment()
    Count = Count + 1
end

function This.GetCount()
    return Count
end

return This
```

A script that increments the counter twice:

```lua
-- Content/Lua/Game/Examples/FirstScript.lua (example)

local Counter = require("Game.Examples.Counter") -- keeps the Module in a variable

Counter.Increment()
Counter.Increment()
```

Another script that runs later and reads the count:

```lua
-- Content/Lua/Game/Examples/SecondScript.lua (example)

local Counter = require("Game.Examples.Counter")

LogInfo("Count: " .. Counter.GetCount()) -- writes "Count: 2": both scripts work with the same Module
```

#### Module Template

Below is a Module template with every function the game calls.

```lua
-- A complete Module template

local This = Module {}

---Called by the game once, when the Module loads.
function This.OnLoad()
    This.SetTickEnabled(true) -- Ticking is off by default; this line turns OnTick() on
end

---Called by the game once per frame, while ticking is enabled.
---@param DeltaTime number seconds since the previous frame
function This.OnTick(DeltaTime)
end

---Called by the game each time the player enters a world, once its HUD exists.
---@param WorldType EGameWorldType the Gameplay map or the Main Menu
function This.OnEnterWorld(WorldType)
end

---Called by the game each time the player is about to leave the world.
---@param WorldType EGameWorldType the Gameplay map or the Main Menu
function This.OnPreLeaveWorld(WorldType)
end

---Called by the game once, when this Module is being unloaded.
function This.OnUnload()
end

-- Your own fields and functions go here

return This
```

Every function in the template above is optional, and the game skips the ones a Module does not define. Only `Module { ... }` and `return This` are required, because they make the file a Module. The smallest complete Module:

```lua
local This = Module {}

-- Your own fields and functions go here

return This
```

Name the table `This` in every Module.

Do not put a `---@class` line above `Module`: the code editor already completes the fields of the Module, in this file and in the files that require it.

#### Functions the Game Calls

The game calls these functions of a Module at fixed moments, so a Module defines the ones it needs to react to:

| Function | When the game calls it | Purpose |
| --- | --- | --- |
| `This.OnLoad()` | Every time the Module loads, including when it is reloaded. | technical setup, such as starting timers |
| `This.OnTick(DeltaTime)` | Every frame while ticking is enabled. | work that has to happen every frame |
| `This.OnEnter``World(WorldType)` | Each time the player enters the Gameplay map or the Main Menu, once the HUD exists. Also right after `OnLoad()` if the Module loads while the player is already there. | world setup, such as creating widgets and adding listeners to objects in it |
| `This.OnPreLeave``World(WorldType)` | Each time the player is about to leave the world, while its objects and HUD still exist. Also right before `OnUnload()` if the Module unloads while the player is still there. | undo what `OnEnter``World()` set up, except delegate listeners, timers and routines, which the game removes automatically |
| `This.OnUnload()` | When the Module is being unloaded. | undo what `OnLoad()` set up, except delegate listeners, timers and routines, which the game removes automatically |

Use the HUD, the player controller and the world only between `OnEnter``World()` and `OnPreLeave``World()`. `ScriptLifecycle.md` covers both functions.

An example of a Module that slows the game down on the Gameplay map for as long as the Module is loaded:

```lua
-- Content/Lua/Game/Examples/SlowMotion.lua (example)
-- While this Module is loaded, the Gameplay map runs at half speed

local This = Module {}

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    if WorldType ~= EGameWorldType.Gameplay then
        return
    end

    local GameWorld = GetGameWorld()
    This.PreviousSpeed = GameWorld:GetGameSpeed()
    GameWorld:SetGameSpeed(0.5)
end

---@param WorldType EGameWorldType
function This.OnPreLeaveWorld(WorldType)
    -- Also runs right before OnUnload() when the Module is unloaded on the Gameplay map
    if WorldType ~= EGameWorldType.Gameplay then
        return
    end

    GetGameWorld():SetGameSpeed(This.PreviousSpeed)
end

return This
```

##### This.OnLoad()

Called by the game every time the Module loads, including when it is reloaded. The game calls it after running the top-level code of the file (the code outside any function). `require()` waits for `OnLoad()` to finish, and for `OnEnter``World()` if the player is already in a world, so the next line of the calling script already has everything the Module set up.

Tip: do the Module setup in `OnLoad()`, not in the top-level code. If loading fails after that, `OnUnload()` runs and can undo it; after an error in the top-level code, it does not.

##### This.OnTick(DeltaTime)

A tick is one pass of the game's main loop, run once per frame. If the Module has `OnTick(DeltaTime)`, the game calls it every frame while ticking is enabled. Ticking is off by default; call `This.SetTickEnabled(true)` to turn it on.

```lua
-- Content/Lua/Game/Examples/SmoothZoom.lua (example)
-- Zooms the camera a little each frame until the zoom reaches 0.5

local This = Module {}

local ZoomPerSecond = 0.2

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    if WorldType == EGameWorldType.Gameplay then
        This.SetTickEnabled(true)
    end
end

---@param WorldType EGameWorldType
function This.OnPreLeaveWorld(WorldType)
    This.SetTickEnabled(false)
end

---@param DeltaTime number seconds since the previous frame
function This.OnTick(DeltaTime)
    local PlayerPawn = GetPlayerPawn()
    local Zoom = PlayerPawn:GetCurrentZoom() + ZoomPerSecond * DeltaTime
    PlayerPawn:SetCurrentZoom(Zoom)

    if Zoom >= 0.5 then
        This.SetTickEnabled(false) -- the zoom is done
    end
end

return This
```

Turn ticking off with `This.SetTickEnabled(false)` as soon as the work is done. Every `OnTick()` call costs frame time, even an empty one.

##### This.OnUnload()

Called by the game when the Module is being unloaded:

- by `Unload()` or `Reload()`
- when its Env is unloaded
- when the game quits

`ScriptLifecycle.md` covers each case.

Undo here what `OnLoad()` set up that the game does not remove itself, such as values you wrote into `_G`. The delegate listeners, timers and routines that belong to the Module are removed automatically, right after `OnUnload()` returns.

#### Built-in Methods

Besides the functions you write for the game to call, every Module has built-in methods that you can use. Do not give your own fields their names, or the file will not load.

| Method | What it does | Returns |
| --- | --- | --- |
| `This.Unload()` | Unloads the Module. | whether the Module was unloaded |
| `This.Reload()` | Unloads the Module and loads its file again into the same table. | whether the new version is loaded |
| `This.SetTickEnabled(bEnabled)` | Starts or stops calling `OnTick()` every frame. | nothing |
| `This.GetEnv()` | Gets the Env the Module belongs to. | the Env |
| `This.Remove``Module``Listeners()` | Removes all delegate listeners the Module added. | how many it removed |
| `This.Remove``Module``ListenersFrom(Delegate)` | Removes every delegate listener the Module added to that one delegate. | how many it removed |

`Reload()` empties the table and runs the file again, so fields of `This` and locals do not survive it. `Variables, Fields and Their Visibility` below shows what does.

#### Main Module

A Main Module is the `main.lua` of a mod. The game loads and unloads the Main Module together with the mod. It is declared with `local This = MainModule {}` and works like a Module, except that it cannot be unloaded or reloaded on its own: it has no `Unload()` or `Reload()`. `ModLifecycle.md` covers the functions only a Main Module has and the order in which the enabled mods load.

### Object Scripts

An Object Script is Lua code that extends one of the game's C++ classes. It can override functions written in C++ or in Blueprints and make parent calls through the `Super` table. 

World objects (`UWorldObject`), user widgets (`UGUserWidget`), assets (`UGAssetBase`) and any C++ subclass of them can be extended this way. Object Scripts are used both to create completely new types of these objects and to change the logic of existing ones. For example, a new type of component:

```lua
-- MagicAbilityComponent_RestoreMana.lua
local This, Super = WorldObjectScript(UObjectComponent) {}

-- Overrides BeginPlay() of the C++ class UWorldObject
function This.BeginPlay()
    Super.BeginPlay()
    This.GetObject():SetGameTickEnabled(true)
end

-- Overrides GameTick() of the C++ class UWorldObject
function This.GameTick()
    Super.GameTick()
    -- Here the mod would restore a little mana of the colonist
end

-- Intended usage: this script is attached to the template object of the new "MagicAbilityComponent" asset created by this mod. Every MagicAbilityComponent instance created from this template will have this script attached to it.
```

A new window:

```lua
-- MagicSkillTreeWindow_BuildSkillButtons.lua
local This, Super = WidgetScript(UGUserWidget) {}

-- Overrides BuildWidgetTree() of the C++ class UGUserWidget
function This.BuildWidgetTree()
    Super.BuildWidgetTree()
    -- Here the mod would create a button for every skill of the selected colonist
end

-- Intended usage: when we create a generic window from Lua with this script attached, the script will act like a custom window class.
```

A new option (game options are assets):

```lua
-- MagicResistanceOption_Apply.lua
local This, Super = AssetScript(UOptionData) {}

-- Overrides ApplyChanges() of the C++ class UOptionData
function This.ApplyChanges()
    Super.ApplyChanges()
    -- Here the mod would apply the new magic resistance to every colonist
end

-- Intended usage: we create a new option asset called "MagicResistanceOption" and attach this script to it. The option will then follow the logic from this script, acting like a normal C++ class would.
```

A change to the Game Menu of the base game:

```lua
-- GameMenu_AddButton.lua
local This, Super = WidgetScript(UGameMenu) {}

-- Overrides BuildWidgetTree() of the C++ class UGUserWidget
function This.BuildWidgetTree()
    Super.BuildWidgetTree()
    -- Here the menu already has its buttons, and the mod would add one more
end

-- Intended usage: during mod load, we attach this script to the original UGameMenu class, so all game menu windows ever created will also have this script and inherit its logic.
```

Writing an Object Script does not give it to any object yet. `Sources of ``Object`` ``Scripts` below shows how objects get their scripts.

The API Reference marks every function Object Scripts can override (see `Reading Annotations` below).

#### Calling Functions of the Object

In an Object Script, `This` is a regular Lua table that holds the contents of the script, as in a Module. Functions defined in it override functions of the object: each override becomes a link in the chain of calls of that function. Call functions of the object on the object itself, which `This.GetObject()` returns. That runs the whole chain, including the overrides of other Object Scripts, and not only the version of this script:

```
local This, Super = WorldObjectScript(UWorldObject) {}

function This.CanAttachObject(AttachmentId, ObjectToAttach, AttachmentFlags)
    -- Here the script would refuse some objects
    return Super.CanAttachObject(AttachmentId, ObjectToAttach, AttachmentFlags)
end

function This.TryAttach(AttachmentId, Item, Flags)
    -- CORRECT: calls the overrides of all scripts on the object, this one included
    local bCanAttach = This.GetObject():CanAttachObject(AttachmentId, Item, Flags)

    -- WRONG: runs only the version of this script, skipping the scripts after it on the object
    local bCanAttach = This.CanAttachObject(AttachmentId, Item, Flags)
end
```

#### Sources of Object Scripts

Classes and object instances get Object Scripts from these sources:

- Built-in: given to a class by the base game. Affect every object instance created.
- Added: given to a class by a mod in `SetupContent()` of its Main Module. Affect every object instance created.
- Individual: given to an individual object instance at creation. Affect only this instance.

`ObjectScripts.md` covers them under `The Chain`.

## Which Script Kind To Write

Each Script Kind is designed for its own use case. To pick one for the script you are about to write, find the condition that matches what the script has to do:

| Condition | Script Kind |
| --- | --- |
| It is regular Lua code that runs again on every `require()` | Plain Script |
| Its state must be shared by all scripts that require it | Module |
| It needs ticking | Module |
| It adds delegate listeners or repeating timers that must not be duplicated when its file runs again, and must be removed automatically | Module |
| It is a library of functions that other scripts use | Module |
| It must extend a C++ class derived from `UWorldObject`, `UGUserWidget` or `UGAssetBase` | Object Script |
| Every object it is given to must run a separate copy of it, created and destroyed together with the object | Object Script |

## Dots and Colons

### Defining Functions

In a Module or an Object Script, define every function with a dot, including the ones the game calls, and use the `This` table where you would use `self`.

In a Plain Script, use dots or colons as in any Lua code. The exception is functions passed to the game as callbacks, such as delegate listeners: the game refuses them when they are defined with a colon, in every Script Kind (see `Defining Callbacks` below).

#### Example of a Module

```lua
-- Functions the game calls
function This.OnLoad() end
function This.OnTick(DeltaTime) end
function This.OnUnload() end

-- Your own functions

function This.HealPlayer(Amount)
    --...
end

function This.UsePotion()
    This.HealPlayer(20)
end
```

This matters most in Object Scripts. The game calls their overridable functions without `self`, so a colon in the definition would shift every argument by one parameter.

#### Example of an Object Script

Define overridable functions with a dot, even though their C++ signature in the API Reference has a colon. The line above each declaration shows the definition to use (see `Reading Annotations` below):

```lua
-- API Reference

---Overridable from Object Scripts: function This.GetAvailableOptions() end
function UOptionData:GetAvailableOptions() end
```

A call to the function still uses a colon:

```
local This, Super = AssetScript(UOptionData) {}

-- The override
function This.GetAvailableOptions()
    -- Here the script would change the list
end

-- A call, from any other function of the script
local Options = This.GetObject():GetAvailableOptions()
```

### Calling C++ Functions

Call C++ functions the way the API Reference writes them. `The API Reference Folder` below explains where to find it.A dot means the function is called on the type (a class or a struct), not on a value of it. 

```lua
-- API Reference

---Get Settings object
---@return UGDevSettings
function UGDevSettings.Get() end
```

Called as:

```lua
local Settings = UGDevSettings.Get()
```

A colon means the function is called on a value of the type.

```lua
-- API Reference

---@param InCurrentZoom number
function AGPlayerPawn:SetCurrentZoom(InCurrentZoom) end
```

Called as:

```lua
---@type AGPlayerPawn
local PlayerPawn = GetPlayerPawn()

PlayerPawn:SetCurrentZoom(0.5)
```

## Loading, Requiring and Unloading

`require()` loads a script by its require path (see `Require Paths` below) and returns a value that can be kept in a variable and used later. For a Plain Script, that value is what the file returns, or `nil` when it returns nothing. For a Module, it is the table of the Module. `require()` of an Object Script raises an error: the game runs its file for each object it is given to.

`ScriptLifecycle.md` covers reloads, unloads and the failure cases in full.

### Keeping Modules in Variables

Every `require()` of a Module returns the same table. A reload or an unload changes what the table holds but never replaces the table itself. So variables that hold the Module always refer to its current version, and there is no need to require it again after a reload. An Env unload is different: see `Keeping a Module's Table` in `ScriptLifecycle.md`.

While the Module is unloaded, its table is empty and any access to a field of it raises an error. Therefore, before accessing fields of Modules that may have been unloaded, check them with `IsModuleLoaded()`:

```
-- Ticker.lua (example)

local This = Module {}

local Counter = require("Game.Examples.Counter")

function This.OnLoad()
    This.SetTickEnabled(true)
end

function This.OnTick(DeltaTime)

    -- Between frames, any other script may reload or unload Game.Examples.Counter
    -- After a reload, Counter refers to the new version, and its count starts again from 0
    -- After an unload, IsModuleLoaded(Counter) returns false, and the call is skipped
    if IsModuleLoaded(Counter) then
        Counter.Increment()
    end

end

return This
```

### Global Module Functions

Global functions that work with a Module by its require path or its table:

| Function | Loaded Module | Module not loaded | Not a Module |
| --- | --- | --- | --- |
| `IsModuleLoaded(RequirePath)` | `true` | `false` | `false` |
| `IsModuleLoaded(Module)` | `true` | `false` | raises an error |
| `GetModulePath(Module)` | returns its require path | returns its require path | raises an error |
| `UnloadModule(RequirePath)` | unloads it, returns `true` | does nothing, returns `false` | does nothing, returns `false` |
| `ReloadModule(RequirePath)` | reloads it, returns whether the new version is loaded | does nothing, returns `false` | does nothing, returns `false` |

The `main.lua` of a mod cannot be unloaded or reloaded on its own: these functions leave it loaded and return `false`. `ModLifecycle.md` covers when it unloads.

Tip: to use a Module only if it is already loaded, check its require path with `IsModuleLoaded()` before calling `require()`:

```lua
if IsModuleLoaded("Game.Examples.Counter") then
    -- require() alone would load Game.Examples.Counter if it is not loaded
    require("Game.Examples.Counter").Increment()
end
```

## Environments (Envs)

An Env is a named group of scripts, kept by the game on the C++ side as a `UScriptEnv`. Every script belongs to one of the following Envs:

| Env name | Scripts written by | Root path | What it is for | How you can run its scripts | Require path example |
| --- | --- | --- | --- | --- | --- |
| `G``ame` | the developers of the game | `<game folder>/Content/Lua/Game/` | Logic of the base game | through `require()` from any script, or `lua.dofile` | `Game.Robots.Brain` |
| `<``mod`` id>` (one per mod) | mod authors | `<mod folder>/Scripts/<mod id>/` | Everything the mod ships | only while the mod is enabled: through `require()` from any script, or `lua.dofile` | `mymod.main` |

Do not confuse an Env with `_ENV`, a Lua table whose fields all scripts of that Env share (see `Variables, Fields and Their Visibility` below).

The `Game` Env exists as long as the game runs. Mod Envs exist only while their mods are enabled, so the game loads and unloads them at runtime. Unloading an Env unloads its Modules, clears the fields of its `_ENV` and removes the delegate listeners and timers of all its scripts, including Plain Scripts. `ModLifecycle.md` covers when this happens and what a mod has to do about it.

### Getting Envs

Scripts can get Envs for different purposes, for example to read their names or versions.

| Call | Returns |
| --- | --- |
| `This.GetEnv()` | the Env of the script. Any script can call it on any Module or Object Script, including those of other Envs |
| `GetEnvByName(Name)` | the Env with the given name, or `nil` if there is none. The name is case-sensitive. Plain Scripts have no `This`, so they get their own Env this way |

Unlike Envs, `_ENV`s are isolated by design: a script can reach only its own `_ENV`, so the fields of one mod never conflict with those of the game or of another mod.

### Require Paths

A require path is a unique identifier of a script, used in `require()`. Its format is `<``Env ``n``ame``>.<Folders>.<File ``n``ame``>`, with the folders inside the root path separated by dots. For example:

```lua
-- Loads <mod folder>/Scripts/mymod/Systems/Weather.lua
local Weather = require("mymod.Systems.Weather")

-- Loads <mod folder>/Scripts/mymod/main.lua
local Main = require("mymod.main")
```

Do not put dots in the names of script files, or of folders inside a script folder. Dots separate the parts of a path, so `require()` cannot load files named that way.

Require paths are always absolute, even between files of the same mod.

`require()` ignores case.

### Requiring Scripts of Another Env

Scripts can require scripts of other Envs, with these limits:

| Script in Env | Requires `Game` | Requires a mod |
| --- | --- | --- |
| `Game` | yes | yes, while the mod is enabled |
| `<``mod`` id>` | yes | yes, if it has loaded (see below) |

#### Scripts of Another Mod

To use scripts of another mod, list that mod among the dependencies of your mod, or among its optional dependencies when your mod also works without that mod. The enabled mods load in the order of the mods list, and scripts of a mod can be required only after it has loaded. So the mods window shows a problem when a dependency comes below your mod, and its Fix button reorders the list.

An optional dependency may be disabled, so check `IsModLoaded()` before requiring its scripts:

```lua
if IsModLoaded("othermod") then
    local CounterLib = require("othermod.CounterLib")
    LogInfo("Counter is now " .. tostring(CounterLib.Increment()))
end
```

`ModLifecycle.md` covers when a mod counts as loaded.

### Variables, Fields and Their Visibility

Scripts can store values in four places, each with its own visibility and lifetime:

```lua
local PrivateCounter = 0     -- this run of the file only
This.PublicCounter = 0       -- any script, through this table
_ENV.SharedCounter = 0       -- every script of this Env
_G.GlobalCounter = 0         -- every script of every Env: Game and every mod
```

| Place | Written as | Visible to | Lasts at most |
| --- | --- | --- | --- |
| Locals | `local Name` | this run of the script file | in a Plain Script, until the script finishes; in a Module, until the Module is reloaded or unloaded; in an Object Script, until the script instance ends |
| Fields of `This` | `This.Name` | any script, through the `This` of this script | in a Module, until the Module is reloaded or unloaded; in an Object Script, until the script instance ends |
| Fields of `_ENV` | `_ENV.Name` or `Name` | every script of the same Env | until the Env is unloaded |
| Globals | `_G.Name` | every script of every Env | until the game quits |

Functions are values too, so they follow the same visibility and lifetime.

#### Fields of `_ENV`

Fields of `_ENV` are shared by the scripts of one Env. Both `_ENV.SharedCounter = 0` and a bare `SharedCounter = 0` write to the same place, so a forgotten `local` silently creates a field of `_ENV` that every file of the Env sees. Write fields of `_ENV` only as `_ENV.Name`. Then any bare name in your code signals a forgotten `local`.

When several scripts of your mod need a shared value, make it a field of `This` rather than a field of `_ENV`. Fields of `_ENV` suit only data that has to survive a reload of a Module, because nothing removes them when the Module unloads or reloads. `ScriptLifecycle.md` covers such data under `Keeping Data Across a Reload`.

#### Globals

Globals are the fields of `_G`, which every script of every Env can read and overwrite. The game never clears `_G`, so cleaning up the values you wrote there is up to you.

#### Values for Other Envs

Another way to give scripts of other Envs access to your values is a function of your Module. The function reads the Env values of its own Env, which the caller cannot read by name. For example, a library in a mod:

```lua
-- <mod folder>/Scripts/mymod/Lib/CounterLib.lua (example)

local This = Module {}

-- Belongs to the Env of mymod, invisible by name to other Envs
_ENV.ModCounter = 0

function This.Increment()
    _ENV.ModCounter = _ENV.ModCounter + 1
    return _ENV.ModCounter
end

return This
```

Another mod uses it through the function:

```lua
local CounterLib = require("mymod.Lib.CounterLib")

-- ModCounter belongs to the Env of mymod, and another mod cannot read it by name
LogInfo("Counter is now " .. tostring(CounterLib.Increment()))
```

### Running Scripts From the Console

The tilde key (`~`) opens the console. These commands run Lua from it:

| Command | What it runs |
| --- | --- |
| `lua.do <code>` | the code after the command, as a Plain Script of the Game Env; the code is one line, and several statements fit on it, separated by spaces |
| `lua.dofile <require path>` | the file at that require path, exactly as `require()` would; `Require Paths` above explains the path |

Running one line of code:

```text
lua.do LogInfo(GetPlayerPawn():GetClass():GetName())
```

Running a file:

```text
lua.dofile Game.Examples.ReportPawnClass
```

## Reaching the C++ Side

### The API Reference Folder

`<game folder>/Content/Lua/Reference/` lists everything on the C++ side scripts can use: classes, their functions and fields, structs and enums. Your code editor reads it for hints and autocompletion; open it yourself to see everything a type contains. It is generated from the game's source code, so it always matches the version you have.

Most classes, structs and enums have their own file under `Reference/Script/`. Everything else is in `Reference/Static.lua`: global functions, containers, delegates and the remaining types.

C++ classes, functions and fields missing from the API Reference may be reachable from scripts, but are not intended for them: the code editor gives no help with them, and they may change without notice.

#### Reading Annotations

The API Reference describes every type and function with annotations: comment lines in the format the Lua Language Server reads. What they mean:

| Annotation | What it means |
| --- | --- |
| `---@return` | a returned value; several lines mean several values, in the order of the lines |
| `[out, modified in place]` | the function writes into the struct or container you pass |
| `?` after a parameter name | optional parameter, can be omitted |
| `[default: ...]` | the value the parameter takes when it is omitted |
| `---@overload fun(...)` on a function | another set of arguments the function accepts |
| `---@overload fun(...)` on a struct type | a set of arguments for creating a value; `Creating Structs` below shows how |
| `---@operator` | arithmetic the type supports; `ObjectsAndValues.md` covers how it differs from the methods |
| `fun(...)` as a parameter type | pass a function that takes these parameters; the game calls it later with matching arguments |
| `TSubclassOf<APawn>` as a type | a class: in this case, `APawn` or any class derived from it |
| `---Overridable from Object Scripts: function This.X(...) end` | a function of the class that an Object Script can override, written the way the script defines it; `ObjectScripts.md` covers overriding |
| `@BindWidget: required; ...` on a field | a widget the parent widget cannot work without: a Widget Script must create it in `BuildWidgetTree()`, unless the Blueprint of the widget already has it; `UserInterface.md` covers it |
| `@BindWidgetOptional: may stay empty.` on a field | a widget the parent widget can work without |

##### Optional Parameters

Parameters marked `?` can be omitted, and the value in `[default: ...]` is what the function uses instead.

```lua
-- API Reference

---@param NewLocation FVector2D
---@param bTeleport? boolean @[default: false]
function AGPlayerPawn:SetCameraLocation(NewLocation, bTeleport) end
```

Called as:

```lua
local NewLocation = FVector2D(10, 56)

-- bTeleport is omitted, so it takes its default value, false
GetPlayerPawn():SetCameraLocation(NewLocation)
```

##### Several Returned Values

Assign them to several variables in one statement, in the order of the `---@return` lines:

```lua
-- API Reference

---@return boolean
---@return number LocationX
---@return number LocationY
function APlayerController:GetMousePosition() end
```

Called as:

```lua
local bOk, MouseX, MouseY = GetPlayerController():GetMousePosition()
```

##### Out Parameters

An Out Parameter is a parameter the function writes into: you create a struct or container, pass it in, and read the result from it after the call.

```lua
-- API Reference

---@param LightSourceId integer
---@param OutLightSource FLightSource @[out, modified in place]
---@return boolean
function ULightManager:GetLightSource(LightSourceId, OutLightSource) end
```

Called as:

```lua
local LightSource = FLightSource()

if SomeLightManager:GetLightSource(SomeId, LightSource) then
    LogInfo(tostring(LightSource.Intensity))
end
```

Pass a struct or container of the right type even when you do not need the result: an Out Parameter does not accept `nil`, a plain Lua table or a missing argument.

### Global Getters

Global getters are global functions that return the entry points to the C++ side. `Reference/Static.lua` lists all of them.

```lua
local World = GetWorld()
local Pawn = GetPlayerPawn()
local Options = GetGameOptions()
```

Global getters return `nil` when their object does not exist at that moment (for example, while a world starts or shuts down). Check what they return wherever the object may be missing.

Several come in pairs, one for the Gameplay map and one for the Main Menu: `GetPlayerController()` and `GetMenuPlayerController()`, `GetPlayerPawn()` and `GetMenuPlayerPawn()`. Called on the other map, these getters return `nil`.`GrimWild.md` covers both maps under `The Gameplay Map and the Main Menu`.

### Engine Name Prefixes

Unreal type names start with a prefix letter that tells what the type is:

| Prefix | What it is |
| --- | --- |
| `U` | a `UObject`, or a class derived from it, or an interface; `UnrealConcepts.md` covers interfaces |
| `A` | an actor, derived from `AActor` |
| `F` | a struct, a plain value with fields |
| `T` | a container or template, such as `TArray` |
| `E` | an enum |
| none | a type that exists only in Lua, such as `MulticastDelegate` or `TimerHandle` |

### UObjects

`UObject` is the C++ base class the engine builds nearly everything on, from actors and widgets to managers and settings.

Methods called on a `UObject` instance:

| Call | Returns |
| --- | --- |
| `Object:IsValid()` | whether the `UObject` instance has not been destroyed |
| `Object:GetName()` | the name of the instance |
| `Object:GetClass()` | the class of the instance, as a `UClass` (see `UClasses` below) |
| `Object:GetOuter()` | the `UObject` the instance lives inside (see `Outers` in `UnrealConcepts.md`) |
| `Object:IsA(Class)` | whether the class of the instance is `Class` or derives from it. With an interface as `Class`: whether the instance implements it (see `Interfaces` in `UnrealConcepts.md`) |

Functions called on the `UObject` type, with a dot:

| Call | Returns |
| --- | --- |
| `UObject.Load(ObjectPath)` | the asset at that Unreal Engine Reference Path; `Loading Blueprints and Assets` below explains it |

#### Methods of Derived Classes

A `UObject` returned from C++ has the methods of the class it was created as, not only those of the class the function declares. For example, `GetActorOfClass()` is declared to return `AActor`, but in the example below it returns `APlaytestScene`, so the methods of that class can be called:

```lua
-- Given APlaytestScene, GetActorOfClass() can only return that class
---@type APlaytestScene
local Scene = UGameplayStatics.GetActorOfClass(GetWorld(), APlaytestScene)
local Level = Scene:GetGameLevel()
```

When the class can differ, check it with `IsA()`. For example:

```lua
local AllActors = TArray(AActor)
UGameplayStatics.GetAllActorsOfClass(GetWorld(), AActor, AllActors)

for _, Actor in pairs(AllActors) do
    if Actor:IsA(APawn) then
        LogInfo("Pawn: " .. Actor:GetName())
    end
end
```

### UClasses

A `UClass` is a class as a value: scripts can store it in variables and pass to functions.

Methods called on a class:

| Call | Returns |
| --- | --- |
| `Class:GetName()` | the class name |
| `Class:IsChildOf(TargetClass)` | whether this class is that one or derives from it. With an interface as `TargetClass`, whether this class implements it |
| `Class:GetDefaultObject()` | the class default object (see `Class Default Object` in `UnrealConcepts.md`) |

Functions called on the `UClass` type, with a dot:

| Call | Returns |
| --- | --- |
| `UClass.Load(Path)` | the Blueprint class at that Unreal Engine Reference Path |

Do not compare a class returned by `GetClass()` with a class name: `GetPlayerPawn():GetClass() == AGPlayerPawn` is always `false`, without an error. Use `GetPlayerPawn():IsA(AGPlayerPawn)` instead, which is also `true` for classes derived from `AGPlayerPawn`. `UnrealConcepts.md` explains why, and how to check for exactly one class.

Structs are not `UObject`s or `UClass`es and have none of the methods above.

### Loading Blueprints and Assets

Blueprints are classes made in the Unreal Editor on top of C++ classes; `UnrealConcepts.md` covers them under `Blueprints and the _C Suffix`.

Scripts load Blueprint classes and assets (textures, sounds, data tables) by their Reference Path: `UClass.Load(...)` loads a Blueprint class, `UObject.Load(...)` loads an asset. Unlike C++ classes, which are part of the game's executable and are reached by name, as in `IsA(AActor)`, they are separate files the game loads only when something needs them.

```lua
-- A class. Its path ends in _C.
local WindowClass = UClass.Load("/Game/UserInterface/WBP_MyWindow.WBP_MyWindow_C")

-- An asset: a texture, a material, a sound, a data table.
local Sound = UObject.Load("/Game/Tests/Audio/TestSound.TestSound")
```

What goes in the quotes is an Unreal Engine Reference Path, Unreal's own way of naming content. It is not a path on disk: shipped content lives inside `.pak` files and has no folders to browse.

To find a Reference Path: for widgets on the screen, the Widget Inspector window shows the class of each widget, and you can copy its path from there. For anything else, `UKismetSystemLibrary.GetPathName(Object)` returns the Reference Path of anything the game has already loaded. For example, this code gets the path of the class of the player pawn. `UClass.Load(...)` accepts that path:

```lua
local ClassPath = UKismetSystemLibrary.GetPathName(GetPlayerPawn():GetClass())
LogInfo(ClassPath)
```

### Creating Structs

A struct is a value made of named fields, such as `FVector2D` with its `X` and `Y`.

The arguments struct types accept at creation are listed in the API Reference as `---@overload` lines, one line per set of arguments:

```lua
-- API Reference

---@class FVector2D : Struct
---@overload fun(): FVector2D @Both components zero.
---@overload fun(XY: number): FVector2D @The same value in both components.
---@overload fun(X: number, Y: number): FVector2D
---@overload fun(Other: FVector2D): FVector2D @A copy.
FVector2D = {}
```

Called as:

```lua
local Zero = FVector2D()
local Uniform = FVector2D(5)
local Position = FVector2D(10, 56.7)
local PositionCopy = FVector2D(Position)
```

Struct types with no `---@overload` lines take no arguments: they create a value with default fields, and you set the ones you need afterward. For example:

```lua
-- API Reference

---@class FEText : Struct
---@field public bTranslate boolean
---@field public TranslationKey string
---@field public InlineText string
FEText = {}
```

Called as:

```lua
local Text = FEText()
Text.InlineText = "Hello"
```

### Copies and Originals

Assigning `Parent.Inner = Value` changes the C++ data only when `Parent` is the original. When it is a copy, nothing is changed on the C++ side, and no error is reported. Whether `Parent` is the original depends on where it came from:

| | Taken from a field (`Obj.Field`) | Returned by a function (`Obj:GetField()`) |
| --- | --- | --- |
| structs, containers | original | copy |
| `UObject`s | original | original |

For example:

```lua
local Pawn = GetPlayerPawn() -- a UObject returned by a function is the original
Pawn.CameraZoomSpeed = 30 -- CORRECT: changes the pawn

local ZoomSpeed = Pawn.CameraZoomSpeed
ZoomSpeed = 60 -- WRONG: changes only the variable, the pawn is unaffected

local MouseLocation = Pawn:GetCachedMouseWorldLocation()
MouseLocation.X = 0 -- WRONG: a struct returned by a function is a copy

---@type UGButton
local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD()) -- the original, like Pawn
Button.WidgetColorStyle.Emphasis = EWidgetEmphasis.High -- CORRECT: a struct taken from a field is the original

-- Another way to change the same field:
local Style = Button.WidgetColorStyle -- still the original in a variable
Style.Emphasis = EWidgetEmphasis.High -- CORRECT: changes the button too

Button:ApplyStyle()
```

### Keeping Structs in Variables

Do not keep struct fields in variables that may outlive their `UObject`. Structs read through fields at any depth (`Obj.Struct.Inner`) are userdata that point into the data of the `UObject` the chain starts from, not copies, so after that `UObject` is destroyed, using such variables can raise an error. When you need the value after its `UObject` is destroyed, store `:Copy()`: copies belong to Lua and stay usable as long as any variable refers to them.

```lua
local SavedStyle_Original
local SavedStyle_Copy

function This.CloseWindowAndSaveStyle()
    local WindowToDestroy = This.GetMyWindow()
    SavedStyle_Original = WindowToDestroy.FancyButton.Style
    SavedStyle_Copy = SavedStyle_Original:Copy()
    WindowToDestroy:RemoveFromParent()
end

-- Later, after the game has destroyed the closed window
function This.ReopenWindow()
    local NewWindow = This.CreateMyWindow()

    -- CORRECT: the copy belongs to Lua
    NewWindow.FancyButton.Style = SavedStyle_Copy

    -- WRONG: can raise an error, the original belonged to the destroyed window
    NewWindow.FancyButton.Style = SavedStyle_Original

    NewWindow.FancyButton:ApplyStyle()
    This.ShowMyWindow(NewWindow)
end
```

See `ObjectsAndValues.md` for originals and copies, `Containers.md` for arrays, maps and sets, and `Delegates.md` for delegates inside structs, where both mistakes above are the easiest to make.

### The WorldContext Parameter

Some functions are called on a type rather than a value, but still have to know which world they are acting on. You will spot them by a parameter called `WorldContext` or `WorldContextObject`. Pass `GetWorld()` into it. `GetWorld()` returns the `UWorld`: the map currently loaded (the Main Menu or the Gameplay map), with everything in it.

```lua
local Scene = UGameplayStatics.GetActorOfClass(GetWorld(), APlaytestScene)

local ViewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
```

Do not keep the world between calls: call `GetWorld()` again where you need it. The game destroys its world and creates a new one when it moves between the Main Menu and the Gameplay map, and a stored one does not survive that.

### Prefer the Game's Own Functions

Where the game and the engine both offer a way to do something, use the game's. For example: `GetPlayerPawn()` rather than the engine's generic way of finding a pawn, `LogInfo()` rather than Lua's own printing, `UWidgetLib` rather than assembling widgets by hand.

Use engine functions where the game offers no equivalent.

### Useful Libraries

C++ classes whose names end in `Lib`, `Library`, `Statics` or `Utils` hold nothing but static functions, so everything on them is called with a dot, on the library itself.

Engine libraries:

| Library | What it covers |
| --- | --- |
| `UGameplayStatics` | general engine access |
| `UKismetMathLibrary` | vectors, rotators, interpolation, random numbers |
| `UKismetSystemLibrary` | general system utilities |
| `UKismetRenderingLibrary` | render targets and drawing into them |
| `UWidgetLayoutLibrary` | viewport size, screen positions, slot layout |
| `UWidgetBlueprintLibrary` | engine-side widget helpers |
| `USlateBlueprintLibrary` | UI geometry and coordinate conversion |

Tip: for engine classes, the Unreal Engine documentation often explains what a function does. Look it up by the C++ name the API Reference shows.

### Writing to the Log

```lua
LogInfo("Something happened")
LogWarn("Something looks wrong")
LogError("Something is broken")
```

These write to the game's own log, which you can open while playing. To show a message to the player as well, use `SystemMessage()`, which `UserInterface.md` covers.

## Events

Grim Wild is event-driven. Scripts can run their own code in response to most significant gameplay actions. Lua scripts can listen and react to these actions, such as a game speed change or a specific button click.

Game objects hold Delegate fields for this. When an action happens, its delegate is broadcast and calls every callback added to it. Terminology:

| Term | What it is |
| --- | --- |
| Delegate | a field on a `UObject` that is broadcast on a specific action |
| Listener | a binding of a callback to a Delegate |
| Callback | a function called when the Delegate fires |

To add behavior to an object of the game, write an Object Script for it rather than adding listeners to its delegates; `ObjectScripts.md` covers it.

### What a Callback Receives

Callbacks take the parameters listed after `fun` in the type of the delegate. For example, `UGameWorld.OnGameSpeedChanged` fires when the game speed changes and sends one number:

```lua
-- API Reference

---...
---@field public OnGameSpeedChanged MulticastDelegate|fun(NewTimeSpeed: number)
---...
UGameWorld = {}
```

So its callback takes one parameter:

```lua
-- Content/Lua/Game/Examples/SpeedLogger.lua (example)

local This = Module {}

function This.OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    if WorldType ~= EGameWorldType.Gameplay then
        return
    end

    -- Other listeners may already be on this delegate. Ours is added next to them, and all of them run.
    GetGameWorld().OnGameSpeedChanged:Add(This.OnSpeedChanged)
end

-- The listener ends with the world: OnPreLeaveWorld() has nothing to undo.
-- No delegate handling in OnUnload() is needed: unloading the Module removes its listeners.

return This
```

### Defining Callbacks

The game refuses delegate listeners defined with a colon:

```lua
-- WRONG: a colon instead of a dot
function This:OnSpeedChanged(NewSpeed)
end

GetGameWorld().OnGameSpeedChanged:Add(This.OnSpeedChanged)
```

Define it with a dot instead:

```lua
-- CORRECT
function This.OnSpeedChanged(NewSpeed)
end

GetGameWorld().OnGameSpeedChanged:Add(This.OnSpeedChanged)
```

### Multicast Delegates: Several Listeners

Multicast delegates are delegates with any number of listeners at once; a broadcast calls all of them. The API Reference names the type `MulticastDelegate`.

| Call | What it does |
| --- | --- |
| `MulticastDelegate:Add(Callback)` | Adds a delegate listener. Returns a `MulticastDelegateHandle`. |
| `MulticastDelegate:Remove(Callback)` | Removes the delegate listener of that callback. Returns how many were removed. |
| `MulticastDelegate:Broadcast(...)` | Calls every delegate listener, with the arguments the signature calls for. |
| `MulticastDelegate:IsBound()` | Whether anything is listening. |

Adding the same function to the same delegate twice gives one listener, in any script. Running a Plain Script multiple times is different: every run creates a new function value and adds its own listener.

The `MulticastDelegateHandle` that `Add()` returns has one use: removing that delegate listener later. Keep it when you intend to remove the listener, and ignore it when you do not.

To remove a delegate listener, pass its callback to `Remove()`:

```lua
local GameWorld = GetGameWorld()

local function OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

GameWorld.OnGameSpeedChanged:Add(OnSpeedChanged)
GameWorld.OnGameSpeedChanged:Remove(OnSpeedChanged)
```

The handle removes the same delegate listener without needing the callback as an argument:

```lua
local GameWorld = GetGameWorld()

local function OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

local SpeedHandle = GameWorld.OnGameSpeedChanged:Add(OnSpeedChanged)
SpeedHandle:Remove()
```

Callbacks defined inline have no name to pass to `Remove()`, so the handle is the only way to remove them.

```lua
local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())

local ClickHandle = Button.OnClicked:Add(function()
    LogInfo("Button clicked")
end)

ClickHandle:Remove()
```

`Remove()` on a handle needs no check first: if the listener is already removed, the call does nothing.

### Single-Cast Delegates: Only One Listener

Single-cast delegates are delegates with only one listener. The API Reference names the type `Delegate`.

| Call | What it does |
| --- | --- |
| `Delegate:Bind(Callback)` | Binds the callback, replacing any previous delegate listener. |
| `Delegate:Unbind()` | Removes the bound callback. |
| `Delegate:IsBound()` | Whether a delegate listener is bound. |
| `Delegate:Execute(...)` | Calls the delegate listener. The single-listener counterpart of `Broadcast()`. |

`Bind()` returns no handle, so `Unbind()` is the only way to remove the delegate listener.

```lua
SomeObject.OnFinished:Bind(This.OnFinished)  -- bind the listener
SomeObject.OnFinished:Unbind()               -- remove it
```

`Bind()` silently replaces the delegate listener already bound, including C++ and Blueprint listeners. `Delegates.md` shows how to check first.

### Delegate Listeners and Module Unloading

Unloading a Module removes every delegate listener it added, so you do not have to do it manually in `OnUnload()`. Listeners belong to the Module where their callback is defined, which matters when callbacks come from a library; `ScriptLifecycle.md` covers that. `Delegates.md` lists the other ways to remove listeners, including those that also remove listeners you did not add.

### Delegate Listeners From a Plain Script

Use delegate listeners in Plain Scripts only for quick prototyping, not for production code. Nothing automatically removes them when the Plain Script finishes running, and Plain Scripts have no `RemoveModuleListeners()` to call: only unloading their Env removes those listeners.

#### Example

```lua
-- Content/Lua/Game/Examples/LogSpeedChanges.lua (example)

GetGameWorld().OnGameSpeedChanged:Add(function(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end)

-- End of the file. The listener remains: it runs on every broadcast until the game quits
-- or the UObject that has the delegate is destroyed.
```

Running that file twice, from the console or another script:

```lua
require("Game.Examples.LogSpeedChanges")
require("Game.Examples.LogSpeedChanges")

-- Every game speed change now writes two identical lines to the log
```

Each `require()` runs the file again and creates a new function value, so the delegate now carries two listeners.

## Timers and Routines

### Timers

`SetTimer(Seconds, Function, Looping?)` calls a function after a delay, once or repeatedly.

| Parameter | Type | Meaning |
| --- | --- | --- |
| `Seconds` | number | the delay before the call; for a repeating timer, also the interval between calls |
| `Function` | function | what to call |
| `Looping?` | boolean | `true` repeats the call until the timer is cancelled; otherwise the call happens once |

It returns a `TimerHandle`.

| Call | What it does |
| --- | --- |
| `Handle:Cancel()` | Stops the timer. |
| `Handle:IsPending()` | Whether the timer is still scheduled. |

For example, a timer that repeats every second:

```lua
local Handle = SetTimer(1, function()
    LogInfo("One more second")
end, true)
```

To stop it:

```lua
Handle:Cancel()
```

`Cancel()` needs no check first: if the timer is no longer running, the call does nothing.

### Routines

`Routine()` runs a function that can pause itself. `Wait(Seconds)` inside it pauses the function and continues it once the delay has passed. Local variables of the function keep their values across the pause. `Routine()` returns a `TimerHandle` too, and every method of the handle works on routines: `Cancel()` ends the routine, and `IsPending()` tells whether the routine has not finished yet.

```lua
Routine(function()
    LogInfo("Now")
    Wait(1)
    LogInfo("One second later")
end)
```

`Wait()` works only inside a function passed to `Routine()`. It raises an error anywhere else, including directly in `OnTick(...)` or in delegate listeners.

The engine's latent functions (such as `UKismetSystemLibrary.Delay`) cannot be used; use a timer or a routine instead.

### Who Owns Timers and Routines

Timers and routines belong to a Module the same way delegate listeners do, and unloading the Module cancels them. Timers and routines of Plain Scripts are not cancelled when the script finishes running: non-repeating timers still call their function, and routines still run to the end. Repeating timers run until they are cancelled or the Env of the script is unloaded.

`TimersAndRoutines.md` covers both in full.

## Checking Types and Results

Do not check the types of values before passing them to C++: the game checks every such value itself. A value of the wrong type in a field or an argument raises an error, and so does a misspelled field name. Values that never reach C++, such as arguments of your own Lua functions, are not checked, and checking them is up to you.

Some failures, on the other hand, raise no error: an index outside an array, an element that was not found, a `UObject` that no longer exists. The code continues with `nil` or `false` in place of the expected value. That value can then cause an error far from where the failure happened, so check what such calls return right where you get it. `Containers.md` covers lookups in arrays and maps.

## Limits

### The Lua Standard Library

Scripts run without part of the Lua standard library. What remains of each library, and what to use instead:

| Library | What remains | Use instead |
| --- | --- | --- |
| `io` | nothing | no replacement |
| `load`, `loadstring` | nothing | no replacement |
| `loadfile`, `dofile` | nothing | `require()` |
| `package` | everything except `loadlib`; `path` and `cpath` are empty | no replacement |
| `os` | `time`, `clock`, `date`, `difftime` | no replacement |
| `debug` | `traceback` | no replacement |
| `coroutine` | nothing | `Routine()` |

### Time and Depth

Spread long work across frames in `OnTick(...)` rather than doing it in one call. The game times every call it makes into script code, because scripts stuck in an infinite loop would freeze the game with no way out, and when a call runs too long, the player gets a dialog offering to keep waiting or to stop the script.

The game also refuses script calls that nest too deep. This can happen even without any loop in your code: for example, if your script changes a value, then the game broadcasts the change, then a delegate listener of another script runs and changes a value of its own, and the chain grows. When it gets too deep, the innermost call is refused.

The values of both limits may change between game versions; do not depend on a particular number.
