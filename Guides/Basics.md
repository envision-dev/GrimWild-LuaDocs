# Basics

Grim Wild is written in C++ and runs on Unreal Engine 5.3.2. Part of its source code is exported to Lua 5.4.3, so scripts use the game's own C++ types and functions rather than a separate scripting API built for mods.

This page covers what a script file looks like, how the game loads and unloads it, where scripts live and which values they share, how to reach the C++ side, how to react to game events, and how timers and routines work. The other pages go deeper into specific subjects and are listed at the end.

## Script Kinds

A script is Lua code the game runs: a `.lua` file, or code executed in the console with `lua.do`. There are two kinds of scripts: Plain Scripts and Modules. They differ in what `require()` does with them.

### Plain Scripts

A Plain Script runs again on every `require()`, and each run is a separate copy, with its own state and its own return value. Unlike a Module, it does not remove its delegate listeners and timers automatically: they remain active after it finishes, until its Owner (see Owners below) is unloaded or someone else removes them.

#### Example

```lua
-- ReportPawnClass.lua

local PlayerPawn = GetPlayerPawn()

if PlayerPawn then
    LogInfo("Player pawn class: " .. PlayerPawn:GetClass():GetName())
else
    LogWarn("No player pawn in this world")
end
```

Running it from another script:

```lua
-- OtherScript.lua

require("Dev.ReportPawnClass") -- the file runs now

-- The run has finished, and its state was not kept. The next require() runs the file again.
```

### Modules

A Module is a script whose table is shared across the game: while the Module is loaded, every `require()` of it from any script returns the same table.

#### Example

```lua
-- Counter.lua

local This = BeginModule {}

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
-- FirstScript.lua

local Counter = require("Dev.Counter") -- keeps the Module in a variable

Counter.Increment()
Counter.Increment()
```

Another script that runs later and reads the count:

```lua
-- SecondScript.lua

local Counter = require("Dev.Counter")

LogInfo("Count: " .. Counter.GetCount()) -- writes "Count: 2": both scripts work with the same Module
```

#### Module Template

Below is a complete Module template, with every part the game uses.

```lua
-- A complete Module template

local This = BeginModule {}

---Called by the game once, when the Module loads.
function This.OnLoad()
    This.SetTickEnabled(true) -- Ticking is off by default; this line turns OnTick() on
end

---Called by the game once per frame, while ticking is enabled.
---@param DeltaTime number seconds since the previous frame
function This.OnTick(DeltaTime)
end

---Called by the game once, when this Module is being unloaded.
function This.OnUnload()
end

-- Your own fields and functions go here

return This
```

`BeginModule { ... }` and `return This` are what make the file a Module. Everything else in the template above is optional. The smallest complete Module:

```lua
local This = BeginModule {}

-- Your own fields and functions go here

return This
```

Name the table `This` in every Module. Do not put a `---@class` line above `BeginModule`: the code editor already completes the Module's own fields, in this file and in the files that require it.

#### Functions the Game Calls

| Function | When the game calls it | Purpose |
| --- | --- | --- |
| `This.OnLoad()` | every time the Module loads, including when it is reloaded | the Module's setup: adding delegate listeners, creating widgets, starting timers |
| `This.OnTick(DeltaTime)` | every frame while ticking is enabled | work that has to happen every frame |
| `This.OnUnload()` | when the Module is being unloaded | undo what `OnLoad()` set up |

##### This.OnLoad()

Called by the game every time the Module loads, including when it is reloaded. The game calls it after running the top-level code of the file (the code outside any function). `require()` waits for `OnLoad()` to finish, so the next line of the calling script already has everything the Module set up.

Tip: change the gameplay state (create widgets, spawn actors) from `OnLoad()`, not from the top-level code. If loading fails after that, `OnUnload()` runs and can undo it; after an error in the top-level code, it does not.

##### This.OnTick(DeltaTime)

A tick is one pass of the game's main loop, run once per frame. If the Module has `OnTick(DeltaTime)`, the game calls it every frame while ticking is enabled. Ticking is off by default; call `This.SetTickEnabled(true)` to turn it on.

```lua
local This = BeginModule {}

function This.OnLoad()
    This.SetTickEnabled(true) -- Makes OnTick() start running as soon as the Module loads
end

local ElapsedTime = 0

---@param DeltaTime number seconds since the previous frame
function This.OnTick(DeltaTime)
    ElapsedTime = ElapsedTime + DeltaTime

    if ElapsedTime >= 5.0 then
        LogInfo("Five seconds since load")
        This.SetTickEnabled(false) -- stop OnTick() execution
    end
end

return This
```

Turn ticking off with `This.SetTickEnabled(false)` as soon as the work is done. Every `OnTick()` call costs frame time, even an empty one.

##### This.OnUnload()

Called by the game once, the moment the Module is unloaded:

- by `Unload()` or `Reload()`
- when its Owner (see Owners below) is unloaded
- when the game session ends

`ScriptLifecycle.md` covers each case.

The delegate listeners, timers and routines that belong to the Module are removed automatically, right after `OnUnload()` returns. Anything else you created from the Module is yours to undo where needed: widgets you added to the interface, actors you spawned, values you wrote into `_G`.

An example of a Module that slows the game down only for as long as the Module is loaded:

```lua
-- SlowMotion.lua
-- While this Module is loaded, the game runs at half speed

local This = BeginModule {}

function This.OnLoad()
    local GameWorld = GetGameWorld()
    This.PreviousSpeed = GameWorld:GetGameSpeed()
    GameWorld:SetGameSpeed(0.5)
end

function This.OnUnload()
    -- At the end of the session there may be no game world left
    local GameWorld = GetGameWorld()
    if not GameWorld then
        return
    end

    GameWorld:SetGameSpeed(This.PreviousSpeed)
end

return This
```

#### The Methods the Game Adds

The game adds these to the Module's table; do not define them yourself. Call them with a dot: `This.Unload()` inside the Module, `SomeModule.Unload()` from scripts that required it.

| Method | What it does |
| --- | --- |
| `This.Unload()` | Unloads this Module: `OnUnload()` runs, then its delegate listeners, timers and routines are automatically removed and the table is emptied. Until the Module is loaded again, any use of its table raises an error, through This or from other scripts that keep this Module in a variable. |
| `This.Reload()` | Unloads this Module and loads its file again into the same table. Other scripts that hold this Module in a variable see the new version. Returns whether the Module is loaded when the call returns. Only for a loaded Module: on an unloaded one, the call raises an error like any other use of the table. |
| `This.SetTickEnabled(bEnabled)` | Starts or stops calling `OnTick()` every frame. |
| `This.RemoveModuleListeners()` | Removes all delegate listeners this Module added. Returns how many. |
| `This.RemoveModuleListenersFrom(Delegate)` | Removes every delegate listener this Module added to that one delegate. Returns how many. |

Fields of `This` and locals of the file do not survive a reload, because a reload empties the table and runs the file again. `Variables, Fields and Their Visibility` below lists what does survive one.

## Which Script Kind To Write

Each script kind serves a different role in the system. To pick one for the script you are about to write, start from what it has to do:

| Condition | Script kind |
| --- | --- |
| It does its work during the `require()` that runs it and needs nothing afterwards | Plain Script |
| Each script that requires it must get its own copy | Plain Script |
| It needs ticking | Module |
| It adds delegate listeners or repeating timers that must not be duplicated when its file runs again, and must be removed automatically, without code that removes them | Module |
| Its state must be shared by all scripts that require it | Module |
| It is a library of functions that other scripts use | Module |
| Other scripts that keep it in a variable must see its new version after a reload | Module |

## Dots and Colons

### Defining Functions

In a Module, define every function with a dot, including the ones the game calls, and use the `This` table where you would use `self`.

#### Example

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

### Calling C++ Functions

Call C++ functions the way the API Reference writes them; `The API Reference Folder` below explains where to find it. A dot means the function is called on the type (a class or a struct), not on a value of it.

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

`require()` loads a script by its require path (see `Require Paths` below) and returns a value that can be kept in a variable and used later. For a Plain Script, that value is what the file returns, or `nil` when it returns nothing. For a Module, it is the Module's table.

`ScriptLifecycle.md` covers reloads, unloads and the failure cases in full.

### Keeping Modules in Variables

Every `require()` of a Module returns the same table, even after a reload or an unload (an Owner unload is different, see `Keeping a Module's Table` in `ScriptLifecycle.md`).

`Reload()` and `Unload()` do not discard that table: they empty it, and the next load fills it with the new version, whether that load comes from `Reload()` or from the first `require()` after `Unload()`. So variables that hold the Module always refer to its current version, and there is no need to require it again after a reload. While the Module is unloaded, its table is empty and any access to a field of it raises an error. Therefore, before accessing fields of Modules that may have been unloaded, check them with `IsModuleLoaded()`:

```lua
-- CounterTicker.lua

local This = BeginModule {}

local Counter = require("Dev.Counter")

function This.OnLoad()
    This.SetTickEnabled(true)
end

function This.OnTick(DeltaTime)

    -- Between frames, any other script may reload or unload Dev.Counter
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

| Function | Loaded Module | Module not loaded | Plain Script |
| --- | --- | --- | --- |
| `IsModuleLoaded(RequirePath)` | `true` | `false` | `false` |
| `IsModuleLoaded(Module)` | `true` | `false` | raises an error |
| `GetModulePath(Module)` | returns its require path | returns its require path | raises an error |
| `GetModuleOwner(RequirePath)` | returns its Owner's name | returns its Owner's name | returns its Owner's name |
| `GetModuleOwner(Module)` | returns its Owner's name | returns its Owner's name | raises an error |
| `UnloadModule(RequirePath)` | unloads it, returns `true` | does nothing, returns `false` | does nothing, returns `false` |
| `ReloadModule(RequirePath)` | reloads it, returns whether it is loaded afterwards | does nothing, returns `false` | does nothing, returns `false` |

To use a Module only if it is already loaded, without loading it:

```lua
if IsModuleLoaded("Dev.Counter") then
    -- require() alone would load Dev.Counter if it is not loaded
    require("Dev.Counter").Increment()
end
```

### Running Scripts From the Console

The tilde key (`~`) opens the console. These commands run Lua from it:

| Command | What it runs |
| --- | --- |
| `lua.do <code>` | the code after the command, as a Plain Script owned by `Dev`; the code is one line, and several statements fit on it, separated by spaces |
| `lua.dofile <require path>` | the file at that require path, exactly as `require()` would; `Require Paths` below explains the path |

Running one line of code:

```text
lua.do LogInfo(GetPlayerPawn():GetClass():GetName())
```

Running a file:

```text
lua.dofile Dev.ReportPawnClass
```

## Owners

An Owner is what a script belongs to: the base game, the dev scripts, or one mod. Every script has exactly one Owner.

| Owner | Scripts live in | What it is for | Require path example |
| --- | --- | --- | --- |
| The base game | `<game folder>/Content/Lua/Game/` | Scripts the game runs during gameplay | `Game.Robots.Brain` |
| Dev scripts | `<game folder>/Content/Lua/Dev/` | Debugging the base game | `Dev.TraceUnwantedObjects` |
| A mod | `<mod folder>/Scripts/<mod id>/` | Everything the mod ships | `mymod.main` |

How the scripts of each Owner run:

| Owner | How its scripts run |
| --- | --- |
| The base game | by the game during gameplay, through `require()` from any script, or `lua.dofile` |
| Dev scripts | from the Dev UI, through `require()` from any script, or `lua.dofile` |
| A mod | only while the mod is enabled, through `require()` from any script, or `lua.dofile` |

### Require Paths

A require path is the path of the file starting from its Owner's folder, with folders written as dots and `.lua` left off. A file at `<mod folder>/Scripts/mymod/Systems/Weather.lua` is:

```lua
local Weather = require("mymod.Systems.Weather")
```

Every require path is full, even between files of the same mod: a file of `mymod` requires another one as `mymod.Systems.Weather`, never as `Systems.Weather`.

`require()` ignores case.

Do not put dots in the names of script files, or of folders inside a script folder. Dots separate the parts of a path, so `require()` cannot load files named that way.

Tip: do not name a variable exactly like your mod id, and do not use your mod id as a string for anything but the mod itself, because forking a mod with a new id renames them too.

### Requiring Another Owner's Scripts

What each Owner's scripts may require:

| Script of | Game | Dev | A mod |
| --- | --- | --- | --- |
| Game | yes | only while debugging | no |
| Dev | yes | yes | yes, while it is enabled; require it again after the mod list changes |
| A mod | yes | only while debugging | yes, if enabled (see below) |

Dev scripts exist for developing and debugging the base game, not mods: their contents, and the scripts themselves, may change between game versions without notice. Mods can therefore require them only while they are being debugged, and must not depend on them once published:

```lua
-- Temporary, while debugging. Remove before publishing the mod.
local Trace = require("Dev.Lib.Trace")
```

Other mods can be required only while they are enabled. List them in your mod's dependencies, so that players enable them together with yours.

For mods your mod can work without (its optional dependencies), check with `IsModEnabled()` before requiring them. It takes a mod id and returns whether that mod is enabled and loaded:

```lua
if IsModEnabled("othermod") then
    local CounterLib = require("othermod.CounterLib")
    LogInfo("Counter is now " .. tostring(CounterLib.Increment()))
end
```

### Variables, Fields and Their Visibility

Scripts can store values in four places, each with its own visibility and lifetime:

```lua
local PrivateCounter = 0     -- this file only
This.ModuleCounter = 0       -- every script that has this Module's table
_ENV.SharedCounter = 0       -- every script of this Owner
_G.GlobalCounter = 0         -- every script of every Owner: Game, Dev and every mod
```

| Written as | Visible to | Survives a reload of the script | Lasts at most until |
| --- | --- | --- | --- |
| `local Name` | this file | no | the Module is reloaded or unloaded, or the Plain Script finishes |
| `This.Name` | every script that has the Module's table | no | the Module is reloaded or unloaded |
| `_ENV.Name` | every script of the same Owner | yes | the Owner is unloaded |
| `_G.Name` | every script of every Owner | yes | the end of the session |

#### Locals and This

Each run of a Plain Script has its own locals, so two runs never see each other's.

Tip: in Modules, locals of the file work as private fields and fields of `This` as public ones. Keep in a local what other scripts must not change, and let them read it through a function of `This`, as `Counter.lua` does (see Modules above).

#### The Owner's Globals

`_ENV.SharedCounter = 0` and a bare `SharedCounter = 0` write to the same place: the Owner's globals (the global variables shared by all scripts of one Owner), not ordinary Lua globals. Write the `_ENV` form when you mean it, so that a bare name reads as a forgotten `local`.

Function declarations are assignments too: `function Foo() end` writes `Foo` into the Owner's globals; write `local function Foo() end` or `function This.Foo() end` instead.

Prefer `This` and `require()` for sharing between files of a mod. Owner's globals work too, but nothing removes them when a Module unloads or reloads, and a file that reads one silently depends on another file having run first. They are the place for data that has to survive a reload; `ScriptLifecycle.md` covers it under `Keeping Data Across a Reload`.

#### _G

`_G.Name = value` writes an ordinary Lua global, on purpose. Anything in `_G` is visible to every mod, to the dev scripts and to the game, and the last write wins. Do not trust globals you did not write. The game never clears `_G` and never reports what is left in it, so removing values you wrote there is your job.

Tip: in mods, put values into `_G` only inside one table named after your mod id, such as `_G.mymod`, so that they do not overwrite values of other mods. Create it with `_G.mymod = _G.mymod or {}`, which keeps the table when the script reloads.

#### Sharing Between Owners

Another way to share values with scripts of other Owners is to return a function from your Module. The function reads its own Owner's globals, which the caller cannot read by name. For example, a library in the Dev Owner:

```lua
-- CounterLib.lua

local This = BeginModule {}

-- Belongs to the Dev Owner, invisible by name to other Owners
_ENV.DevCounter = 0

function This.Increment()
    _ENV.DevCounter = _ENV.DevCounter + 1
    return _ENV.DevCounter
end

return This
```

A mod uses it through the function:

```lua
local CounterLib = require("Dev.Lib.CounterLib")

-- DevCounter belongs to the Dev Owner, and a mod cannot read it by name
LogInfo("Counter is now " .. tostring(CounterLib.Increment()))
```

## Reaching the C++ Side

### The API Reference Folder

`<game folder>/Content/Lua/Reference/` lists everything on the C++ side scripts can use: classes, their functions and fields, structs and enums. Your code editor reads it for hints and autocompletion; open it yourself to see everything a type contains. It is generated from the game's source code, so it always matches the version you have.

Most classes, structs and enums have their own file under `Reference/Script/`. Everything else is in `Reference/Static.lua`: global functions, containers, delegates and the remaining types.

C++ classes, functions and fields missing from the API Reference may be reachable from scripts, but are not intended for them: the code editor gives no help with them, and they may change without notice.

#### Reading Annotations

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

Global getters return objects that serve as entry points to the C++ side.

```lua
local World = GetWorld()
local Pawn = GetPlayerPawn()
local Options = GetGameOptions()
```

Global getters return `nil` when their object does not exist at that moment (for example, while a world starts or shuts down) and write nothing to the log. Check what they return wherever the object may be missing.

Several come in pairs, one for the game map and one for the main menu: `GetPlayerController()` and `GetMenuPlayerController()`, `GetPlayerPawn()` and `GetMenuPlayerPawn()`. Called on the other kind of map, these getters return `nil` and write a warning. The full list is in `Reference/Static.lua`. See `GrimWild.md` for details.

### Engine Name Prefixes

Unreal type names start with a prefix letter that tells what kind of type it is:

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
| `Object:GetName()` | the instance's name |
| `Object:GetClass()` | the instance's class, as a `UClass` (see `UClasses` below) |
| `Object:GetOuter()` | the `UObject` the instance lives inside (see `Outers` in `UnrealConcepts.md`) |
| `Object:IsA(Class)` | whether the instance's class is `Class` or derives from it. With an interface as `Class`: whether the instance implements it (see `Interfaces` in `UnrealConcepts.md`) |

Functions called on the `UObject` type, with a dot:

| Call | Returns |
| --- | --- |
| `UObject.Load(ObjectPath)` | the asset at that Unreal Engine Reference Path; `Loading Blueprints and Assets` below explains it |

#### Methods of Derived Classes

A `UObject` returned from C++ has the methods of the class it was created as, not only those of the class the function declares. For example, `GetActorOfClass()` is declared to return `AActor`, but in the example below it returns `APlaytestScene`, so that class's methods can be called:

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

`GetPlayerPawn():GetClass() == AGPlayerPawn` is always `false`, without an error: a class name never equals a class returned by `GetClass()`. Use `GetPlayerPawn():IsA(AGPlayerPawn)` instead; `UnrealConcepts.md` explains why, and how to compare classes exactly.

Structs are not `UObject`s or `UClass`es and have none of the methods above.

### Loading Blueprints and Assets

Blueprints are classes made in the Unreal Editor on top of C++ classes; `UnrealConcepts.md` covers them under `Blueprints and the _C Suffix`.

C++ classes are part of the game's executable, so scripts reach them by name, as in `IsA(AActor)`. Blueprint classes and assets (textures, sounds, data tables) are separate files the game loads only when something needs them, and scripts load them by their Reference Path: `UClass.Load(...)` loads a Blueprint class, `UObject.Load(...)` loads an asset.

```lua
-- A class. Its path ends in _C.
local WindowClass = UClass.Load("/Game/UserInterface/WBP_MyWindow.WBP_MyWindow_C")

-- An asset: a texture, a material, a sound, a data table.
local Sound = UObject.Load("/Game/Tests/Audio/TestSound.TestSound")
```

What goes in the quotes is an Unreal Engine Reference Path, Unreal's own way of naming content. It is not a path on disk: shipped content lives inside `.pak` files and has no folders to browse.

For widgets on the screen, the Widget Inspector window shows each widget's class, and you can copy its path from there. For anything else, `UKismetSystemLibrary.GetPathName(Object)` returns the Reference Path of anything the game has already loaded. For example, the path of the player pawn's class, which `UClass.Load(...)` accepts:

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

|  | Taken from a field (`Obj.Field`) | Returned by a function (`Obj:GetField()`) |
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

### Keeping a Struct in a Variable

Structs read through fields, at any depth (`Obj.Struct.Inner`), are userdata that point into the data of the `UObject` the chain starts from, not copies. Variables holding such structs therefore depend on that `UObject`: after it is destroyed, using the variables can raise an error. Do not keep struct fields in variables that may outlive their `UObject`. When you need the value after its `UObject` is destroyed, store `:Copy()`: copies belong to Lua and stay usable as long as any variable refers to them.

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

See `ObjectsAndValues.md` for originals and copies, `Containers.md` for arrays, maps and sets, and `Delegates.md` for the delegate this mistake is easiest to make on.

### The WorldContext Parameter

Some functions are called on a type rather than a value, but still have to know which world they are acting on. You will spot them by a parameter called `WorldContext` or `WorldContextObject`. Pass `GetWorld()` into it. `GetWorld()` returns the `UWorld`: the level currently loaded (the main menu or the game map), with everything in it.

```lua
local Scene = UGameplayStatics.GetActorOfClass(GetWorld(), APlaytestScene)

local ViewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
```

Do not keep the world between calls: call `GetWorld()` again where you need it. The game destroys its world and creates a new one when it moves between the main menu and a game level, and a stored one does not survive that.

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

These write to the game's own log, which you can open while playing.

## Events

Grim Wild has an event-driven design, which means that arbitrary logic can run in response to most significant gameplay actions. Lua scripts can listen and react to these actions, such as a game speed change or a specific button click.

This is done in the form of Delegate fields held by game objects that are broadcast on action, firing all callbacks added to them. Terminology:

| Term | What it is |
| --- | --- |
| Delegate | a field on a `UObject` that is broadcast on a specific action |
| Listener | a binding of a callback to a Delegate |
| Callback | a function called when the Delegate fires.  |

### What a Callback Receives

Callbacks take the parameters listed after `fun` in the delegate's type. For example, `UGameWorld.OnGameSpeedChanged` fires when the game speed changes and sends one number:

```lua
-- API Reference

---...
---@field public OnGameSpeedChanged MulticastDelegate|fun(NewTimeSpeed: number)
---...
UGameWorld = {}
```

So its callback takes one parameter:

```lua
-- SpeedLogger.lua

local This = BeginModule {}

function This.OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

function This.OnLoad()
    -- Other listeners may already be on this delegate. Ours is added next to them, and all of them run.
    GetGameWorld().OnGameSpeedChanged:Add(This.OnSpeedChanged)
end

-- No delegate handling in OnUnload() is needed: unloading the Module removes its listeners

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

Multicast delegates can have any number of listeners at once; a broadcast calls all of them. Most delegates are of this kind. The API Reference names the type `MulticastDelegate`.

| Call | What it does |
| --- | --- |
| `MulticastDelegate:Add(Callback)` | Adds a delegate listener. Returns a `MulticastDelegateHandle`. |
| `MulticastDelegate:Remove(Callback)` | Removes that callback's delegate listener. Returns how many were removed. |
| `MulticastDelegate:Broadcast(...)` | Calls every delegate listener, with the arguments the signature calls for. |
| `MulticastDelegate:IsBound()` | Whether anything is listening. |

The `MulticastDelegateHandle` that `Add()` returns has one use: removing that delegate listener later. Keep it when you intend to remove the listener, and ignore it when you do not.

Adding the same function to the same delegate twice gives one listener, in any script. Running a Plain Script multiple times is different: every run creates a new function value and adds its own listener.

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

Some delegates hold only one listener. The API Reference names the type `Delegate`.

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

Nothing automatically removes delegate listeners of Plain Scripts when they finish running, and Plain Scripts have no `RemoveModuleListeners()` to call. Only unloading their Owner removes those listeners, so callbacks defined in Plain Scripts are mainly suited for quick prototyping, not for production code.

#### Example

```lua
-- LogSpeedChanges.lua, a Dev script

GetGameWorld().OnGameSpeedChanged:Add(function(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end)

-- End of the file. The listener remains: it runs on every broadcast until the session ends
-- or the UObject that has the delegate is destroyed.
```

Running that file twice, from the console or another script:

```lua
require("Dev.LogSpeedChanges")
require("Dev.LogSpeedChanges")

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
| `Looping?` | boolean | `true` repeats the call until the timer is cancelled; omitted, the call happens once |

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

### Who Owns Timers and Routines

Timers and routines belong to a Module the same way delegate listeners do, and unloading the Module cancels them. Timers and routines of Plain Scripts are not cancelled when the script finishes running: non-repeating timers still call their function, and routines still run to the end. Repeating timers run until they are cancelled or the Owner of the script is unloaded.

The engine's latent functions (such as `UKismetSystemLibrary.Delay`) cannot be used; use a timer or a routine instead.

`TimersAndRoutines.md` covers both in full.

## Checking Types and Results

The game checks every value a script passes to C++: a value of the wrong type written to a field or passed as an argument, or a misspelled field name, raises an error. A type check before the call would only repeat this check, so do not write one. Values that never reach C++, such as arguments of your own Lua functions, are not checked, and checking them is up to you.

Some failures, on the other hand, raise no error: an index outside an array, an element that was not found, a `UObject` that no longer exists. The game writes a warning, and the code continues with `nil` or `false` in place of the expected value. That value can then cause an error far from where the failure happened, so check what such calls return right where you get it. `Containers.md` covers lookups in arrays and maps.

## Limits

### The Lua Standard Library

Part of it is not present.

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

The game times every call it makes into script code, because scripts stuck in an infinite loop would freeze the game with no way out. When a call runs too long, the player gets a dialog offering to keep waiting or to stop the script. Therefore, spread long work across frames in `OnTick(...)` rather than doing it in one call.

The game also refuses script calls that nest too deep. This can happen even without any loop in your code: for example, if your script changes a value, then the game broadcasts the change, then another script's delegate listener runs and changes a value of its own, and the chain grows. When it gets too deep, the innermost call is refused.

The values of both limits may change between game versions; do not depend on a particular number.
