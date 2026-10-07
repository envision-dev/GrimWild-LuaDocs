# Objects and Values

What a variable holds after a value crosses from C++, how long it stays usable, what is copied on the way, and what happens when a value of the wrong kind is written back. `Containers.md` covers arrays, maps and sets.

## UObjects

A variable that received a `UObject` refers to that `UObject` instance, not to a copy. Two variables that received the same actor refer to the same actor, and a change made through one is visible through the other. A `UObject` has no `Copy()`.

The game may destroy `UObject`s while your Script is running. A variable that still refers to a destroyed one is not `nil`, so the check has to be explicit:

```lua
local Target = GetPlayerPawn()

if Target:IsValid() then
    Target:SetCurrentZoom(0.5)
end
```

`IsValid()` answers for one moment. A Script that keeps a `UObject` across frames asks again each time it uses it.

A destroyed `UObject` still answers `IsA()` until the garbage collector removes it, so `IsA()` does not tell whether the `UObject` still exists; `IsValid()` does.

A `UObject` reached through a global getter is worth fetching again rather than storing. `GetPlayerPawn()` is cheap, and calling it again is always right, whereas a pawn stored in `OnConstruct()` is wrong the moment the player leaves the level.

## Structs

A struct is a plain value with fields: a vector, a color, a text, a style.

### Views and Copies

Some ways of reaching a struct give you a view: a userdata that points into data owned by something else. Writing through a view writes into its owner, and reading it later shows whatever the owner holds by then. Other ways give you a copy, which belongs to Lua and is independent of where it came from.

| Reached through | You get |
| --- | --- |
| a struct field of a `UObject`, `Comp.RelativeLocation` | a view |
| a struct field of another struct, `Hit.ImpactPoint` | a view |
| a container field of a `UObject`, `Actor.Tags` | a view |
| an element from `pairs()`, `TArray:GetRef()` or `TMap:FindRef()` | a view |
| a struct or container argument of a listener | a view |
| a struct returned by a function | a copy |
| `TArray:Get()`, `TMap:Find()`, `ToTable()` | a copy |
| `:Copy()` | a copy |

Assigning a view to another variable gives that variable the same view, not a copy. The same holds for a copy: `local B = A` gives `A` a second name, and writing `B.X` changes `A.X`. To get an independent value, call `:Copy()`.

Numbers, strings and booleans are always copied when read.

### How Long a View Stays Usable

A view stays usable while its owner exists:

| The view came from | It stays usable |
| --- | --- |
| a field of a `UObject` | while the `UObject` exists |
| a field of a struct that Lua owns, such as one returned by a function | always: the view keeps that struct alive |
| an argument of a listener | only while the listener runs |
| an element of a container | while the container holds that element in the same place; `Containers.md` covers this |

Using a view after its owner has been destroyed, or after the listener call has returned, raises an error that names the cause. `tostring()` of such a view never raises, so logging one is always safe.

To keep a value beyond the life of its source, store `:Copy()`.

### Listener Arguments

A struct or container a listener receives is a view into the call that is running. It is usable only until the listener returns, and that includes parts of it: keeping `Hit.ImpactPoint` is the same as keeping `Hit`.

The common case is comparing each call with the previous one. Store a copy:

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

During the call, writing into an argument still reaches the game. Changing an argument passed by reference is how a listener changes data the game hands it.

### Copy, CopyFrom and Comparison

| Call | What it does | Returns |
| --- | --- | --- |
| `A:Copy()` | creates an independent copy of `A` | the copy |
| `A:Copy(B)` | copies `A` into `B` | `B` |
| `A:CopyFrom(B)` | copies `B` into `A` | `A` |

The struct copied from has to be of the same type as the one copied into, or of a type derived from it; otherwise the call raises an error. `CopyFrom()` without an argument raises an error too.

`A == B` compares two structs field by field. Structs of related types compare by the fields of the less derived type. Structs of unrelated types, or a struct and anything that is not a struct, are never equal; that comparison never raises.

### Math Types

Vectors, rotators, colors and the other math types support arithmetic. The API Reference lists it as `---@operator` lines on the type. Lua Language Server does not check them, so a wrong operand is reported only when the line runs.

An operator and the method of the same name do different things:

| Form | Result |
| --- | --- |
| `V + W` | a new vector; `V` and `W` stay as they were |
| `V:Add(W)` | `V` itself changes |

Every math type follows this pattern, with `-`, `*` and `/` and their methods `Sub()`, `Mul()` and `Div()`.

A number used with an operator has to be on the right: `V * 2` works and `2 * V` raises an error. Division by zero gives infinity rather than an error.

Constructors differ between the types, and a single number does not mean the same everywhere. For example, `FVector(1)` sets all three components to 1, while `FVector4(1)` sets only X and makes W one. Check a type's `---@overload` lines rather than generalizing from another type. Passing a value of the same type to a constructor creates a copy.

A method that sets several components, such as `Set(X, Y, Z)`, leaves components you omit at the end untouched. A component in the middle cannot be skipped: passing `nil` there raises an error.

### Objects That Must Be Told

Some `UObject`s want to be told after one of their struct fields has changed, because they keep what they built from it. A button is one: `ApplyStyle()` is what makes a new emphasis appear.

```lua
---@type UGButton
local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())

Button.WidgetColorStyle.Emphasis = EWidgetEmphasis.High
Button:ApplyStyle()
```

Writing a struct field writes the value and nothing else; whatever the object does on a change is not run. When a class has a method like this, the API Reference lists it next to the field.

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

The API Reference annotates a field, a parameter, a returned value or a callback argument of an enum type with the enum's name. For example, `AGPlayerPawnBase.OnEscapeAction` sends an `EInputEvent`:

```lua
---@field public OnEscapeAction MulticastDelegate|fun(Event: EInputEvent)
```

Its callback compares the argument with the enum's named values:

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
| a fractional number into a whole-number field | rounded to the nearest whole number, with a warning in the log |

When rounding down or up is what you want, say so with `math.floor()` or `math.ceil()`. `math.tointeger()` does not convert: it returns `nil` for anything that is not already whole, and `nil` raises an error in a number field.

## Writing Fields of C++ Values

Fields of C++ values, the userdata of `UObject`s and structs, are checked on every write:

| Write | Result |
| --- | --- |
| to a field the type has | stored, after the type check |
| to a name the type does not have, such as a misspelled field | raises an error naming the field and the type |
| over a method, or another member that cannot be written | raises an error |

Reading a name the type does not have returns `nil`, as in any Lua table, so `if Obj.Something then` works on every type.

Plain Lua tables, Module tables included, are not affected: creating a new field in them is how a Script keeps its own state.

### Fields That Hold a UObject

A field that holds a `UObject` accepts exactly three things:

| Value | Result |
| --- | --- |
| `nil` | clears the field |
| a live `UObject` of an acceptable class | stored |
| a class name, such as `AGPlayerPawn`, for a field that holds a class | stored |

Anything else raises an error naming the field and what was given. A `UObject` that no longer exists is the one exception: the write leaves the field empty and writes a warning to the log, because whether an object is still alive depends on the moment. A `UObject` that was destroyed but not yet removed by the garbage collector still counts as existing and is stored, even though its `IsValid()` already returns `false`.

The same rule applies to function arguments and to elements of a container that holds `UObject`s.

### Type Names Are Read-Only

A type name, such as `FVector` or `APawn`, stands for the type, not for a value of it. Writing any field into it raises an error. Keep your own helper functions in your Module's table instead. Reading constants from a type name, such as `FColor.White`, works as usual.

Reading or writing a property through a type name, such as `FVector.X`, raises an error too: properties belong to values. Functions reached through a type name work as before.

## Keeping a UObject Alive

Unreal removes `UObject`s that nothing refers to. A variable in a Lua Script does not count as something referring to a `UObject`: a widget you created and did not add to anything can be collected while your Script still refers to it.

`RefObject()` keeps a `UObject` alive:

```lua
-- KeptButton.lua, a complete Module, in Content/Lua/Dev/

local This = BeginModule {}

function This:OnConstruct()
    local Button = UWidgetLib.CreateButton(GetPlayerController():GetGameHUD())

    -- The button stays alive while this proxy is kept
    This.ButtonRef = RefObject(Button)
end

return This
```

Keep the value it returns. `RefObject()` with the result discarded does close to nothing: the returned proxy is unreachable at once, and the `UObject` stays alive only until the next Lua garbage collection. Nothing reports this.

The pin is released when Lua collects the proxy, not when your Script is unloaded. Storing the proxy in a field of `This` ties its life to the Module's table, but release still waits for a collection. A proxy that ends up in `_G`, or is handed to another Script, outlives its creator, and only `UnrefObject()` with the same `UObject` releases it.

Listeners work differently: they are removed the moment a Module is unloaded, with no collection involved.

Most Scripts never need `RefObject()`. A `UObject` that belongs to something in the game, a widget in a panel, an actor in the level, a manager owned by the world, is kept alive by its owner.

## See Also

- `Basics.md`: the shape of a Script, creating structs, and the short version of the copy rule.
- `Containers.md`: arrays, maps and sets, and their elements.
- `UnrealConcepts.md`: what `UObject`s, classes, assets and worlds are.
- `Delegates.md`: listeners, and why their removal is not the same story as `RefObject()`.
