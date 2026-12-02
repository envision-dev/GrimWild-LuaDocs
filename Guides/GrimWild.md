# Grim Wild

Grim Wild uses Unreal Engine in its own way in several places. This guide covers what scripts meet there: the two maps, world objects, assets, game time and the framework the game is built on. `UnrealConcepts.md` covers the engine itself.

## The Gameplay Map and the Main Menu

The game has two maps: the Main Menu and the Gameplay map, where the game is played. Each map has its own player controller, player pawn and game mode, so the global getters for them come in pairs:

| On the Gameplay map | In the Main Menu |
| --- | --- |
| `GetPlayerController()` | `GetMenuPlayerController()` |
| `GetPlayerPawn()` | `GetMenuPlayerPawn()` |
| `GetGameMode()` | `GetMenuGameMode()` |

Called on the other map, these getters return `nil`. `GetWorld()` and `GetGameWorld()` work on both maps.

Every move between the maps destroys the world of one map and creates the world of the other. Modules get `OnPreLeaveWorld()` before the move and `OnEnterWorld()` after it, with the `EGameWorldType` of the map (see `Entering and Leaving the World` in `ScriptLifecycle.md`). During the time between the two calls, `GetGameWorld():GetGameWorldType()` returns the same value.

## World Objects Instead of Actors

Most game entities, such as colonists, trees, items and buildings, are world objects: `UWorldObject`s. A world object is a `UObject`, not an actor, and the game draws world objects itself, without the engine's actors and components.

World objects belong to `UGameWorld`, which `GetGameWorld()` returns. Despite the name, it is not a `UWorld`, and it exists in the Main Menu too.

A world object is built from parts rather than from a deep class hierarchy: its components are world objects too, derived from `UObjectComponent`, and attached to it. Behavior a world object shares with others usually lives in a component.

Every world object is created from an asset. The asset holds a template, a world object that is not in the world, and the world objects of that asset are created as copies of it. `IsTemplate()` and `IsWorldInstance()` tell the two apart. `ObjectScripts.md` covers what that means for Object Scripts.

## Data-Driven Content

The game describes its content with assets rather than with code: the kinds of world objects, the options the player sets, and much more. For example, the options in the settings of the game are assembled from option assets, `UOptionData`. A mod changes such content through the assets, and through Object Scripts on them.

An asset is named by an `FPrimaryAssetId`: its type and its name. `GetAssetManager()` returns the asset manager, which finds, loads and unloads assets.

Some assets are VAssets: assets the game builds from its own data files rather than from the packages of the engine. Scripts work with VAssets exactly as with any other asset.

## Game Time and Real Time

The game counts two kinds of time:

| Time | Counted | Pausing and the game speed |
| --- | --- | --- |
| real time | by the system clock | do not affect it |
| game time | in SyncTicks, the steps of the simulation | pausing stops it, and the game speed scales it |

Timers and routines count real time (see `TimersAndRoutines.md`). Gameplay counts game time:

| Name | What it is |
| --- | --- |
| `GetGameWorld():GetCurrentSyncTick()` | the current game time, in SyncTicks |
| `GetGameWorld().OnSyncTick` | a delegate broadcast on every SyncTick |
| `GetGameWorld():SetGameSpeed(Speed)` | the call that changes the game speed |
| `GameTick()` of `UWorldObject` | an overridable function of world objects, called on every SyncTick while it is enabled (see `Lifecycle Functions` in `ObjectScripts.md`) |

Gameplay logic that has to stop while the game is paused runs on game time.

## Envision Framework

Envision Framework is the framework of basic features that the game is built on: translation of text, system messages, debugging tools and more. It is part of the game. Its classes look in the API Reference like any other classes of the game, and they are in their own folders under `Reference/Script/`, such as `Reference/Script/EnvisionFramework/`.

## The Released Game

The console and `lua.do` work in the released game, the same as during development. The debugging functions of the engine, such as drawing debug lines or `UKismetSystemLibrary.PrintString()` on the screen, do nothing in the released game. Use `LogInfo()` and the other functions of `Writing to the Log` in `Basics.md` instead.

## See Also

- `UnrealConcepts.md`: `UObject`s, classes, worlds and assets in Unreal.
- `ObjectScripts.md`: scripts for world objects, assets and widgets.
- `TimersAndRoutines.md`: timers and routines, which count real time.
