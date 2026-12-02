# Objects and Values

Values that come from C++ are not plain Lua values: a variable can point into C++ data that changes or is destroyed, and every write back to C++ is checked. `Containers.md` covers arrays, maps and sets.

## UObjects

Variables never hold a copy of a `UObject`: every variable that received it refers to the same instance, so a change made through one variable shows through all of them. `UObject`s have no `Copy()`.

The game can destroy a `UObject` while scripts still refer to it. Variables that refer to a destroyed `UObject` are not `nil`, so check it with `IsValid()`:

```lua
local PlayerPawn = GetPlayerPawn()

if PlayerPawn:IsValid() then
    PlayerPawn:SetCurrentZoom(0.5)
end
```

`IsValid()` holds only for the moment of the call, so scripts that keep a `UObject` across frames check it again each time they use it.

A destroyed `UObject` still passes `IsA()` until the garbage collector removes it, so only `IsValid()` tells whether it still exists.

Call a global getter again where you need its `UObject` instead of storing the result. `GetPlayerPawn()` is cheap, while a pawn stored in `OnEnterWorld()` refers to a destroyed `UObject` once the player leaves the world.

## Structs

A struct is a value made of named fields, such as a vector, a color, a text or a style.

### Originals and Copies

Depending on where a struct comes from, you get either the original or a copy. The original is a userdata that points into data owned by something else: writing to it writes into its owner, and reading it later shows whatever the owner holds by then. A copy belongs to Lua and does not depend on where it came from.

| Taken from | You get |
| --- | --- |
| a struct field of a `UObject`, `Comp.RelativeLocation` | the original |
| a struct field of another struct, `Hit.ImpactPoint` | the original |
| a container field of a `UObject`, `Actor.Tags` | the original |
| an element from `pairs()`, `TArray:GetRef()` or `TMap:FindRef()` | the original |
| a struct or container argument of a listener | the original |
| a struct returned by a function | a copy |
| `TArray:Get()`, `TMap:Find()`, `ToTable()` | a copy |
| `:Copy()` | a copy |

Assigning the original to another variable gives that variable the same original, not a copy. The same holds for a copy: `local B = A` gives `A` a second name, and writing `B.X` changes `A.X`. To get an independent value, call `:Copy()`.

Numbers, strings and booleans are always copied when read.

### How Long an Original Is Usable

An original is usable while its owner exists:

| The original came from | It is usable |
| --- | --- |
| a field of a `UObject` | while the `UObject` exists |
| a field of a struct that Lua owns, such as one returned by a function | always: the original keeps that struct alive |
| an argument of a listener | only while the listener runs |
| an element of a container | while the container holds that element in the same place (see `Containers.md`) |

Using an original after its owner has been destroyed, or after the listener call has returned, raises an error. `tostring()` of that original never raises, so logging one is always safe.

To keep a value beyond the life of its source, store `:Copy()`.

### Listener Arguments

A struct or container a listener receives is the original, which points into the data of the current call. It is usable only until the listener returns, and that includes parts of it: keeping `Hit.ImpactPoint` is the same as keeping `Hit`.

For example, to compare each call with the previous one, store a copy:

```lua
-- SomeObject.OnMoved stands for any delegate that sends an FVector

local LastLocation = nil

local function OnMoved(Location)
    if LastLocation and LastLocation == Location then
        LogInfo("Did not move")
    end

    -- A copy, because Location is usable only until this function returns
    LastLocation = Location:Copy()
end

SomeObject.OnMoved:Add(OnMoved)
```

During the call, writing into an argument passed by reference changes the data the game passed to the listener.

### Copy, CopyFrom and Comparison

| Call | What it does | Returns |
| --- | --- | --- |
| `A:Copy()` | creates an independent copy of `A` | the copy |
| `A:Copy(B)` | copies `A` into `B` | `B` |
| `A:CopyFrom(B)` | copies `B` into `A` | `A` |

The struct copied from has to be of the same type as the one copied into, or of a derived type. Otherwise, the call raises an error.

`A == B` compares two structs field by field. Structs of related types compare by the fields of the less derived type. Structs of unrelated types, or a struct and anything that is not a struct, are never equal, and the comparison raises no error.

### Math Types

Vectors, rotators, colors and the other math types support arithmetic. The API Reference lists it as `---@operator` lines on the type. Lua Language Server does not check them, so a wrong operand is reported only when the line runs.

An operator and the method of the same name do different things:

| Form | Result |
| --- | --- |
| `V + W` | a new vector, with `V` and `W` unchanged |
| `V:Add(W)` | `V` itself changes |

Every math type follows this pattern, with `-`, `*` and `/` and their methods `Sub()`, `Mul()` and `Div()`.

A number used with an operator has to be on the right: `V * 2` works and `2 * V` raises an error. Division by zero gives infinity rather than an error.

A single number argument does not mean the same for every struct type. For example, `FVector(1)` sets all three components to 1, while `FVector4(1)` sets only X and sets W to 1. Check the `---@overload` lines of each type instead of generalizing from another type. Passing a value of the same type when creating a struct creates a copy.

A method that sets several components, such as `Set(X, Y, Z)`, leaves components you omit at the end untouched. A component in the middle cannot be skipped: passing `nil` there raises an error.

### Applying Changed Struct Fields

Some `UObject`s build something from a struct field, such as the look of a button from its style, and do not rebuild it when the field changes. Writing the field only stores the value, and a separate method applies it, such as `ApplyStyle()` on a button. `Basics.md` shows it under `Copies and Originals`. When a class has a method like this, the API Reference lists it next to the field.

## Text

The game does not use plain strings for anything the player reads. Text that appears on screen is an `FEText`, which can carry either a literal string or a reference to a translated line.

```lua
local Text = FEText()
Text.InlineText = "Hello"
```

`InlineText` is the literal case: what you write is what appears, in every language. That is the right choice for a debugging label and the wrong choice for anything a player will read in their own language.

[TEMPORARY] Translation for mods is not available yet, so `InlineText` is currently the only option a mod has.

## Enums

An enum is a set of named values, exposed as a table:

```lua
---@type UGButton
local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())

if Button.WidgetColorStyle.Emphasis == EWidgetEmphasis.High then
    LogInfo("The button stands out")
end
```

Compare and assign enum values through the named constants, never through numbers. The numbers change when a value is inserted in the middle.

The API Reference annotates a field, a parameter, a returned value or a callback argument of an enum type with the name of the enum. For example, `AGPlayerPawnBase.OnEscapeAction` sends an `EInputEvent`:

```lua
---@field public OnEscapeAction MulticastDelegate|fun(Event: EInputEvent)
```

Its callback compares the argument with the named values of the enum:

```lua
GetPlayerPawn().OnEscapeAction:Add(function(Event)
    if Event == EInputEvent.IE_Pressed then
        LogInfo("Escape pressed")
    end
end)
```

## Numbers and Strings Written to C++

A value written into a number field or passed as a number argument is converted when that makes sense, and refused when it does not:

| Written value | Result |
| --- | --- |
| a number | stored |
| a string holding a number, such as `"42"` | converted and stored |
| any other string, or `nil` | raises an error |
| a fractional number into a whole-number field | rounded to the nearest whole number |

When rounding down or up is what you want, say so with `math.floor()` or `math.ceil()`. `math.tointeger()` does not convert: it returns `nil` for anything that is not already whole, and `nil` raises an error in a number field.

## Writing Fields of C++ Values

Fields of C++ values (`UObject`s and structs) are checked on every write:

| Write | Result |
| --- | --- |
| to a field the type has | stored, after the type check |
| to a name the type does not have, such as a misspelled field | raises an error |
| over a method, or another member that cannot be written | raises an error |

Reading a name the type does not have returns `nil`, as in any Lua table, so `if Obj.Something then` works on every type.

Plain Lua tables, Module tables included, are not affected: creating a new field in them is how scripts keep their own state.

### Fields That Hold a UObject

A field that holds a `UObject` accepts only these values:

| Value | Result |
| --- | --- |
| `nil` | clears the field |
| a live `UObject` of an acceptable class | stored |
| a class name, such as `AGPlayerPawn`, for a field that holds a class | stored |

Anything else raises an error. A `UObject` that no longer exists is the one exception: the write leaves the field empty without an error, because whether a `UObject` still exists depends on the moment. A `UObject` that was destroyed but not yet removed by the garbage collector still counts as existing and is stored, even though its `IsValid()` already returns `false`.

The same rule applies to function arguments and to elements of a container that holds `UObject`s.

### Type Names Are Read-Only

A type name, such as `FVector` or `APawn`, stands for the type, not for a value of it. Writing any field into it raises an error. Keep your own helper functions in `This` instead. Reading constants from a type name, such as `FColor.White`, works as usual.

Reading or writing a property through a type name, such as `FVector.X`, raises an error too: properties belong to values. Functions called through a type name work as usual.

## Keeping a UObject Alive

Unreal removes `UObject`s that nothing refers to, and references from Lua variables do not count: a widget you created and did not add to anything can be destroyed while your script still refers to it.

`RefObject()` keeps a `UObject` alive:

```lua
-- Content/Lua/Game/Examples/KeptButton.lua (example)

local This = Module {}

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    if WorldType ~= EGameWorldType.Gameplay then
        return
    end

    local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())

    -- The button stays alive while this proxy is kept
    This.ButtonRef = RefObject(Button)
end

return This
```

Keep the value it returns. Calling `RefObject()` without keeping the result has almost no effect: the returned proxy is unreachable at once, and the `UObject` stays alive only until the next Lua garbage collection. Nothing reports this.

The `UObject` is released when Lua collects the proxy, not when your script is unloaded. Storing the proxy in a field of `This` ties its life to `This`, but the release still waits for a collection. A proxy that ends up in `_G`, or is passed to another script, outlives its creator, and only `UnrefObject()` with the same `UObject` releases it.

To check that a `UObject` is really released after `Unload()`, and not held by a forgotten proxy, run a Lua garbage collection at once from the console:

```text
lua.gc
```

`lua.gc` collects Lua values only. Unreal removes the `UObject` itself on its own next garbage collection.

Listeners work differently: they are removed the moment a Module is unloaded, with no collection involved.

Most scripts never need `RefObject()`. `UObject`s that belong to something in the game (a widget in a panel, an actor in the world, a manager owned by the world) are kept alive by their owner.

## See Also

- `Basics.md`: the shape of a script, creating structs, and the short version of the copy rule.
- `Containers.md`: arrays, maps and sets, and their elements.
- `UnrealConcepts.md`: what `UObject`s, classes, assets and worlds are.
- `Delegates.md`: listeners, and how their removal differs from `RefObject()`.
