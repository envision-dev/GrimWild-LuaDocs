# Script Lifecycle

Owners, Modules and Plain Scripts load and unload at defined moments, and what a script added is removed with its Module or Owner. `Basics.md` covers the everyday cases, and this guide covers the details.

## Owners

### When an Owner Exists

| Owner | Loaded | Unloaded |
| --- | --- | --- |
| `Game` | when the game starts | when the game session ends |
| `Dev` | when the game starts | when the game session ends |
| `<mod id>` | when the game starts with the mod enabled, and every time the player applies the mod list | every time the player applies the mod list, and when the game session ends |

Applying the mod list unloads the Owners of all enabled mods and loads them all again, not only the ones that were switched. Anything a mod keeps in its Owner's globals therefore does not survive another mod being turned on or off.

Unloading an Owner unloads each of its Modules, in the reverse of the order they were loaded. Modules required from the top-level code of another Module finish loading first, so they are unloaded after that Module. Then the delegate listeners, timers and routines of the Plain Scripts of the Owner are removed, and the Owner's globals are cleared.

At the end of the session the Owners of mods are unloaded first, then `Dev`, then `Game`.

`This.Unload()` and `UnloadModule()` unload a Module, never its Owner.

`GetModuleOwner()` returns the name of the Owner that a require path or the table of a Module belongs to: `"Game"`, `"Dev"` or a mod id. It works for Modules that are not loaded and for paths of mods that are not enabled. Combined with the mod functions, it answers questions about the mod behind a Module:

```lua
local Counter = require("othermod.Counter")

local OwnerName = GetModuleOwner(Counter) -- "othermod"
LogInfo("Version: " .. tostring(GetModVersion(OwnerName)))
```

`IsModEnabled()` of `"Game"` or `"Dev"` is always `false`: they are not mods.

### One Lua State for Everything

There is one Lua state for the whole game and no sandbox around an Owner. What an Owner separates is names: its globals, and the first part of a require path. Values in `_G`, every delegate and every `UObject` are shared by all Owners, and any script can call the functions of any other script once it has the table.

### Loading Mods

The entry point of every mod is its `main.lua`, at `<mod folder>/Scripts/<mod id>/main.lua` (require path `<mod id>.main`), and it must be a Module. The game loads it for each enabled mod when the game starts, and again every time the player applies the mod list. A `main.lua` that does not call `BeginModule`, fails while loading, or unloads itself while loading leaves the scripts of the mod not loaded, and `IsModEnabled()` returns `false` for it. Everything else in the mod runs because `main.lua` requires it, or through the delegate listeners and timers that `main.lua` starts.

Enabled mods load one at a time, in the order of the mod list. Your mod's dependencies do not change that order. While your mod is loading (its `main.lua` and the top-level code and `OnLoad()` of everything `main.lua` requires), only the mods above it in the list are already loaded: requiring a mod below it raises an error. Once all mods have loaded, every enabled mod that loaded can be required.

Mod functions:

| Function | Returns |
| --- | --- |
| `IsModEnabled(ModId)` | whether that mod is enabled and loaded |
| `GetModVersion(ModId)` | the version of that mod while it is loaded, or `nil` when it is not loaded or its version is not valid |

## Declaring a Module

Call `BeginModule` once, as the first statement of the top-level code of the file. `local This = BeginModule { ... }` creates the table of the Module and copies the fields given in the braces into it. The file has to return that table at its end: a file that calls `BeginModule` and returns anything else, or nothing, is not loaded.

`BeginModule` takes a table without a metatable. To give the Module a metatable, for example to inherit the functions of another Module, set it on `This` with `setmetatable()` after the call.

## Requiring

The game keeps track of loaded Modules itself. The first `require()` of a Module compiles the file, runs its top-level code, marks the Module as loaded and calls `OnLoad()`. It returns only after `OnLoad()` has finished. Every later `require()` of the same path returns the same table and runs nothing. Once the Module has been unloaded, the next `require()` loads it again into that same table.

A `require()` of a Module whose `OnUnload()` is running raises an error.

A Plain Script is never kept. Every `require()` runs the file again and returns the value the file returns, or `nil` when it returns nothing.

Two scripts that require each other while loading are refused with an error. The rule is the same inside one Owner and between Owners. Move whatever both need into a third script that neither of them requires back.

### Keeping a Module's Table

Modules may keep the table `require()` returned anywhere: in a local at the top of the file, in a field of `This`. A reload of the required Module loads the new version into that same table, so the holder runs the new code without requiring it again. A function read out of the table before the reload keeps the old code, as anywhere in Lua:

```lua
local CommonLib = require("Dev.Lib.CommonLib")

-- Runs the version that is loaded when this line runs, including after a reload of CommonLib
CommonLib.DoSomething()

-- Keeps the version that was loaded when this line ran
local DoSomething = CommonLib.DoSomething
```

While the required Module is unloaded, every use of its table raises an error (see `Unloading` below). `IsModuleLoaded(Table)` tells whether it is loaded, and `GetModulePath(Table)` returns its require path, in lower case, loaded or not.

An Owner unload is different. The Module tables of a mod belong to its Owner: once that Owner is unloaded, they are never loaded again, and the next load of the Owner creates new tables. The same goes for anything else a script got from the mod: a function returned by its Plain Script keeps running the old code of the mod with its old globals, even after the mod is disabled.

It does not matter how the reference was obtained: through `require()`, as a callback argument, through a delegate or through `_G`. After the player applies the mod list, every reference into a mod that was made before is stale:

- Mods hold no stale references to each other: applying the mod list unloads and loads all of them, so each one requires the tables of the new load.
- Dev scripts are not unloaded with the mods. After the player applies the mod list, require the mod again rather than using what you kept.
- Game scripts do not require mods.

Code run with `lua.do` runs as `Dev`, so the same holds for the console.

## Top-Level Code and OnLoad()

The top-level code of a file runs before `OnLoad()`. The Module is marked as loaded between the two. Delegate listeners, timers and routines added in either belong to the Module.

What differs is an error:

| | An error in the top-level code | An error in `OnLoad()` |
| --- | --- | --- |
| The Module | is not loaded | is unloaded |
| Delegate listeners, timers and routines added so far | are removed | are removed |
| `OnUnload()` | is not called | runs |

In both cases `require()` raises the error, and the next `require()` runs the file again.

Therefore, change the gameplay state, by creating widgets or spawning actors, from `OnLoad()`: if something fails after that, `OnUnload()` can undo it.

If `OnLoad()` unloads its own Module, `require()` returns the table in the unloaded state.

## Reloading

`This.Reload()` and `ReloadModule(RequirePath)` do the same thing to a loaded Module, and both have finished by the time they return:

1. The file is compiled. A syntax error stops the reload here: the current version keeps running, and the call returns `false`.
2. The Module is unloaded: its `OnUnload()` runs, and the table is emptied.
3. The top-level code of the file runs into the same table, then `OnLoad()` runs.

If the new top-level code or `OnLoad()` raises an error, or the file no longer calls `BeginModule`, the Module is left unloaded and the call returns `false`. Saving a file with a syntax error over a running Module leaves it running. Saving one that fails while it runs leaves the Module unloaded.

Both calls return whether the Module is loaded when the call returns.

`Basics.md` covers what a reload does to fields of `This` and to locals of the file. Ticking is also off after a reload, until the new version calls `This.SetTickEnabled(true)`, which is why `OnLoad()` is the place for that call.

A reload changes only the Module it is called for. Modules that use it are not reloaded: they keep its table and run the new version, as `Keeping a Module's Table` above describes.

### Keeping Data Across a Reload

A field of `This` does not survive a reload, but a value in the Owner's globals does. The Owner's globals are therefore the place for data that has to outlive a reload of the same script.

```lua
-- WeatherState.lua

local This = BeginModule {}

-- Created on the first load, kept on every reload
_ENV.WeatherState = _ENV.WeatherState or { Rainy = false }

function This.OnLoad()
    LogInfo("Rainy: " .. tostring(_ENV.WeatherState.Rainy))
end

return This
```

The Owner's globals are shared by every file of the Owner, so give each value a name that no other file of the same Owner uses.

The data lasts as long as the Owner. For a mod, that is until the player applies the mod list. Data that has to outlive the Owner, or the session, goes into a Dynamic State, which `DynamicState.md` covers.

## Unloading

A Module is unloaded when:

| Cause | Called by |
| --- | --- |
| `This.Unload()` | the Module itself, or any script that has its table |
| `UnloadModule(RequirePath)` | any script |
| a reload | `This.Reload()` or `ReloadModule(RequirePath)`, which loads the new version in the same call |
| its Owner is unloaded | the game, when the Owner of a mod is unloaded |
| the game session ends | the game |

Unloading takes effect at once, whichever of these requested it:

1. The Module stops being loaded, and its delegate listeners, timers, routines and `OnTick()` stop being called.
2. `OnUnload()` runs, before the call that requested the unload returns, while the table still has its contents.
3. The table is emptied, and the delegate listeners, timers and routines are removed. Nothing waits for a garbage collection.

While `OnUnload()` runs, the delegate listeners of the Module are still registered but no longer called. A `Broadcast()` from `OnUnload()` calls the delegate listeners of other Modules but not those of the unloading Module. `This.RemoveModuleListeners()` called there removes them and returns the real number, but there is no need to call it. Delegate listeners, timers and routines that `OnUnload()` creates with functions of the same file are never called.

The game does not undo what the script created in the game. `OnUnload()` is for that:

| Not undone for you | Undo it with |
| --- | --- |
| widgets added to the interface | `RemoveFromParent()` |
| actors and world objects spawned | the function that destroys that `UObject` |
| values written into `_G` | setting them to `nil` |
| values written into the Owner's globals | setting them to `nil`, unless they are meant to survive the reload |
| `UObject`s kept alive with `RefObject()` | `UnrefObject()`, or dropping the proxy |

### The Unloaded Table

After the unload, any read, write or method call on the table of the Module raises an error, until the Module is loaded again. `IsModuleLoaded(This)` keeps working and returns `false`. Operations that bypass the metatable report nothing: `==`, `type()`, `rawget()`, and `pairs()`, which yields nothing.

A function that unloads its own Module keeps running after `Unload()` returns, and its later uses of `This` raise that error. For example:

```lua
-- RunOnce.lua

local This = BeginModule {}

function This.OnLoad()
    This.SetTickEnabled(true)
end

function This.OnTick(DeltaTime)
    This.Unload()

    -- Still runs. From here on, any use of This raises an error, but IsModuleLoaded(This) does not
    LogInfo("Unloaded: " .. tostring(not IsModuleLoaded(This)))
end

return This
```

A function that reloads its own Module keeps running in the same way, and reads the contents of the new version from `This`.

Delegate listeners, timers and `OnTick()` of other Modules that use the unloaded table raise the error each time they are called, and are not removed. Once the Module is loaded again, they work again. `Errors at Run Time` below covers how these errors are reported.

## Who Owns a Delegate Listener, a Timer or a Routine

Delegate listeners, timers and routines belong to the Module where their callback function is defined. The Module that called `Add()`, `SetTimer()` or `Routine()` owns nothing by having called it.

This decides what `RemoveModuleListeners()` removes and what is removed when a Module is unloaded. Scripts that define their own callbacks are never affected by it. It matters when callbacks are passed between Modules.

For example, if Module A adds a delegate listener with a function it got from library L, that delegate listener belongs to L. `RemoveModuleListeners()` on A does not remove it, and unloading or reloading A does not remove it either. Unloading L does. The same holds between Owners: a mod that adds a delegate listener with a function from a Game library cannot remove it by unloading itself, because the delegate listener belongs to the Game library.

Callbacks defined in a Plain Script belong to the Owner of the file they were defined in. That covers code run with `lua.do` as well.

Whether the callback is a local function or a global one makes no difference. Ownership is decided by the file the function was defined in, never by its name.

### For Script Authors

Libraries that build a new function on every call give you one delegate listener per call. The same function added twice to the same delegate gives one delegate listener, so adding a named library function on every load leaves one delegate listener however many times you reload. A function the library builds on demand is new every time, so nothing merges, and reloading your Module cannot remove it, because it is not your function. That holds even when the function the library builds calls the table of your Module: it belongs to the library, it is not removed when your Module is unloaded or reloaded, and a reload leaves two delegate listeners. Keep the handle and remove it yourself:

```lua
-- Weather.lua
-- Lib.MakeHandler is an illustrative library function

local This = BeginModule {}

local Lib = require("Dev.Lib.SomeLib")

function This.OnLoad()
    This.Handle = GetGameWorld().OnGameSpeedChanged:Add(Lib.MakeHandler())
end

function This.OnUnload()
    This.Handle:Remove()
end

return This
```

### For Library Authors

If your library offers a function for others to subscribe to a delegate, offer a named function, not a factory that builds a new function per call. The same function added twice merges into one delegate listener, while a new function per call cannot merge, and the caller ends up with one delegate listener per load. Where each caller needs its own state, return the handle to the caller and say in your own documentation that the caller has to remove it.

## Errors at Run Time

An error in a call the game makes into a Module ends that call and nothing else. The Module is not unloaded, its delegate listeners keep being called, and its timers keep running.

| Where the error happens | What follows |
| --- | --- |
| a delegate listener | the next broadcast calls the delegate listener again |
| a repeating timer | the timer keeps running and calls the function again on the next interval |
| a routine | the routine ends |
| `OnTick()` | the next frame calls it again, and after three errors in a row, ticking is switched off until `This.SetTickEnabled(true)` or a reload |

An error from using the table of an unloaded Module is the exception. The log shows it once for each place in the code that makes it, however often that place runs, and it does not count toward switching `OnTick()` off.

## When Loading Fails

A Module is not loaded when:

- the file does not compile
- its top-level code raises an error
- it calls `BeginModule` and does not return that table
- it defines one of the names the game adds to every Module
- it defines `OnLoad`, `OnTick` or `OnUnload` with a colon, or with a first parameter named `self`
- its `OnLoad()` raises an error

In each case `require()` raises the original error, so the script that called `require()` stops at that line, and the log shows the line inside the required file that failed.

If `OnLoad()` raises an error, the Module is unloaded the normal way: its `OnUnload()` runs, then its delegate listeners, timers and routines are removed. `OnUnload()` can undo whatever `OnLoad()` did before the error. `Top-Level Code and OnLoad()` above compares this with an error in the top-level code.

Plain Scripts that raise an error stop at that line. What they created before the error is not removed, as after any run.

These names belong to the game. A Module that defines any of them, in the braces of `BeginModule` or anywhere else in the file, is not loaded:

| Name |
| --- |
| `Unload` |
| `Reload` |
| `SetTickEnabled` |
| `RemoveModuleListeners` |
| `RemoveModuleListenersFrom` |

`OnLoad`, `OnTick` and `OnUnload` are yours to define. The game reads them and never writes them.

## See Also

- `Basics.md`: the shape of a script, Owners, and the everyday version of all of this.
- `Delegates.md`: delegate listeners in full.
- `TimersAndRoutines.md`: timers and routines in full.
- `DynamicState.md`: data that outlives an Owner or the session.
