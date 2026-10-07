# Unreal Concepts

Everything a Script touches on the game's side is an Unreal Engine construct. This page covers the ones that come up constantly, for readers who have not worked with the engine.

## UObjects and UClasses

`UObject` is the C++ base class the engine builds nearly everything on. A widget on the screen, a controller, a manager, an item: each is a `UObject` instance that exists while the game runs.

A `UClass` is the class itself, as a value a Script can store and pass around. Every `UObject` instance belongs to exactly one class.

```lua
local Target = GetPlayerPawn()

local TargetClass = Target:GetClass()  -- the class this particular pawn belongs to
```

Writing the class name, such as `APawn`, is how a Script names a class. It goes wherever the game asks for a class.

Classes form a family tree. `AGPlayerPawn` derives from `APawn`, which derives from `AActor`, which derives from `UObject`. A `UObject` instance of a derived class has everything its parents have, so a function expecting an `AActor` accepts an `AGPlayerPawn` and nothing has to be converted.

The class defaults live on one object per class, the class default object:

```lua
-- The class default object: the template every new APawn takes its default values from
---@type APawn
local Defaults = APawn:GetDefaultObject()
```

### Interfaces

An interface is a set of functions that classes from different branches of the family tree can share. A class that implements an interface has the interface's functions in addition to those it inherits. For example, `AGPlayerPawnBase` derives from `APawn` and implements `UDebugInterface`.

In C++ an interface has two names, one starting with `U` and one with `I`, such as `UDebugInterface` and `IDebugInterface`. A Script names an interface by its `U` name; the `I` name is `nil` in Lua.

The API Reference lists the interfaces a class implements after its parent class:

```lua
---@class AGPlayerPawnBase : APawn, UDebugInterface
```

A class derived from it does not repeat them. The functions of an interface are listed once, in the interface's own file, and the IDE offers them on every class that implements it.

A parameter or a field typed as an interface takes any `UObject` whose class implements that interface:

```lua
---@param ObjectToDebug UDebugInterface
```

### Comparing Classes

Each question has its own tool:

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

-- The player pawn's class implements the interface
local bPawnDebuggable = PlayerPawn:IsA(UDebugInterface)

-- The same question asked of a class
local bClassDebuggable = AGPlayerPawnBase:IsChildOf(UDebugInterface)
```

`IsChildOf()` answers yes for the class itself as well, so it covers "the same class or a descendant", which is what you want in almost every case.

Do not use `IsA()` to compare two classes. `IsA()` asks whether a `UObject` instance belongs to a class, and a class is an instance of `UClass`, so between two classes it is always `false`, with no error, including when the second one is an interface. For example, `APawn:IsA(AActor)` is `false`, while `APawn:IsChildOf(AActor)` is `true`.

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

Nowhere else is `StaticClass()` needed; write the class name instead. On a `UObject` instance, ask with `GetClass()`, not `StaticClass()`. `GetClass()` asks what class a value is, so asking it of a class name gives `Class`, the class of all classes, which is of no use here. `UObject` and `UClass` themselves have no `StaticClass()`.

Most pawns in a level are not the C++ class itself but a Blueprint built on top of it, and a child class is not equal to its parent. That is why the exact comparison is rarely what you want, and `IsA()` or `IsChildOf()` is.

## Actors and Components

An actor is an object placed in a level, with a position in the world. Its name starts with `A`. A component is a piece of behavior attached to an actor: a mesh, a light, a collision shape, an input handler. One actor holds many components, and most of what an actor appears to do is really its components doing it.

Objects that are neither actors nor components start with `U`. Widgets, managers and settings are all of that sort.

In Grim Wild, most in-game objects, such as items, pawns and quests, are not actors. They are `UWorldObject`s that live in the game world, `UGameWorld`, reached with `GetGameWorld()`.

## Worlds

A world, a `UWorld`, is one running level together with everything in it. The game does not keep its worlds: entering a game level from the main menu destroys the menu's world and creates a new one, and leaving does the same in reverse.

This is why `GetWorld()` is called where it is needed instead of stored. A world kept from one level to the next refers to something that no longer exists.

It is also why several global getters come in pairs. `GetPlayerController()` and `GetPlayerPawn()` answer inside a game level; `GetMenuPlayerController()` and `GetMenuPlayerPawn()` answer in the main menu. Calling the wrong one returns `nil`; `Basics.md` covers the global getters under `Global Getters`.

## Blueprints and the _C Suffix

A Blueprint is a class built in the Unreal Editor rather than in C++. It derives from a C++ class and adds to it, and from Lua it behaves like any other class: the methods it inherited are callable, and so are the ones it defines itself.

Blueprints are stored as assets, and this is where the `_C` comes from. The asset is one object and the class it contains is another, so the class has its own name ending in `_C`.

```lua
-- The class, which is what you would spawn or create a widget from
local WindowClass = UClass.Load("/Game/UserInterface/Dev/WBP_UPropertyViewer.WBP_UPropertyViewer_C")
```

Asking `UClass.Load()` for the name without `_C` resolves to the asset rather than the class, and the call refuses it.

## Reference Paths

An Unreal Engine Reference Path is how Unreal names content: an asset, a class, a sound, a data table. It looks like a file path and is not one. Shipped content lives inside `.pak` archives with no folders to browse, and the path names the object inside the packaged content rather than a place on the player's disk.

The shape is the package, then a dot, then the object inside it. The two are usually the same word, which is why the last part looks repeated.

```lua
local Sound = UObject.Load("/Game/Tests/Audio/TestSound.TestSound")
```

`UObject.Load()` and `UClass.Load()` are the two ways in. Each refuses a path that resolves to the other kind of thing.

## Assets

An asset is a piece of content authored outside code: a texture, a sound, a data table, an icon, a Blueprint. Assets are loaded on demand rather than all at once, so asking for one may take time the first time.

The game manages its own content through the asset manager, reached with `GetAssetManager()`. Where the game has a specific way to get a specific kind of asset, that way is better than loading by path: it knows the game's own naming and the content that mods have added.

## Settings

A settings object holds configuration that does not change while the game runs, edited in the Unreal Editor and shipped with the build. There is one of each, reached through a function on its own class:

```lua
local Settings = UGDevSettings.Get()
```

Player-set options are a different thing and live in the game options, reached with `GetGameOptions()`. Those do change while the game runs.

## Reflection, and What It Means for a Script

Lua does not reach the whole C++ side. It reaches the parts the engine was told to expose, which in Unreal is called reflection. A field or a function that was never exposed does not exist as far as a Script is concerned, no matter what the C++ source says.

The API Reference is generated from what the engine exposes, narrowed to what the game intends Scripts to use and to what exists in a packaged game. `Basics.md` covers what that means for a Script under `The API Reference Folder`.

## See Also

- `Basics.md`: the shape of a Script and how to reach the C++ side.
- `ObjectsAndValues.md`: how long a `UObject` stays usable, and what is copied when a value crosses into Lua.
- `UserInterface.md`: widgets in practice, including the difference between a `UUserWidget` and a `UWidget`.
