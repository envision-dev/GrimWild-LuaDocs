# Unreal Concepts

The C++ side of Grim Wild is built on Unreal Engine, so scripts work with Unreal classes, `UObject`s, worlds and assets. This guide explains them for readers who have not worked with Unreal.

## UObjects and UClasses

`Basics.md` covers the methods of `UObject` and `UClass` under `UObjects` and `UClasses`.

Classes derive from one another. `AGPlayerPawn` derives from `AGPlayerPawnBase`, which derives from `APawn`, and so on up to `UObject`. An instance of a derived class has all fields and functions of its parent classes, so a function that takes an `AActor` also takes an `AGPlayerPawn`, with no conversion.

### Class Default Object

Every class has one class default object: the instance that holds the default values of its fields. New instances of the class take their default values from it.

Use it to read the default value of a field. For example, to reset the camera zoom speed of the player pawn:

```lua
local PlayerPawn = GetPlayerPawn()

---@type AGPlayerPawn
local Defaults = PlayerPawn:GetClass():GetDefaultObject()

PlayerPawn.CameraZoomSpeed = Defaults.CameraZoomSpeed
```

Do not change fields of the class default object. Instances created after the change take the new value, including instances that the game and other scripts create. Instances that already exist keep the old value.

### Outers

Every `UObject` instance, except a package, lives inside another `UObject`: its Outer. The Outer is set when the instance is created, and the name of the Outer is part of the Reference Path of the instance (see `Reference Paths` below). For example, in `/Game/Maps/Gameplay.Gameplay:PersistentLevel.BP_PlayerPawn_C_0`, the Outer of the pawn is `PersistentLevel`.

`Object:GetOuter()` returns the Outer:

```lua
local Level = GetPlayerPawn():GetOuter()
LogInfo(Level:GetName()) -- Writes "PersistentLevel" to the log
```

The Outer is not the parent in the widget tree. A widget created with `UWidgetLib.CreateButton(ParentUserWidget)` has the widget tree of `ParentUserWidget` as its Outer, whichever panel it is later added to.

### Interfaces

An interface is a set of functions that classes can share even when they do not derive from one another. A class that implements an interface has the functions of the interface in addition to the ones it inherits. For example, `AGPlayerPawnBase` derives from `APawn` and implements `UDebugInterface`.

In C++, an interface has two names, one starting with `U` and one with `I`, such as `UDebugInterface` and `IDebugInterface`. Scripts use the `U` name. The `I` name is `nil` in Lua.

The API Reference lists the interfaces a class implements after its parent class:

```lua
---@class AGPlayerPawnBase : APawn, UDebugInterface
```

Classes derived from `AGPlayerPawnBase` do not repeat its interfaces. The functions of an interface are listed once, in the file of the interface, and the code editor offers them on every class that implements it.

Parameters and fields typed as an interface take any `UObject` whose class implements that interface:

```lua
---@param ObjectToDebug UDebugInterface
```

### Comparing Classes

Each question has its own call:

| Question | Form |
| --- | --- |
| Is this `UObject` instance a pawn, or derived from one? | `Obj:IsA(APawn)` |
| Does this `UObject` instance implement this interface? | `Obj:IsA(UDebugInterface)` |
| Is this class the pawn class, or derived from it? | `SomeClass:IsChildOf(APawn)` |
| Does this class implement this interface? | `SomeClass:IsChildOf(UDebugInterface)` |
| Does this `UObject` instance have exactly this class? | `Obj:GetClass() == APawn.StaticClass()` |

For example, both of these are `true`:

```lua
local PlayerPawn = GetPlayerPawn()

-- The class of the player pawn implements the interface
local bPawnDebuggable = PlayerPawn:IsA(UDebugInterface)

-- The same question asked of a class
local bClassDebuggable = AGPlayerPawnBase:IsChildOf(UDebugInterface)
```

`IsChildOf()` also returns `true` for the class itself.

Do not use `IsA()` to compare two classes. `IsA()` checks the class of an instance, and a class is itself an instance of `UClass`, so `IsA()` between two classes always returns `false`, even when the second one is an interface, and reports no error. For example, `APawn:IsA(AActor)` is `false`, while `APawn:IsChildOf(AActor)` is `true`.

`==` works only between values obtained the same way. A class name, such as `APawn`, and a class returned by `GetClass()` are different kinds of Lua value, so comparing them is always `false`:

```lua
-- WRONG: a class name is never equal to a class returned by GetClass()
if GetWorld():GetClass() == UWorld then
    LogInfo("never reached")
end
```

`StaticClass()` exists for exactly this comparison. It turns a class name into the same kind of value `GetClass()` returns:

```lua
-- CORRECT: both sides are the same kind of value
if GetWorld():GetClass() == UWorld.StaticClass() then
    LogInfo("the world is exactly a UWorld")
end
```

`StaticClass()` is needed only for this comparison. Everywhere else, write the class name. On a `UObject` instance, ask with `GetClass()`, not `StaticClass()`. Called on a class name, `GetClass()` returns `Class`, the class of all classes. `UObject` and `UClass` themselves have no `StaticClass()`.

Many classes the game uses are Blueprints derived from a C++ class (see `Blueprints and the _C Suffix` below). For example, the player pawn is a `BP_PlayerPawn_C`, derived from `AGPlayerPawn`. An exact comparison with the C++ class is `false` for these instances, so use `IsA()` or `IsChildOf()` unless you need the exact class.

## Actors and Components

An actor is a `UObject` placed in a world, with a position in it. A component is a part of an actor, such as a mesh, a light, a collision shape or an input handler. An actor can hold many components, and most of its behavior comes from them.

Most game entities in Grim Wild are not actors but world objects, `UWorldObject`s. They belong to `UGameWorld`, which `GetGameWorld()` returns. `GrimWild.md` covers them.

## Worlds

A world, a `UWorld`, is one running map together with everything in it. The game does not keep its worlds: entering the Gameplay map from the Main Menu destroys the world of the Main Menu and creates a new one, and leaving does the same in reverse.

This is why scripts call `GetWorld()` again instead of storing the world (see `The WorldContext Parameter` in `Basics.md`). It is also why several global getters come in pairs, one for the Gameplay map and one for the Main Menu (see `Global Getters` in `Basics.md`).

## Blueprints and the _C Suffix

A Blueprint is a class made in the Unreal Editor rather than in C++, usually derived from a C++ class. Scripts use it like any other class: both the functions it inherits and the functions it defines can be called.

Each Blueprint is stored as an asset (see `Assets` below), and its class is a separate `UObject` inside that asset. The name of the class is the name of the asset with `_C` at the end.

```lua
-- The widget class, which widgets of this kind are created from
local WindowClass = UClass.Load("/Game/UserInterface/Dev/WBP_UPropertyViewer.WBP_UPropertyViewer_C")
```

Without `_C`, the path points to the asset rather than the class, and `UClass.Load()` refuses it.

## Reference Paths

An Unreal Engine Reference Path is the name of a piece of content in Unreal, such as an asset or a class. It looks like a file path but is not one (see `Loading Blueprints and Assets` in `Basics.md`).

A path is the name of a package, a dot, and the name of a `UObject` inside that package. The two names usually match, which is why the end of the path looks repeated. `UObject` instances inside that `UObject` follow after a colon, as in the path under `Outers` above.

```lua
local Sound = UObject.Load("/Game/Tests/Audio/TestSound.TestSound")
```

## Assets

An asset is content made outside of code, such as a texture, a sound, a data table, an icon or a Blueprint. Assets are loaded when something needs them rather than all at once, so the first load of an asset can be slow.

The game manages its content through the asset manager, which `GetAssetManager()` returns. When the game has a dedicated function for a kind of asset, use it instead of loading by path: it also finds content that mods have added.

## Settings

A settings object holds configuration that is set in the Unreal Editor, ships with the game and does not change while the game runs. Each settings class has one settings object, returned by `Get()` on the class:

```lua
local Settings = UGDevSettings.Get()
```

Options the player sets are separate: they are in the game options, which `GetGameOptions()` returns, and they can change while the game runs.

## Reflection

Scripts can use the parts of the C++ code that are exposed to the reflection system of Unreal, plus functions the game exports for scripts directly, such as the global getters. Fields and functions exposed neither way do not exist for scripts, even if the C++ source has them.

The API Reference is generated from what scripts can use, narrowed to what the game intends scripts to use and to what exists in a packaged game. `Basics.md` covers what that means for scripts under `The API Reference Folder`.

## See Also

- `Basics.md`: the shape of a script and how to reach the C++ side.
- `ObjectsAndValues.md`: how long a `UObject` is usable, and what is copied when a value crosses into Lua.
- `UserInterface.md`: widgets in practice, including the difference between a `UUserWidget` and a `UWidget`.
