# Grim Wild Lua Scripting

Grim Wild has a built-in Lua scripting framework. The game itself runs some of its logic and debugging tools in Lua, and players use Lua to make mods. Scripts can call a large part of the C++ code of both the game and the engine.

This repository mirrors the `Content/Lua` folder shipped with the game. You do not need to download this repository to start writing scripts: in a code editor, work with local files. They always match the version you have installed.

## Guides

The documents in `Guides/` explain how scripting works.

| File | Read it to |
| --- | --- |
| `GettingStarted.md` | set up a code editor and run your first script |
| `Basics.md` | learn the scripting foundation every other guide builds on |
| `UnrealConcepts.md` | understand the engine that the game is built on, if you have not worked with Unreal |
| `GrimWild.md` | learn how the game itself uses Unreal |
| `ObjectsAndValues.md` | understand how values behave when they pass between Lua and C++ |
| `Containers.md` | work with arrays, maps and sets that come from C++ |
| `ScriptLifecycle.md` | control when your scripts load, reload and unload, and what remains after |
| `ModLifecycle.md` | write the `main.lua` of a mod and know when the enabled mods load and unload |
| `ObjectScripts.md` | change how world objects, assets and widgets of the game behave |
| `Delegates.md` | go beyond the basics of reacting to game events |
| `TimersAndRoutines.md` | schedule code to run later |
| `DynamicState.md` | store data on game objects |
| `UserInterface.md` | build user interface from the game's widgets, show messages to the player, and write Widget Scripts |
| `Pending.md` | check whether what you need is planned but not implemented yet |

## API Reference

Do not guess C++ types, functions or parameters. The API Reference (`Reference/`) is generated from the game's source code and lists everything scripts can use: take names, signatures and types from it.

## Code Style

The project follows Unreal's naming conventions rather than the ones usual in Lua.

- PascalCase for variables and functions.
- Booleans named for what being true means.

Write comments that explain why a decision was made, not what the code does.

Follow DRY (Don't Repeat Yourself) and SSOT (Single Source of Truth).

Do not end a failed operation with a silent `return`: write a warning or an error to the log with `LogWarn()` or `LogError()`.

Tip: annotate your functions with LuaLS annotations (the format Lua Language Server reads), the same way the API Reference does.

```lua
---Moves the camera to the given location.
---@param Location FVector2D
function This.FocusCamera(Location)
    GetPlayerPawn():SetCameraLocation(Location)
end
```

The code editor then flags values of the wrong type as you type. Without annotations, they are reported only when the line runs.
