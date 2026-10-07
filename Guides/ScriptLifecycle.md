# Script Lifecycle

When Owners and Scripts load, what a reload does, what is removed when a Module is unloaded, and which Module owns a listener, a timer or a routine. `Basics.md` covers the everyday version; this page is for when the everyday version is not enough.

## Owners

### When an Owner Exists

| Owner | Loaded | Unloaded |
| --- | --- | --- |
| `Game` | when the game starts | when the game session ends |
| `Dev` | when the game starts | when the game session ends |
| `mod_<mod id>` | when the mod is enabled | whenever the list of enabled mods changes, and when the game session ends |

Changing the list of enabled mods unloads every mod's Owner and loads them all again, not only the one that was switched. Anything a mod keeps in its Owner's globals therefore does not survive another mod being turned on or off.

Unloading an Owner unloads each of its Modules, in the reverse of the order they were loaded. A Module required from another Module's top-level code finishes loading first, so it is unloaded after that Module. Then the listeners, timers and routines of the Owner's Plain Scripts are removed, and the Owner's globals are discarded.

At the end of the session the mods' Owners are unloaded first, then `Dev`, then `Game`.

`This:Unload()` and `UnloadScript()` unload a Module, never its Owner.

### One Lua State for Everything

There is one Lua state for the whole game and no sandbox around an Owner. What an Owner separates is names: its globals, and the first part of a require path. Values in `_G`, every delegate and every `UObject` are shared by all Owners, and any Script can call any other Script's functions once it has the table.

### Loading Mods

Mods load one at a time, in mod list order. A mod loads after the mods it depends on; a declared dependency that is not installed is reported as a problem with the mod list.

Enabling a mod runs its `main.lua`, at `mod_<mod id>.main`. That file is the mod's entry point and must be a Module: a `main.lua` that does not call `BeginModule`, fails while loading, or unloads itself while loading leaves the mod's scripts not loaded, and `IsModEnabled()` returns `false` for it. Everything else in the mod is reached from `main.lua`, by requiring it or through the listeners and timers `main.lua` starts.

## Declaring a Module

`local This = BeginModule { ... }` creates the Module's table and copies the fields given in the braces into it. The file has to return that table at its end: a file that calls `BeginModule` and returns anything else, or nothing, is not loaded.

`BeginModule` takes a table without a metatable. To give the Module a metatable, for example to inherit the functions of another Module, set it on `This` with `setmetatable()` after the call.

## Requiring

The first `require()` of a Module compiles the file, runs its top-level code, adds the Module to its Owner's list of loaded Modules and calls `OnConstruct()`. It returns only after `OnConstruct()` has finished. Every later `require()` of the same path returns the same table and runs nothing. Once the Module has been unloaded, the next `require()` loads it again into that same table.

A `require()` of a Module whose `OnDestruct()` is running raises an error.

A Plain Script is never kept. Every `require()` runs the file again in full and returns the value the file returns, or `nil` when it returns nothing.

Two Scripts that require each other while loading are refused with an error. The rule is the same inside one Owner and between Owners. Move whatever both need into a third Script that neither of them requires back.

### Keeping a Module's Table

A Module may keep the table `require()` returned anywhere: in a local at the top of the file, in a field of `This`. A reload of the required Module loads the new version into that same table, so the holder runs the new code without requiring it again. A function read out of the table before the reload keeps the old code, as anywhere in Lua:

```lua
local CommonLib = require("Dev.Lib.CommonLib")

-- Runs the version that is loaded when this line runs, including after a reload of CommonLib
CommonLib.DoSomething()

-- Keeps the version that was loaded when this line ran
local DoSomething = CommonLib.DoSomething
```

While the required Module is unloaded, every use of its table raises an error; `Unloading` below covers this.

A mod may keep another mod's table the same way. A change to the list of enabled mods unloads and loads every mod again, and each mod loads after the mods it depends on, so it requires the table of the new load.

Game and Dev Scripts are different. Their Owners are not unloaded when the list of enabled mods changes. A mod's Module tables belong to its Owner: once the Owner is unloaded, they remain unloaded, and the mod's next load creates new ones. A Game or Dev Script that kept a mod's table therefore keeps a table on which every use raises an error. That is why Game and Dev Scripts do not require a mod's Scripts.

## Top-Level Code and OnConstruct()

A file's top-level code, the code outside any function, runs before `OnConstruct()`. The Module is added to the list of loaded Modules between the two. Listeners, timers and routines added in either belong to the Module.

What differs is an error:

| | An error in the top-level code | An error in `OnConstruct()` |
| --- | --- | --- |
| The Module | is not loaded | is unloaded |
| Listeners, timers and routines added so far | are removed | are removed |
| `OnDestruct()` | is not called | runs |

In both cases `require()` raises the error, and the next `require()` runs the file again.

Therefore, change the game, by creating widgets or spawning actors, from `OnConstruct()`: if something fails after that, `OnDestruct()` can undo it. `OnConstruct()` also runs after the whole file has been declared, so it can call any function of the file.

If `OnConstruct()` unloads its own Module, `require()` returns the table in the unloaded state.

## Reloading

`This:Reload()` and `ReloadScript(RequirePath)` do the same thing to a loaded Module, and both have finished by the time they return:

1. The file is compiled. A syntax error stops the reload here: the current version keeps running, and the call returns `false`.
2. The Module is unloaded: its `OnDestruct()` runs, and the table is emptied.
3. The file's top-level code runs into the same table, then `OnConstruct()` runs.

If the new top-level code or `OnConstruct()` raises an error, or the file no longer calls `BeginModule`, the Module is left unloaded and the call returns `false`. Saving a file with a syntax error over a running Module leaves it running; saving one that fails while it runs leaves the Module unloaded.

Both calls return whether the Module is loaded when the call returns.

A reload empties the table, so nothing stored in a field of `This` survives, and the file runs again from its first line, so no local of the file survives either.

A reload changes only the Module it is called for. Modules that use it are not reloaded: they keep its table and run the new version, as `Keeping a Module's Table` above describes.

### Keeping Data Across a Reload

A field of `This` does not survive a reload; a value in the Owner's globals does. The Owner's globals are therefore the supported place for data that has to outlive a reload of the same Script.

```lua
-- WeatherState.lua, a complete Module, in Content/Lua/Dev/

local This = BeginModule {}

-- Created on the first load, kept on every reload
_ENV.WeatherState = _ENV.WeatherState or { Rainy = false }

function This:OnConstruct()
    LogInfo("Rainy: " .. tostring(_ENV.WeatherState.Rainy))
end

return This
```

In a mod, keep this to one table under one name, written from one file: two files of the same mod using the same global name overwrite each other.

The data lasts as long as the Owner. For a mod, that is until the list of enabled mods changes. Data that has to outlive the Owner, or the session, goes into a Dynamic State, which `DynamicState.md` covers.

## Unloading

A Module is unloaded when:

| Cause | Called by |
| --- | --- |
| `This:Unload()` | the Module itself, or any Script that has its table |
| `UnloadScript(RequirePath)` | any Script |
| a reload | `This:Reload()` or `ReloadScript(RequirePath)`, which loads the new version in the same call |
| its Owner is unloaded | the game, when a mod's Owner is unloaded |
| the game session ends | the game |

Unloading takes effect at once, whichever of these requested it:

1. The Module is removed from the list of loaded Modules, and its listeners, timers, routines and `OnTick()` stop being called.
2. `OnDestruct()` runs, before the call that requested the unload returns, while the table still has its contents.
3. The table is emptied, and the listeners, timers and routines are removed. Nothing waits for a garbage collection.

While `OnDestruct()` runs, the Module's listeners are still registered but no longer called. A `Broadcast()` from `OnDestruct()` reaches other Modules' listeners and not the Module's own. `This:RemoveModuleListeners()` called there removes them and returns the real number, but there is no need to call it. Listeners, timers and routines that `OnDestruct()` creates with functions of the same file are never called.

The game does not undo what the Script created in the game. `OnDestruct()` is for that:

| Not undone for you | Undo it with |
| --- | --- |
| widgets added to the interface | `RemoveFromParent()` |
| actors and objects spawned | the destroy call of that object |
| values written into `_G` | setting them to `nil` |
| values written into the Owner's globals | setting them to `nil`, unless they are meant to survive the reload |
| pins taken with `RefObject()` | `UnrefObject()`, or dropping the proxy |

### The Unloaded Table

After the unload, any read, write or method call on the Module's table raises an error, until the Module is loaded again. `This:IsLoaded()` keeps working and returns `false`. Operations that bypass the table's metatable report nothing: `==`, `type()`, `rawget()`, and `pairs()`, which yields nothing.

A function that unloads its own Module keeps running after `Unload()` returns, and its later uses of `This` raise that error. For example:

```lua
-- RunOnce.lua, a complete Module, in Content/Lua/Dev/

local This = BeginModule {
    StartWithTickEnabled = true,
}

function This:OnTick(DeltaTime)
    This:Unload()

    -- Still runs. Any use of This other than IsLoaded() would raise an error from here on
    LogInfo("Unloaded: " .. tostring(not This:IsLoaded()))
end

return This
```

A function that reloads its own Module keeps running in the same way, and reads the new version's contents from `This`.

A listener, a timer or an `OnTick()` of another Module that uses the unloaded table raises the error each time it is called, and is not removed. Once the Module is loaded again, it works again. `Errors at Run Time` below covers how such errors are reported.

## Who Owns a Listener, a Timer or a Routine

A listener, a timer or a routine belongs to the Module where its callback function is written. The Module that called `Add()`, `SetTimer()` or `Routine()` owns nothing by having called it.

This decides what `RemoveModuleListeners()` removes and what is removed when a Module is unloaded. A Script that writes its own callbacks never meets it; it matters when callbacks are passed between Modules.

For example, if Module A adds a listener with a function it got from library L, that listener is L's. `RemoveModuleListeners()` on A does not remove it, and unloading or reloading A does not remove it either. Unloading L does. The same holds between Owners: a mod that adds a listener with a function from a Game library cannot remove it by unloading itself, because the listener belongs to the Game library.

A callback written in a Plain Script belongs to the Owner of the file it was written in. That covers code run with `lua.do` as well.

Whether the callback is a local function or a global one makes no difference. Ownership is decided by the file the function was written in, never by its name.

### For Script Authors

A library that builds a new function on every call gives you one listener per call. The same function added twice to the same delegate gives one listener, so adding a named library function on every load leaves one listener however many times you reload. A function the library builds on demand is new every time, so nothing merges, and reloading your Module cannot remove it, because it is not your function. That holds even when the function the library builds calls your Module's table: it belongs to the library, it remains after your Module is unloaded or reloaded, and a reload leaves two listeners. Keep the handle and remove it yourself:

```lua
-- Weather.lua, a complete Module; Lib.MakeHandler is an illustrative library function

local This = BeginModule {}

local Lib = require("Dev.Lib.SomeLib")

function This:OnConstruct()
    This.Handle = GetGameWorld().OnGameSpeedChanged:Add(Lib.MakeHandler())
end

function This:OnDestruct()
    This.Handle:Remove()
end

return This
```

### For Library Authors

If your library offers a function for others to subscribe to a delegate, offer a named function, not a factory that builds a new function per call. The same function added twice merges into one listener; a new function per call cannot merge, and the caller ends up with one listener per load. Where each caller genuinely needs its own state, return the handle to the caller and say in your own documentation that removing it is the caller's job.

## Errors at Run Time

An error in a call the game makes into a Module ends that call and nothing else. The Module remains loaded, its listeners keep being called, and its timers keep running.

| Where the error happens | What follows |
| --- | --- |
| a listener | the next broadcast calls the listener again |
| a repeating timer | the timer keeps running and calls the function again on the next interval |
| a routine | the routine ends |
| `OnTick()` | the next frame calls it again; after three errors in a row, ticking is switched off until `This:SetTickEnabled(true)` or a reload |

An error from using the table of an unloaded Module is the exception. The log shows it once for each place in the code that makes it, however often that place runs, and it does not count toward switching `OnTick()` off.

## When Loading Fails

A Module is not loaded when:

- the file does not compile
- its top-level code raises an error
- it calls `BeginModule` and does not return that table
- it defines one of the names the game adds to every Module
- its `OnConstruct()` raises an error

In each case `require()` raises the original error, so the Script that called `require()` stops at that line, and the log shows the line inside the required file that failed.

If `OnConstruct()` raises an error, the Module is unloaded the normal way: its `OnDestruct()` runs, then its listeners, timers and routines are removed. `OnDestruct()` is the Module's chance to undo whatever `OnConstruct()` did before the error. `Top-Level Code and OnConstruct()` above compares this with an error in the top-level code.

A Plain Script that raises an error stops at that line. What it created before the error remains, as after any run of it.

These names belong to the game. A Module that defines any of them, in the braces of `BeginModule` or anywhere else in the file, is not loaded:

| Name |
| --- |
| `Unload` |
| `Reload` |
| `IsLoaded` |
| `SetTickEnabled` |
| `RemoveModuleListeners` |
| `RemoveModuleListenersFrom` |

`StartWithTickEnabled`, `OnConstruct`, `OnTick` and `OnDestruct` are yours to define. The game reads them and never writes them.

## See Also

- `Basics.md`: the shape of a Script, Owners, and the everyday version of all of this.
- `Delegates.md`: listeners in full.
- `TimersAndRoutines.md`: timers and routines in full.
- `DynamicState.md`: data that outlives an Owner or the session.
