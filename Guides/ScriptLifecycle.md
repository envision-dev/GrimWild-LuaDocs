# Script Lifecycle

Envs, Modules and Plain Scripts load and unload at defined moments, and what a script added is removed with its Module or its Env. `Basics.md` covers the everyday cases, and this guide covers the details. `ModLifecycle.md` covers the Main Module of a mod and the order in which the enabled mods load.

## Envs

### When an Env Exists

| Env | Loaded | Unloaded |
| --- | --- | --- |
| `Game` | when the game starts | when the game quits |
| `<mod id>` | when the enabled mods load with the mod among them | when the enabled mods unload, and when the game quits |

The enabled mods load and unload all together: when they change, the Envs of all enabled mods are unloaded and loaded again, not only those of the mods that were switched. Anything a mod keeps in the fields of its `_ENV` therefore does not survive another mod being turned on or off.

Unloading an Env unloads each of its Modules, in the reverse of the order they were loaded. Modules required from the top-level code of another Module finish loading first, so they are unloaded after that Module. Then the delegate listeners, timers and routines of the Plain Scripts of the Env are removed, and the fields of its `_ENV` are cleared.

When the game quits, the Envs of the mods are unloaded first, then `Game`.

`This.Unload()` and `UnloadModule()` unload a Module, never its Env.

### One Lua State for Everything

There is one Lua state for the whole game and no sandbox around an Env. What an Env separates is names: the fields of its `_ENV`, and the first part of a require path. Values in `_G`, every delegate and every `UObject` are shared by all Envs, and any script can call the functions of any other script once it has the table.

## Declaring a Module

Call `Module` once, as the first statement of the top-level code of the file. `local This = Module { ... }` creates the table of the Module and copies the fields given in the braces into it. The file has to return that table at its end: a file that calls `Module` and returns anything else, or nothing, is not loaded.

`Module` takes a table without a metatable. To give the Module a metatable, for example to inherit the functions of another Module, set it on `This` with `setmetatable()` after the call.

The `main.lua` of a mod is declared with `MainModule` instead, which `ModLifecycle.md` covers. Everything in this guide about Modules holds for a Main Module too, except that it cannot be unloaded or reloaded on its own.

## Requiring

The game keeps track of loaded Modules itself. The first `require()` of a Module compiles the file, runs its top-level code, marks the Module as loaded and calls `OnLoad()`. If the player is in a world at that moment, it then calls `OnEnterWorld()`. `require()` returns only after both have finished. Every `require()` of the same path after that returns the same table and runs nothing. Once the Module has been unloaded, the next `require()` loads it again into that same table.

A `require()` of a Module whose `OnUnload()` is running raises an error.

A Plain Script is never kept. Every `require()` runs the file again and returns the value the file returns, or `nil` when it returns nothing.

Two scripts that require each other while loading are refused with an error. The rule is the same inside one Env and between Envs. Move whatever both need into a third script that neither of them requires back.

### Keeping a Module's Table

Modules may keep the table `require()` returned anywhere: in a local at the top of the file, in a field of `This`. A reload of the required Module loads the new version into that same table, so the holder runs the new code without requiring it again. A function read out of the table before the reload keeps the old code, as anywhere in Lua:

```lua
local CommonLib = require("Game.Examples.Lib.CommonLib")

-- Runs the version that is loaded when this line runs, including after a reload of CommonLib
CommonLib.DoSomething()

-- Keeps the version that was loaded when this line ran
local DoSomething = CommonLib.DoSomething
```

While the required Module is unloaded, every use of its table raises an error (see `Unloading` below). `IsModuleLoaded(Table)` tells whether it is loaded, and `GetModulePath(Table)` returns its require path, in lower case, loaded or not.

An Env unload is different. The Module tables of a mod belong to its Env: once that Env is unloaded, they are never loaded again, and the next load of the Env creates new tables. The same goes for anything else a script got from the mod: a function returned by its Plain Script keeps running the old code of the mod with the old fields of its `_ENV`, even after the mod is disabled.

It does not matter how the reference was obtained: through `require()`, as a callback argument, through a delegate or through `_G`. After the enabled mods change, every reference into a mod that was made before is stale:

- Mods hold no stale references to each other: the enabled mods unload and load all together, so each one requires the tables of the new load.
- Game scripts are not unloaded with the mods. After the enabled mods change, require the mod again rather than using what you kept.

Code run with `lua.do` runs in the `Game` Env, so the same holds for the console.

## Top-Level Code and OnLoad()

The top-level code of a file runs before `OnLoad()`. The Module is marked as loaded between the two. Delegate listeners, timers and routines added in either belong to the Module.

What differs is an error:

| | An error in the top-level code | An error in `OnLoad()` |
| --- | --- | --- |
| The Module | is not loaded | is unloaded |
| Delegate listeners, timers and routines added so far | are removed | are removed |
| `OnUnload()` | is not called | runs |

In both cases `require()` raises the error, and the next `require()` runs the file again.

Therefore, do the setup of a Module in `OnLoad()`: if something fails after that, `OnUnload()` can undo it.

If `OnLoad()` unloads its own Module, `require()` returns the table in the unloaded state.

## Entering and Leaving the World

`OnEnterWorld(WorldType)` and `OnPreLeaveWorld(WorldType)` frame the time the player spends in one world, the Gameplay map or the Main Menu. Use the HUD, the player controller and the objects of the world only between the two.

| Function | The game calls it |
| --- | --- |
| `OnEnterWorld(WorldType)` | when the player enters a world, once its HUD exists, for every loaded Module in the order the Modules loaded; for a Module that loads while the player is in a world, right after its `OnLoad()` |
| `OnPreLeaveWorld(WorldType)` | when the player is about to leave the world, while its objects and its HUD still exist, in the reverse order; for a Module that unloads while the player is in a world, right before its `OnUnload()` |

`WorldType` is an `EGameWorldType`: `Gameplay` for the Gameplay map, `MainMenu` for the Main Menu.

A reload while the player is in a world therefore calls `OnPreLeaveWorld()`, `OnUnload()`, `OnLoad()` and `OnEnterWorld()`, in this order.

An error in `OnEnterWorld()` ends that call only. The Module remains loaded, and it still gets `OnPreLeaveWorld()` when the player leaves.

## Reloading

`This.Reload()` and `ReloadModule(RequirePath)` do the same thing to a loaded Module, and both have finished by the time they return:

1. The file is compiled. A syntax error stops the reload here: the current version keeps running, and the call returns `false`.
2. The Module is unloaded: its `OnUnload()` runs, and the table is emptied.
3. The top-level code of the file runs into the same table, then `OnLoad()` runs.

If the new top-level code or `OnLoad()` raises an error, or the file no longer calls `Module`, the Module is left unloaded and the call returns `false`. Saving a file with a syntax error over a running Module leaves it running. Saving one that fails while it runs leaves the Module unloaded.

Both calls return whether the Module is loaded when the call returns.

`Basics.md` covers what a reload does to fields of `This` and to locals of the file. Ticking is also off after a reload, until the new version calls `This.SetTickEnabled(true)`, which is why `OnLoad()` is the place for that call.

A reload changes only the Module it is called for. Modules that use it are not reloaded: they keep its table and run the new version, as `Keeping a Module's Table` above describes.

### Keeping Data Across a Reload

A field of `This` does not survive a reload, but a field of `_ENV` does. Fields of `_ENV` are therefore the place for data that has to outlive a reload of the same script.

```lua
-- Content/Lua/Game/Examples/WeatherState.lua (example)

local This = Module {}

-- Created on the first load, kept on every reload
_ENV.WeatherState = _ENV.WeatherState or { Rainy = false }

function This.OnLoad()
    LogInfo("Rainy: " .. tostring(_ENV.WeatherState.Rainy))
end

return This
```

Fields of `_ENV` are shared by every file of the Env, so give each value a name that no other file of the same Env uses.

The data lasts as long as the Env. For a mod, that is until the enabled mods change. Data that has to outlive the Env, or has to be saved, goes into a Dynamic State, which `DynamicState.md` covers.

## Unloading

A Module is unloaded when:

| Cause | Called by |
| --- | --- |
| `This.Unload()` | the Module itself, or any script that has its table |
| `UnloadModule(RequirePath)` | any script |
| a reload | `This.Reload()` or `ReloadModule(RequirePath)`, which loads the new version in the same call |
| its Env is unloaded | the game, when the enabled mods unload |
| the game quits | the game |

Unloading takes effect at once, whichever of these requested it:

1. If the player is in a world, `OnPreLeaveWorld()` runs.
2. The Module stops being loaded, and its delegate listeners, timers, routines and `OnTick()` stop being called.
3. `OnUnload()` runs, before the call that requested the unload returns, while the table still has its contents.
4. The table is emptied, and the delegate listeners, timers and routines are removed. Nothing waits for a garbage collection.

While `OnUnload()` runs, the delegate listeners of the Module are still registered but no longer called. A `Broadcast()` from `OnUnload()` calls the delegate listeners of other Modules but not those of the unloading Module. `This.RemoveModuleListeners()` called there removes them and returns the real number, but there is no need to call it. Delegate listeners, timers and routines that `OnUnload()` creates with functions of the same file are never called.

The game does not undo what the script created in the game. `OnUnload()` and `OnPreLeaveWorld()` are for that:

| Not undone for you | Undo it with |
| --- | --- |
| widgets added to the interface | `RemoveFromParent()` |
| actors and world objects spawned | the function that destroys that `UObject` |
| values written into `_G` | setting them to `nil` |
| values written into fields of `_ENV` | setting them to `nil`, unless they are meant to survive the reload |
| `UObject`s kept alive with `RefObject()` | `UnrefObject()`, or dropping the proxy |

Leaving the world destroys its HUD and its world objects, but a Module can unload while the player stays in the world. So a Module that creates widgets or world objects in `OnEnterWorld()` removes them in `OnPreLeaveWorld()`, which runs in both cases.

### The Unloaded Table

After the unload, any read, write or method call on the table of the Module raises an error, until the Module is loaded again. `IsModuleLoaded(This)` keeps working and returns `false`. Operations that bypass the metatable report nothing: `==`, `type()`, `rawget()`, and `pairs()`, which yields nothing.

A function that unloads its own Module keeps running after `Unload()` returns, and its later uses of `This` raise that error. For example:

```lua
-- Content/Lua/Game/Examples/RunOnce.lua (example)

local This = Module {}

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

Delegate listeners, timers and `OnTick()` of other Modules that use the unloaded table raise the error each time they are called, and are not removed. Once the Module is loaded again, they work again.

## Who Owns a Delegate Listener, a Timer or a Routine

Delegate listeners, timers and routines belong to the script where their callback function is defined:

| The callback is defined in | It belongs to |
| --- | --- |
| a Module or a Main Module | that Module |
| an Object Script | the script instance that defined it, on its object |
| a Plain Script, or code run with `lua.do` | the Env of the file |

The script that called `Add()`, `SetTimer()` or `Routine()` owns nothing by having called it. A function read through `GetScript()` belongs to the script instance it was read from (see `Reaching Another Script` in `ObjectScripts.md`).

The owner decides what `RemoveModuleListeners()` removes and what is removed when a Module is unloaded or a script instance ends. Scripts that define their own callbacks are never affected by it. It matters when callbacks are passed between scripts.

For example, if Module A adds a delegate listener with a function it got from library L, that delegate listener belongs to L. `RemoveModuleListeners()` on A does not remove it, and unloading or reloading A does not remove it either. Unloading L does. The same holds between Envs: a mod that adds a delegate listener with a function from a Game library cannot remove it by unloading itself, because the delegate listener belongs to the Game library.

Whether the callback is a local function or a global one makes no difference. Ownership is decided by the file the function was defined in, never by its name.

### For Script Authors

Libraries that build a new function on every call give you one delegate listener per call. The same function added twice to the same delegate gives one delegate listener, so adding a named library function on every load leaves one delegate listener however many times you reload. A function the library builds on demand is new every time, so nothing merges, and reloading your Module cannot remove it, because it is not your function. That holds even when the function the library builds calls the table of your Module: it belongs to the library, it is not removed when your Module is unloaded or reloaded, and a reload leaves two delegate listeners. Keep the handle and remove it yourself:

```lua
-- Content/Lua/Game/Examples/Weather.lua (example)
-- Lib.MakeHandler is an illustrative library function

local This = Module {}

local Lib = require("Game.Examples.Lib.SomeLib")

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    This.Handle = GetGameWorld().OnGameSpeedChanged:Add(Lib.MakeHandler())
end

function This.OnUnload()
    if This.Handle then
        This.Handle:Remove()
    end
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

An error from using the table of an unloaded Module does not count toward switching `OnTick()` off.

Errors in Object Scripts are covered in `ObjectScripts.md`, under `When an Object Script Does Not Run`.

## When Loading Fails

A Module is not loaded when:

- the file does not compile
- its top-level code raises an error
- it calls `Module` and does not return that table
- it defines one of the names the game adds to every Module
- it defines a function the game calls with a colon, or with a first parameter named `self`
- its `OnLoad()` raises an error

In each case `require()` raises the original error, so the script that called `require()` stops at that line.

If `OnLoad()` raises an error, the Module is unloaded the normal way: its `OnUnload()` runs, then its delegate listeners, timers and routines are removed. `OnUnload()` can undo whatever `OnLoad()` did before the error. `Top-Level Code and OnLoad()` above compares this with an error in the top-level code.

Plain Scripts that raise an error stop at that line. What they created before the error is not removed, as after any run.

These names belong to the game. A Module that defines any of them, in the braces of `Module` or anywhere else in the file, is not loaded:

| Name |
| --- |
| `Unload` |
| `Reload` |
| `SetTickEnabled` |
| `GetEnv` |
| `RemoveModuleListeners` |
| `RemoveModuleListenersFrom` |

A Main Module has no `Unload()` or `Reload()`, but both names are reserved there too.

The functions the game calls, such as `OnLoad` and `OnUnload`, are yours to define. The game reads them from the table each time it calls them, so any script that has the table could replace them. Never replace the functions of another script: its author relies on them to set up and undo its work.

## See Also

- `Basics.md`: Script Kinds, Envs, and the everyday version of all of this.
- `ModLifecycle.md`: the Main Module, and the order in which the enabled mods load.
- `ObjectScripts.md`: script instances and how long they live.
- `Delegates.md`: delegate listeners in full.
- `TimersAndRoutines.md`: timers and routines in full.
- `DynamicState.md`: data that outlives an Env or has to be saved.
