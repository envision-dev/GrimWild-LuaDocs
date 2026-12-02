# Mod Lifecycle

The enabled mods load and unload only all together. The enabled mods are the mods in the list the player applied in the mods window. This guide covers the Main Module of a mod, the order in which the enabled mods load and unload, and what happens when the player changes them.

## The Main Module

The Main Module is the entry point of a mod: the file `<mod folder>/Scripts/<mod id>/main.lua`, with the require path `<mod id>.main`. The game loads it for every enabled mod. Everything else in the mod runs because the Main Module requires it, or through the delegate listeners, timers and functions the Main Module gives to the game.

A Main Module is declared with `MainModule {}` and returns its table, like a Module:

```lua
-- <mod folder>/Scripts/mymod/main.lua (example)

local This = MainModule {}

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    LogInfo("mymod entered the world")
end

return This
```

`Module {}` in a `main.lua` raises an error, and so does `MainModule {}` in any other file. A new mod project starts with a `main.lua` made from a template that lists every function the game calls.

A Main Module works like a Module: it has `OnTick()`, `This.SetTickEnabled()`, `This.GetEnv()` and the methods that remove its delegate listeners. It cannot be unloaded or reloaded on its own: it has no `Unload()` or `Reload()`, and `UnloadModule()` and `ReloadModule()` leave it loaded and return `false`. A Main Module still must not define fields named `Unload` or `Reload`, or the file does not load. It unloads only when the enabled mods unload.

## Functions the Game Calls

A Main Module has the functions of a Module (see `Functions the Game Calls` in `Basics.md`) and three of its own. All are optional.

| Function | When the game calls it | Purpose |
| --- | --- | --- |
| `This.SetupContent()` | Once while the mod loads, right before `OnLoad()`. No content exists yet. | adding scripts to the content of the game and of other mods (see `Added Scripts` in `ObjectScripts.md`) |
| `This.OnLoad()` | Once while the mod loads. No content exists yet. | technical setup, such as adding delegate listeners |
| `This.OnEnabledModsLoaded()` | Once every enabled mod and all content have loaded, before the player enters a world. | work that needs the content of all enabled mods but not the world |
| `This.OnEnterWorld(WorldType)` | Each time the player enters the Gameplay map or the Main Menu, once the HUD exists. | world setup, such as creating widgets |
| `This.OnPreLeaveWorld(WorldType)` | Each time the player is about to leave the world, while its objects and HUD still exist. | undo what `OnEnterWorld()` set up |
| `This.OnPreEnabledModsUnload()` | Once before the enabled mods unload, while all content still exists. | undo what `OnEnabledModsLoaded()` set up |
| `This.OnUnload()` | When the mod unloads with the enabled mods, and when the game quits. | undo what `OnLoad()` set up |
| `This.OnTick(DeltaTime)` | Every frame while ticking is enabled. | work that has to happen every frame |

An error in `SetupContent()` fails the load of the Main Module, the same way an error in `OnLoad()` does (see `Top-Level Code and OnLoad()` in `ScriptLifecycle.md`).

`OnEnabledModsLoaded()` runs once for each set of enabled mods. For example, a mod that builds one registry from the assets of all enabled mods builds it there. Create widgets in `OnEnterWorld()`, not in `OnEnabledModsLoaded()`: when the enabled mods change, `OnEnabledModsLoaded()` runs before the new world and its HUD exist, and leaving the world destroys the HUD with every widget in it.

## Enabled Mods Phases

The enabled mods phase tells what the game is doing with the enabled mods. `GetEnabledModsPhase()` returns it as an `EEnabledModsPhase`:

| Phase | What happens |
| --- | --- |
| `Startup` | The game has started, and the enabled mods have not loaded yet. |
| `LoadingMods` | The enabled mods load: each Main Module runs its top-level code, `SetupContent()` and `OnLoad()`. No content exists. |
| `LoadingContent` | Assets load, and their asset scripts run. |
| `Running` | From `OnEnabledModsLoaded()` until `OnPreEnabledModsUnload()`. |
| `UnloadingContent` | Assets unload. |
| `UnloadingMods` | The Envs of the mods unload, with every Module in them. |
| `ShuttingDown` | The game quits. |

Scripts may create content only in `Running`: widgets, world objects and assets they load. Scripts may also load assets in `LoadingContent`. Outside these phases:

- a widget a script creates gets no Widget Scripts;
- an asset a script loads is not loaded.

To know why `OnUnload()` of a Main Module runs, read the phase there: `UnloadingMods` when the enabled mods change, `ShuttingDown` when the game quits.

## Loading Order

The enabled mods load in the order of the list, one at a time:

1. For each mod in the list: the top-level code of its Main Module, then `SetupContent()`, then `OnLoad()`. The Modules that the Main Module requires load as part of it.
2. The scripts that the mods added in `SetupContent()` are applied (see `Added Scripts` in `ObjectScripts.md`).
3. All content loads.
4. `OnEnabledModsLoaded()` of every mod, in the order of the list.
5. The player enters a world: the HUD is created, then `OnEnterWorld()` runs for the Modules of the base game and the mods, in the order they loaded.

The dependencies of a mod do not change the order of the list. While a mod loads (step 1), only the mods above it in the list have loaded, so requiring a mod below it raises an error. In `OnEnabledModsLoaded()` and later, every enabled mod that loaded can be required.

The enabled mods unload in the reverse order:

1. The player leaves the world: `OnPreLeaveWorld()` of every Module in the reverse order, then the HUD is destroyed, and then the objects of the world are destroyed.
2. `OnPreEnabledModsUnload()` of every mod, from the bottom of the list to the top.
3. All content unloads.
4. The Env of each mod unloads, from the bottom of the list to the top. Its Modules unload in the reverse of the order they loaded, so the Main Module unloads last, with its `OnUnload()`.

## Other Mods in the List

| Function | Returns |
| --- | --- |
| `IsModEnabled(ModId)` | whether the mod is installed and in the list of enabled mods, whether or not it has loaded |
| `IsModLoaded(ModId)` | whether the Main Module of the mod has run in full: its top-level code, `SetupContent()` and `OnLoad()` |

While the enabled mods load, `IsModLoaded()` is `true` only for the mods above the one that asks, and never for the mod that asks. It is `false` for a mod whose Main Module failed to load. `IsModEnabled()` gives the same answer from the first mod to the last.

To work with a mod above yours in the list, check `IsModLoaded()` and require it (see `Requiring Scripts of Another Env` in `Basics.md`). For a mod that may be below yours, wait for `OnEnabledModsLoaded()`, when every mod has loaded, and check `IsModLoaded()` there:

```lua
-- <mod folder>/Scripts/mymod/main.lua (example)

local This = MainModule {}

function This.OnEnabledModsLoaded()
    if IsModLoaded("othermod") then
        local OtherLib = require("othermod.Lib")
        OtherLib.RegisterIntegration("mymod")
    end
end

return This
```

## Changing the Enabled Mods

The player changes the enabled mods in the mods window of the Main Menu. When the player applies a new list:

1. The game opens the Main Menu again, so the player leaves the world (see `Loading Order` above).
2. The enabled mods unload in full, as above.
3. The new list loads in full, as above, every mod again, not only those that were switched.
4. The player enters the new Main Menu.

The result depends only on the new list: nothing created by the previous mods survives, including their windows, their world objects and the fields of their `_ENV`. Globals are the exception: the game never clears `_G` (see `Globals` in `Basics.md`).

While the previous mods unload, `IsModEnabled()` still answers for the previous list. The new list takes effect after they have unloaded, before the first new mod loads.

## When the Game Quits

When the game quits:

1. The player leaves the world, and the Modules get `OnPreLeaveWorld()`. The objects of the world are not destroyed, and Object Scripts do not get `PreDestroy()`.
2. The phase becomes `ShuttingDown`. The script instances of Object Scripts end without any function of theirs being called. `OnPreEnabledModsUnload()` is not called.
3. The Envs unload: the mods first, from the bottom of the list to the top, then the base game. Every Module gets `OnUnload()`.

In `ShuttingDown`, `OnUnload()` may skip its cleanup, because the game is quitting.

## See Also

- `Basics.md`: Modules and their functions, Envs, and requiring other mods.
- `ScriptLifecycle.md`: loading, reloading and unloading Modules in detail.
- `ObjectScripts.md`: adding scripts to the content of the game in `SetupContent()`.
- `UserInterface.md`: creating windows in `OnEnterWorld()`.
