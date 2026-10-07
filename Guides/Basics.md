# Basics

Grim Wild runs Lua 5.4.3 inside Unreal Engine 5.3.2. A script reads and changes the running game through the same C++ API the game itself uses.

This page covers what a script file looks like, how the game loads and unloads it, where scripts live and which values they share, how to reach the C++ side, how to react to events and run something later, and what happens when something goes wrong. The other pages go deeper on one subject each and are listed at the end.

## Terminology

| Term | Meaning |
| --- | --- |
| Script | Lua code the game runs, either a `.lua` file or code run with `lua.do`. |
| Module | A Script whose file calls `BeginModule`. A Module is either loaded or unloaded. Its first load creates its table, and every later load, reload and `require()` uses that same table until its Owner is unloaded. |
| Plain Script | A Script whose file never calls `BeginModule`. |
| Owner | The base game, the dev scripts, or one mod. Every Script has one, and it decides where the file lives, how it is addressed, and which other Scripts share globals with it. |
| Owner's globals | The global variables shared by all Scripts of one Owner. |

## The Two Kinds of Script

### Plain Scripts

A Plain Script is a file the game runs and does not keep. It is never added to the list of loaded Modules. Nothing it did is undone automatically when it finishes: listeners it added, actors it spawned and values it wrote remain until something removes them.

```lua
-- ReportPawnClass.lua, a complete Plain Script, in Content/Lua/Dev/

local PlayerPawn = GetPlayerPawn()

if PlayerPawn then
    LogInfo("Player pawn class: " .. PlayerPawn:GetClass():GetName())
else
    LogWarn("No player pawn in this world")
end

-- End of the file: the Script has finished, and its local variables are no longer used.
-- Running the file again starts from the first line.
```

The file never calls `BeginModule`, and that is what tells the game which kind it is.

Each run is independent: the file runs from the start and creates new functions and values, and nothing from an earlier run is reused. Values it wrote into its Owner's globals remain there after the run; `Variables, Fields and Their Visibility` below covers how long they last.

#### Running Scripts From the Console

The tilde key (`~`) opens the console. Two commands run Lua from it.

| Command | What it runs |
| --- | --- |
| `lua.do <code>` | the code after the command, as a Plain Script owned by `Dev`; the code is one line, and several statements fit on it, separated by spaces |
| `lua.dofile <require path>` | the file at that require path, exactly as `require()` would; `Require Paths` below explains the path |

Running one line of code:

```
lua.do LogInfo(GetPlayerPawn():GetClass():GetName())
```

Running a file:

```
lua.dofile Dev.ReportPawnClass
```

### Modules

A Module is a file that starts with `local This = BeginModule { ... }` and ends with `return This`. `BeginModule` creates the Module's table, and every `require()` of the file returns that same table.

The game calls these functions on a Module, and reads this field, when they are present. Do not call them yourself.

```lua
-- MyModule.lua, a complete Module template

local This = BeginModule {
    ---Whether OnTick() starts running once the Module has loaded.
    StartWithTickEnabled = false,
}

---Runs once, after the whole file has loaded.
function This:OnConstruct()
end

---Runs once per frame, while ticking is enabled.
---@param DeltaTime number seconds since the previous frame
function This:OnTick(DeltaTime)
end

---Runs once, when this Module is unloaded.
function This:OnDestruct()
end

return This
```

`BeginModule { ... }` and `return This` are what make the file a Module. Call `BeginModule` once, as the first statement of the file's top-level code, the code outside any function, and put fields such as `StartWithTickEnabled` inside its braces. The field and the functions are each optional, so the smallest complete Module is:

```lua
-- MinimalModule.lua, the smallest complete Module

local This = BeginModule {}

return This
```

Name the table `This` in every Module. Do not put a `---@class` line above `BeginModule`: the IDE already completes the Module's own fields, in this file and in the files that require it.

What each part of the template is for:

#### This:OnConstruct()

Purpose: work that needs the whole file declared first, such as adding listeners, creating widgets and starting timers.

Runs once, after the whole file has run. A `require()` of the Module returns only after `OnConstruct()` has finished. A reload calls it again.

Listeners, timers and routines added in the top-level code belong to the Module as well. The two places differ on an error: an error in the top-level code removes them and does not call `OnDestruct()`, so whatever that code already changed in the game remains. Therefore, change the game from `OnConstruct()`. `ScriptLifecycle.md` covers both cases under `Top-Level Code and OnConstruct()`.

#### Ticking

A tick is one pass of the game's main loop, run once per frame. If the Module has an `OnTick()`, the game calls it every frame while ticking is enabled.

```lua
local This = BeginModule {
    StartWithTickEnabled = true,
}

local ElapsedTime = 0

function This:OnTick(DeltaTime)
    ElapsedTime = ElapsedTime + DeltaTime

    if ElapsedTime >= 5.0 then
        LogInfo("Five seconds since load")
        This:SetTickEnabled(false) -- stop OnTick() execution
    end
end

return This
```

Write `StartWithTickEnabled` explicitly, `true` or `false`, in every Script that has an `OnTick()`. It costs one line and puts the state of the tick in front of whoever opens the file.

An `OnTick()` costs time every frame while ticking is enabled, even an empty one. Keep ticking off whenever there is nothing to do each frame: start with `StartWithTickEnabled = false`, or call `This:SetTickEnabled(false)` once the work is done.

`SetTickEnabled()` takes effect only once `OnConstruct()` has returned. In the top-level code and in `OnConstruct()`, set `StartWithTickEnabled` instead.

#### This:OnDestruct()

Purpose: undo what setup did.

Runs once, the moment the Module is unloaded: from `Unload()`, from `Reload()` before the new version loads, when its Owner is unloaded, and when the game session ends. `ScriptLifecycle.md` covers each case.

The listeners, timers and routines the Module created are removed automatically, right after `OnDestruct()` returns. Everything else the Script created is yours to undo: widgets you added to the interface, actors you spawned, values you wrote into `_G`.

At the end of the session the world may already be gone, so a global getter called from `OnDestruct()` can return `nil`. Check what it returns before using it:

```lua
-- ResetZoom.lua, a complete Module, in Content/Lua/Dev/

local This = BeginModule {}

function This:OnConstruct()
    GetPlayerPawn():SetCurrentZoom(0.5)
end

function This:OnDestruct()
    -- At the end of the session there may be no pawn left
    local PlayerPawn = GetPlayerPawn()
    if not PlayerPawn then
        return
    end

    PlayerPawn:SetCurrentZoom(1.0)
end

return This
```

Fields of `This` and locals of the file do not survive a reload, because a reload empties the table and runs the file from scratch. `Variables, Fields and Their Visibility` below lists what does survive one.

#### The Methods the Game Adds

The game adds these to the Module's table, and you never define them yourself. Any Script that has the table can call them: `This:Unload()` inside the Script, `SomeModule:Unload()` from another.

| Method | What it does |
| --- | --- |
| `This:Unload()` | Unloads this Module: its listeners, timers and routines stop being called, `OnDestruct()` runs before the call returns, and the table is emptied. Until the Module is loaded again, any use of the table raises an error. |
| `This:Reload()` | Unloads this Module and loads its file again into the same table. Returns whether the Module is loaded when the call returns. |
| `This:IsLoaded()` | Returns whether this Module is loaded. The one method that still works after `Unload()`. |
| `This:SetTickEnabled(bEnabled)` | Turns `OnTick()` execution on or off. |
| `This:RemoveModuleListeners()` | Removes every listener this Module added, on every delegate. Returns how many. |
| `This:RemoveModuleListenersFrom(Delegate)` | Removes every listener this Module added to that one delegate. Returns how many. |

## Which Script Kind To Write

Answer these to pick a kind for the Script you are about to write.

| Condition | Script Kind |
| --- | --- |
| The work is over by the time the last line has run | Plain Script |
| It is a one-off action you trigger by hand while developing | Plain Script |
| It needs ticking | Module |
| It needs delegate listeners | Module |
| It starts a repeating timer | Module |
| Another Script needs to call your functions | Module |
| You want to unload or reload it while the game is running | Module |

Do not write a library as a Plain Script. Every `require()` runs a Plain Script again, so each caller gets its own copy of its functions and its state, and a Plain Script required from `OnTick()` runs its whole body every frame.

## Dots and Colons

Define your own functions with a dot. The functions the game calls are the exception, and they take a colon:

```lua
function This:OnConstruct() end
function This:OnTick(DeltaTime) end
function This:OnDestruct() end
```

A colon adds a hidden first parameter called `self`. The game calls these functions with the Module table, which is what fills that parameter. A callback, on the other hand, is called with the delegate's own arguments, so the hidden parameter takes the place of the first one and every argument after it shifts along.

```lua
function This:OnOverlap(OtherActor)
end

-- WRONG: the colon adds a hidden self parameter, which swallows the first argument
GetPlayerPawn().OnActorBeginOverlap:Add(This.OnOverlap)
```

The game refuses this version rather than letting it run. This applies everywhere a Script passes a function to the game, not only to `Add()`.

```lua
function This.OnOverlap(OverlappedActor, OtherActor)
end

-- CORRECT: the first parameter is the first argument the delegate actually sends
GetPlayerPawn().OnActorBeginOverlap:Add(This.OnOverlap)
```

Call a C++ function the way the API Reference writes it; `The API Reference Folder` below explains where to find it. A dot means the function belongs to the type itself, class or struct, and is called on the type, not on a value of it.

```lua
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

Loading a Script means the game compiles the file and runs it. For a Module it then adds the Module to its list of loaded Modules and calls `OnConstruct()`. Unloading a Module means removing it: the Module is removed from the list, its listeners, timers and routines stop being called, `OnDestruct()` runs, and the table is emptied. Plain Scripts are never in the list, so there is nothing about them to unload.

`require()` loads a Script by its require path, the dotted name described under `Owners` below, and returns what the file returns. For a Module, that is its table: the first `require()` loads the file, and later ones return the same table without running it again. Once the Module has been unloaded, the next `require()` loads it again into that same table. A Plain Script runs again in full on every `require()`, which returns the value the file returns, or `nil` when it returns nothing.

You can keep the table `require()` returns in a variable and use it to call the Module's functions and read its fields:

```lua
local CommonLib = require("Dev.Lib.CommonLib")
CommonLib.DoSomething()
CommonLib.DoSomethingElse()
```

The variable keeps working when that Module is reloaded, and runs the new version. While the Module is unloaded, any use of the table raises an error; `CommonLib:IsLoaded()` is the check.

Global functions that work with a Module by its require path:

| Function | Returns |
| --- | --- |
| `IsScriptLoaded(RequirePath)` | whether a Module is loaded at that path |
| `UnloadScript(RequirePath)` | whether a Module was loaded at that path when the call was made |
| `ReloadScript(RequirePath)` | whether the Module is loaded when the call returns |

They act on Modules only. For a Plain Script, `IsScriptLoaded()` returns `false`, and `UnloadScript()` and `ReloadScript()` do nothing and return `false`. For example:

```lua
if IsScriptLoaded("mod_mymod.Systems.Weather") then
    ReloadScript("mod_mymod.Systems.Weather")
end
```

`ScriptLifecycle.md` covers reloads, unloads and the failure cases in full.

## Owners

Every Script has one Owner, and the Owner is the first part of its require path.

| Owner | Prefix | Scripts live in | What it is for | Require path example |
| --- | --- | --- | --- | --- |
| The base game | `Game` | `Content/Lua/Game/` | Scripts the game runs during gameplay | `Game.Robots.Brain` |
| Dev scripts | `Dev` | `Content/Lua/Dev/` | Debugging the base game | `Dev.TraceUnwantedObjects` |
| A mod | `mod_<mod id>` | `<mod folder>/Scripts/mod_<mod id>/` | Everything the mod ships | `mod_mymod.main` |

Each Owner's folder is named exactly like its prefix. A mod id consists only of lowercase letters, digits and underscores, so a mod's folder name is always lowercase.

How the Scripts of each Owner run:

| Owner | How its Scripts run |
| --- | --- |
| The base game | through `require()` from any Script, or `lua.dofile` |
| Dev scripts | from the Dev UI, through `require()` from any Script, or `lua.dofile` |
| A mod | its `main.lua` loads when the mod is enabled; other files through `require()` or `lua.dofile`, while the mod is enabled |

### Require Paths

A require path is the path of the file starting from its Owner's folder, with folders written as dots and `.lua` left off. A file at `<mod folder>/Scripts/mod_mymod/Systems/Weather.lua` is:

```lua
local Weather = require("mod_mymod.Systems.Weather")
```

`require()` ignores case.

Do not put a dot in the name of a script file, or of a folder inside a script folder. Dots separate the parts of a path, so `require()` cannot load a file named that way.

### Requiring Another Owner's Scripts

Any Script can require Scripts of any other Owner; requiring a mod has two extra rules, described below. A mod can use the game's Scripts, the dev scripts, or a library from another mod, and the dev scripts can use the game's.

For example, while debugging a mod you can require a dev script, and remove the line before publishing:

```lua
-- Temporary, while debugging. Remove before publishing the mod.
local Trace = require("Dev.Lib.Trace")
```

Dev scripts can be required, but they exist for developing and debugging the game. Their contents, and the Scripts themselves, may change between game versions without notice.

A mod you require has to be enabled. If you require it while your mod is loading, from `main.lua` or from the top-level code of a file `main.lua` requires, it also has to be ordered before yours in the mod list; otherwise `require()` raises an error. Check with `IsModEnabled()` before requiring a mod that may not be enabled. It takes the mod id and returns whether the mod is enabled:

```lua
if IsModEnabled("othermod") then
    local CounterLib = require("mod_othermod.CounterLib")
    LogInfo("Counter is now " .. tostring(CounterLib.Increment()))
end
```

Game and Dev Scripts do not require a mod's Scripts. That is because a mod is optional, and every mod is unloaded and loaded again whenever the list of enabled mods changes, so a Game or Dev Script that keeps a mod's table keeps an outdated one.

### Variables, Fields and Their Visibility

Four places to store a value:

```lua
local PrivateCounter = 0     -- this file only
This.ModuleCounter = 0       -- every Script that has this Module's table
_ENV.SharedCounter = 0       -- every Script of this Owner
_G.GlobalCounter = 0         -- every Script of every Owner: Game, Dev and every mod
```

| Written as | Visible to | Survives a reload of the Script | Lasts at most until |
| --- | --- | --- | --- |
| `local Name` | this file | no | the Module is reloaded or unloaded, or the Plain Script finishes |
| `This.Name` | every Script that has the Module's table | no | the Module is reloaded or unloaded |
| `_ENV.Name` | every Script of the same Owner | yes | the Owner is unloaded |
| `_G.Name` | every Script of every Owner | yes | the end of the session |

`ScriptLifecycle.md` covers when an Owner is unloaded.

`_ENV.SharedCounter = 0` and a bare `SharedCounter = 0` write to the same place: the Owner's globals, not an ordinary Lua global. Write the `_ENV` form when you mean it, so that a bare name reads as a forgotten `local`.

A function declaration is an assignment like any other. `function Foo() end` writes `Foo` into the Owner's globals; write `local function Foo() end` or `function This.Foo() end` instead.

In a mod, keep values out of the Owner's globals. Two files of the same mod using the same name overwrite each other with no warning, and which one wins depends on the order they were required in. Share between files through `This` and `require()`. The one exception is a single table that keeps data across a reload; `ScriptLifecycle.md` covers it under `Keeping Data Across a Reload`.

`_G.Name = value` writes an ordinary Lua global, on purpose. Anything in `_G` is visible to every mod, to the dev scripts and to the game, and the last write wins. For uniqueness, you may use a name that contains your mod id. Do not trust a global you did not write. The game never clears `_G` and never reports what is left in it, so removing a value you wrote there is your job.

Another way to share a value with Scripts of another Owner is to return a function from your Module. The function reads its own Owner's globals, which the caller cannot read by name. For example, a library in the Dev Owner:

```lua
-- CounterLib.lua, a complete Module, in Content/Lua/Dev/Lib/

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

`Reference/` lists everything on the C++ side a Script can use: classes, their functions and fields, structs and enums. Your IDE reads it for autocompletion; you read it to find what exists.

It holds one file per class, struct and enum under `Reference/Script/`. Everything with no C++ class behind it is in one file, `Reference/Static.lua`: the global functions, the containers, the delegates, and the other types that exist only in Lua.

Not everything the engine has is there. A class, function or field missing from the API Reference is not intended for Scripts: the IDE gives no help with it, and it may change without notice. Such a member often still works when called; do not rely on that.

#### Reading Annotations

| Annotation | What it means |
| --- | --- |
| `---@return` | a returned value; several lines mean several values, in that order |
| `[out, modified in place]` | the argument you pass is filled in, and is not among the returned values |
| `?` after a parameter name | optional parameter, can be left out |
| `[default: ...]` | the value used when the optional parameter is left out |
| `---@overload fun(...)` | another way to call the function; on a struct, a set of arguments it can be created with |
| `---@operator` | arithmetic the type supports; `ObjectsAndValues.md` covers how it differs from the methods |
| `fun(...)` as a parameter type | pass a function with specific arguments; the game calls it later with these arguments |
| `TSubclassOf<APawn>` as a type | a class: in this case, `APawn` or any class derived from it |

A parameter marked `?` can be left out, and the value in `[default: ...]` is what the function uses instead.

```lua
---@param NewLocation FVector2D
---@param bTeleport? boolean @[default: false]
function AGPlayerPawn:SetCameraLocation(NewLocation, bTeleport) end
```

Called as:

```lua
GetPlayerPawn():SetCameraLocation(FVector2D(10, 56))
```

Several returned values come back the way Lua returns several values.

```lua
---@return boolean
---@return number LocationX
---@return number LocationY
function APlayerController:GetMousePosition() end
```

Called as:

```lua
local bOk, MouseX, MouseY = GetPlayerController():GetMousePosition()
```

An Out Parameter is the other case: you create the value yourself, pass it in, and the function fills it.

```lua
---@param LightSourceId integer
---@param OutLightSource FLightSource @[out, modified in place]
---@return boolean
function ULightManager:GetLightSource(LightSourceId, OutLightSource) end
```

Called as:

```lua
local OutLight = FLightSource()

if LightManager:GetLightSource(Id, OutLight) then
    LogInfo(tostring(OutLight.Intensity))
end
```

Give an Out Parameter a variable of the right type, never `nil` and never a plain Lua table.

### Global Getters

Global functions return the game's main objects, the entry points to the C++ side.

```lua
local World = GetWorld()
local Pawn = GetPlayerPawn()
local Options = GetGameOptions()
```

A global getter returns `nil` when its object does not exist at that moment, for example while a world starts or shuts down, and writes nothing to the log. Check what it returns wherever the object may be missing.

Several come in pairs, one for the game map and one for the main menu: `GetPlayerController()` and `GetMenuPlayerController()`, `GetPlayerPawn()` and `GetMenuPlayerPawn()`. Called on the other kind of map, such a getter returns `nil` and writes a warning. The full list is in `Reference/Static.lua`.

### Engine Name Prefixes

Every Unreal type name starts with a letter naming what kind of type it is.

| Prefix | What it is |
| --- | --- |
| `U` | a `UObject`, or a class derived from it, or an interface; `UnrealConcepts.md` covers interfaces |
| `A` | an actor, derived from `AActor` |
| `F` | a struct, a plain value with fields |
| `T` | a container or template, such as `TArray` |
| `E` | an enum |
| none | a type that exists only in Lua, such as `MulticastDelegate` or `TimerHandle` |

### Calling C++ Methods

Lua does not check the C++ type a value was declared as: any method of the value's real class can be called. For example, `GetActorOfClass()` is declared to return `AActor`, but the object it returns here is an `APlaytestScene`, so it has that class's methods:

```lua
local Scene = UGameplayStatics.GetActorOfClass(GetWorld(), APlaytestScene)
local Level = Scene:GetGameLevel()
```

### UObjects

`UObject` is the C++ base class the engine builds nearly everything on. Actors, widgets, managers and settings are all `UObject`s, and so is almost anything a global getter returns.

Called on a `UObject` instance:

| Call | Returns |
| --- | --- |
| `Object:IsValid()` | whether the `UObject` instance still exists |
| `Object:GetName()` | the instance's name, with no path in front |
| `Object:GetClass()` | the `UClass` the instance belongs to |
| `Object:GetOuter()` | the `UObject` the instance lives inside |
| `Object:IsA(Class)` | whether the instance is of that class or derived from it, or implements that interface |

Called on the `UObject` type, with a dot:

| Call | Returns |
| --- | --- |
| `UObject.Load(ObjectPath)` | the asset at that Unreal Engine Reference Path; `Loading Content by Reference Path` below explains the path |

```lua
local Target = GetPlayerPawn()

-- IsA answers yes for the object's own class and for every class it derives from
if Target:IsA(AActor) then
    LogInfo("The player pawn is an actor")
end
```

### UClasses

A `UClass` is a class as a value: a Script can store it in a variable and pass it to functions. Pass a class by writing its name, as in `IsA(AActor)`.

Called on a class:

| Call | Returns |
| --- | --- |
| `Class:GetName()` | the class name |
| `Class:IsChildOf(TargetClass)` | whether this class is that one or derives from it, or implements that interface |
| `Class:GetDefaultObject()` | the class default object, the template every new `UObject` instance of this class takes its default values from |

Called on the `UClass` type, with a dot:

| Call | Returns |
| --- | --- |
| `UClass.Load(Path)` | the class at that Unreal Engine Reference Path |

```lua
-- AGPlayerPawn derives from APawn, so this is true
local bDerives = AGPlayerPawn:IsChildOf(APawn)

-- The class default object: the template every new APawn takes its default values from
---@type APawn
local Defaults = APawn:GetDefaultObject()
```

Comparing two classes, with `==` or with `IsA()`, does not behave the way it looks. `UnrealConcepts.md` explains why and what to use instead.

Structs are not `UObject`s or `UClass`es and have none of the methods above.

### Loading Content by Reference Path

`UObject.Load(...)` loads an asset. `UClass.Load(...)` loads a class.

```lua
-- A class. Its path ends in _C.
local WindowClass = UClass.Load("/Game/UserInterface/Dev/WBP_UPropertyViewer.WBP_UPropertyViewer_C")

-- An asset: a texture, a material, a sound, a data table.
local Sound = UObject.Load("/Game/Tests/Audio/TestSound.TestSound")
```

What goes in the quotes is an Unreal Engine Reference Path, Unreal's own way of naming content. It is not a path on disk: shipped content lives inside `.pak` files and has no folders to browse. Copy a Reference Path from the Unreal Editor rather than assembling one by hand. Because it needs the Unreal Editor, loading by path is used mostly in Dev scripts. `UnrealConcepts.md` explains the `_C` suffix and why a class and an asset are not interchangeable.

### Creating Structs

The arguments a struct type accepts at creation are listed in the API Reference as `---@overload` lines, one line per set of arguments:

```lua
---@class FVector2D : Struct
---@overload fun(): FVector2D @Both components zero.
---@overload fun(XY: number): FVector2D @The same value in both components.
---@overload fun(X: number, Y: number): FVector2D
---@overload fun(Other: FVector2D): FVector2D @A copy.
```

A struct type with no `---@overload` lines creates an empty value, filled in manually field by field. For example:

```lua
-- With arguments: one line is enough
local Position = FVector2D(10, 56)

-- Without arguments: every field is filled in by hand
local Text = FEText()
Text.InlineText = "Hello"
```

### A Struct Field Is the Original, a Returned Struct Is a Copy

Reading a struct through a field, `A.B`, gives you the original: writing into it changes the data of whatever `A` is, a `UObject` or another struct. A struct returned by a function is a copy, so writing into it changes nothing on the C++ side.

```lua
local Size = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
Size.X = 1280 -- WRONG: the returned struct is a copy, so the viewport is unaffected

---@type UGButton
local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())
Button.WidgetColorStyle.Emphasis = EWidgetEmphasis.High -- CORRECT: the field is the original
Button:ApplyStyle()
```

The wrong version reports nothing and has no effect.

Other values work differently: a `UObject` is never copied, numbers, strings and booleans are always copied, and an Out Parameter is filled in place.

A struct read through a field reaches Lua as a userdata that points into its owner's data, not as a copy. A variable holding such a struct therefore depends on the `UObject` it was read from: after that `UObject` is destroyed, using the variable can raise an error. Do not keep a struct field in a variable that may outlive its `UObject`. When you need the value itself, store `:Copy()`: a copy belongs to Lua and stays usable as long as any variable refers to it.

```lua
---@type UGButton
local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())

-- The copy stays usable after the button is destroyed
local SavedStyle = Button.WidgetColorStyle:Copy()
```

`UObject`s are the exception: they are never copied, and they have no `Copy()`. Two variables that received the same actor refer to that same actor, and a change made through one is visible through the other.

`ObjectsAndValues.md` covers the rule in full, `Containers.md` covers arrays, maps and sets, and `Delegates.md` covers the delegate this mistake is easiest to make on.

### The WorldContext Parameter

Some functions are called on a type rather than a value, but still have to know which world they are acting on. You will spot them by a parameter called `WorldContext` or `WorldContextObject`. Pass `GetWorld()` into it. `GetWorld()` returns the `UWorld`: the level currently loaded, the main menu or the game map, with everything in it.

```lua
local Scene = UGameplayStatics.GetActorOfClass(GetWorld(), APlaytestScene)

local ViewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
```

Do not store the world. Call `GetWorld()` again where you need it. The game destroys its world and creates a new one when it moves between the main menu and a game level, and a stored one does not survive that.

### Prefer the Game's Own Functions

Where the game and the engine both offer a way to do something, use the game's. For example: `GetPlayerPawn()` rather than the engine's generic way of finding a pawn, `LogInfo()` rather than Lua's own printing, `UWidgetLib` rather than assembling widgets by hand.

The game's versions do the surrounding bookkeeping the engine's do not. Use an engine function where the game offers no equivalent.

### Useful Libraries

C++ classes whose names end in `Lib`, `Library`, `Statics` or `Utils` hold nothing but static functions, so everything on them is called with a dot, on the library itself.

The game's own:

| Library | What it covers |
| --- | --- |
| `UEnvisionStatics` | game framework code |
| `UWidgetLib` | creating the game's own widgets |

The engine's:

| Library | What it covers |
| --- | --- |
| `UGameplayStatics` | general engine access |
| `UKismetMathLibrary` | vectors, rotators, interpolation, random numbers |
| `UKismetSystemLibrary` | general system utilities |
| `UKismetRenderingLibrary` | render targets and drawing into them |
| `UWidgetLayoutLibrary` | viewport size, screen positions, slot layout |
| `UWidgetBlueprintLibrary` | engine-side widget helpers |
| `USlateBlueprintLibrary` | UI geometry and coordinate conversion |

### Writing to the Log

```lua
LogInfo("Something happened")
LogWarn("Something looks wrong")
LogError("Something is broken")
```

These write to the game's own log, which you can open while playing.

## Events

To react to something in the game, a Script adds a listener to a delegate. A delegate is a field on a `UObject` that the game broadcasts when that thing happens. A listener is a function called "callback", that runs on every broadcast.

### What a Callback Receives

A callback receives the arguments listed after `fun` in the delegate's type. For example, `UGameWorld.OnGameSpeedChanged`, which fires when the game speed changes, sends one number:

```lua
---@field public OnGameSpeedChanged MulticastDelegate|fun(NewTimeSpeed: number)
```

So its callback takes one parameter:

```lua
local GameWorld = GetGameWorld()

-- What we want to run when the game broadcasts the delegate
local function OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

-- C++ listeners may already be on this delegate. Ours is added next to them, and all of them run.
GameWorld.OnGameSpeedChanged:Add(OnSpeedChanged)
```

### Multicast Delegates: Several Listeners

A multicast delegate can have any number of listeners at once; a broadcast calls all of them. Most delegates are of this kind. The API Reference names the type `MulticastDelegate`.

| Call | What it does |
| --- | --- |
| `Delegate:Add(Callback)` | Adds a listener. Returns a `MulticastDelegateHandle`. |
| `Delegate:Remove(Callback)` | Removes that callback's listener. Returns how many were removed. |
| `Delegate:Broadcast(...)` | Calls every listener, with the arguments the signature calls for. |
| `Delegate:IsBound()` | Whether anything is listening. |

The `MulticastDelegateHandle` that `Add()` returns has one use: removing that one listener later. Keep it when you intend to remove the listener, and ignore it when you do not.

Adding the same function to the same delegate twice gives one listener, in any Script. A Plain Script run twice is different: each run creates a new function, so each run adds a listener.

To remove a listener, pass its callback to `Remove()`:

```lua
local GameWorld = GetGameWorld()

local function OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

GameWorld.OnGameSpeedChanged:Add(OnSpeedChanged)
GameWorld.OnGameSpeedChanged:Remove(OnSpeedChanged)
```

The handle removes the same listener without needing the callback:

```lua
local GameWorld = GetGameWorld()

local function OnSpeedChanged(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end

local SpeedHandle = GameWorld.OnGameSpeedChanged:Add(OnSpeedChanged)
SpeedHandle:Remove()
```

A callback written inline has no name to pass to `Remove()`, so the handle is the only way to remove it.

```lua
local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())

local ClickHandle = Button.OnClicked:Add(function() LogWarn("Clicked the button!") end)

ClickHandle:Remove()
```

`Remove()` on a handle is safe to call without checking first; a listener that is already removed is left as it is.

### Single-Cast Delegates: Only One Listener

Some delegates hold only one listener. The API Reference names the type `Delegate`.

| Call | What it does |
| --- | --- |
| `Delegate:Bind(Callback)` | Binds the callback, replacing any previous listener. |
| `Delegate:Unbind()` | Removes the bound callback. |
| `Delegate:IsBound()` | Whether a listener is bound. |
| `Delegate:Execute(...)` | Calls the listener. The single-listener counterpart of `Broadcast()`. |

`Bind()` returns no handle, so `Unbind()` is the only way to remove the listener.

```lua
SomeObject.OnFinished:Bind(This.OnFinished)  -- bind the listener
SomeObject.OnFinished:Unbind()               -- remove it
```

`Bind()` silently replaces the listener already bound, including C++ and Blueprint listeners. `Delegates.md` shows how to check first.

### Listeners and Module Unloading

Unloading a Module removes every listener it added, so `OnDestruct()` does not have to. A listener belongs to the Module where its callback is written, which matters once callbacks come from a library; `ScriptLifecycle.md` covers that. `Delegates.md` lists every way to remove a listener by hand, and which of them also remove listeners you did not add.

### Listeners From a Plain Script

Listeners added by a Plain Script are removed automatically only when its Owner is unloaded. It means that for a Dev script, they remain until the end of the session. A Plain Script has no Module table, so `RemoveModuleListeners()` is not among the things it can call. Therefore, adding listeners from a Plain Script is mainly for quick prototyping in Dev scripts.

```lua
-- LogSpeedChanges.lua, a complete Plain Script, in Content/Lua/Dev/

GetGameWorld().OnGameSpeedChanged:Add(function(NewTimeSpeed)
    LogInfo("Game speed is now " .. NewTimeSpeed)
end)

-- End of the file. The listener remains: it runs on every broadcast until the session ends
-- or the object that owns the delegate is destroyed.
```

Requiring that file twice, from the console or another Script:

```lua
require("Dev.LogSpeedChanges")
require("Dev.LogSpeedChanges")
```

Each `require()` runs the file again and creates a new function, so the delegate now carries two listeners and one speed change writes two lines.

Use a Module for listeners you need to remove later.

## Timers and Routines

### Timers

`SetTimer(Seconds, Function, Looping?)` calls a function after a delay, once or repeatedly.

| Argument | Type | Meaning |
| --- | --- | --- |
| `Seconds` | number | the delay before the call; for a repeating timer, also the interval between calls |
| `Function` | function | what to call |
| `Looping?` | boolean | `true` repeats the call until the timer is cancelled; left out, the call happens once |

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

`Cancel()` is safe to call without checking first; a timer that has already fired or been cancelled is left as it is.

### Routines

`Routine()` runs a function that can pause itself. `Wait(Seconds)` inside it pauses the function and continues it once the delay has passed, with every local variable as it was. `Routine()` returns a `TimerHandle`, and `Cancel()` on it ends the routine.

```lua
Routine(function()
    LogInfo("Now")
    Wait(1)
    LogInfo("One second later")
end)
```

`Wait()` works only inside a function passed to `Routine()`. Anywhere else, including directly in `OnTick()` or in a listener, it raises an error.

### Who Owns Them

Timers and routines belong to a Module the same way delegate listeners do, and unloading the Module cancels them. In a Plain Script, a timer that fires once and a routine both run to the end. A repeating timer runs until its Owner is unloaded.

The engine's latent functions, such as `UKismetSystemLibrary.Delay`, cannot be used; use a timer or a routine instead.

`TimersAndRoutines.md` covers both in full.

## When Something Goes Wrong

A mistake in the code stops the function it happened in; a value that does not fit only writes a warning.

| Case | Result | Examples |
| --- | --- | --- |
| A mistake in the code, the same on every run | The Script stops at that line: the rest of the function, and of the functions that called it, does not run. The log shows the error with the file and line. | a misspelled field name when writing it, a value of the wrong type for a field or an argument |
| A value that does not fit this time | The function continues. The log shows a warning. | an index outside an array, an element that was not found, a `UObject` that no longer exists |

Therefore, do not write type checks: a value of the wrong type is reported at the line where it happens. Check results instead; `Containers.md` covers what a lookup in an array or a map returns when nothing is found.

An error does not unload the Module: it stays loaded, and the game keeps calling its functions. `ScriptLifecycle.md` covers errors while a Module loads.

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

The game times every call it makes into script code, because a Script that never stops would freeze the game with no way out. When a call runs too long, the player gets a dialog offering to keep waiting or to stop the Script. Therefore, spread long work across frames in `OnTick()` rather than doing it in one call.

The game also refuses a script call that nests too deep. This can happen even without any loop in your code: for example, if your Script changes a value, then the game broadcasts the change, then another Script's listener runs and changes a value of its own, and the chain grows. When it gets too deep, the innermost call is refused.

The values of both limits may change between game versions; do not depend on a particular number.

## Code Style

The project follows Unreal's naming conventions rather than the ones usual in Lua.

- PascalCase for variables and functions.
- Booleans named for what being true means, with a `b` in front when they mirror an engine field.
- Require paths written the way the folders and files are actually named, so a path can be checked by looking at the folder.

Annotate your functions with LuaLS annotations, the format Lua Language Server reads, the same way the API Reference does.

```lua
---Returns how many items the container currently holds.
---@param Container UInventoryContainer
---@return integer
function This.CountItems(Container)
```

The IDE then flags a value of the wrong type as you type; otherwise it is reported only when the line runs.

## See Also

- `UnrealConcepts.md`: what you need to know about Unreal itself before writing anything past a first script. `UObject`s and `UClass`es, Blueprints and the `_C` suffix, actors, components, widgets, worlds and settings.
- `ObjectsAndValues.md`: how long a value stays usable, what is copied and what is not, and how to keep a `UObject` from being collected.
- `Containers.md`: arrays, maps and sets.
- `ScriptLifecycle.md`: loading order, reloads, Owners, what is removed when a Module is unloaded, and which Module owns a listener or a timer.
- `Delegates.md`: events in full.
- `TimersAndRoutines.md`: delays, repeating timers and routines.
- `DynamicState.md`: the properties that live on game objects.
- `UserInterface.md`: widgets, buttons and text.
