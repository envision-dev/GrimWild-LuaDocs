# Containers

Arrays, maps and sets that come from C++ arrive in Lua as containers rather than as Lua tables: `TArray`, `TMap` and `TSet`. They have methods instead of the `#` operator and bracket indexing.

Assigning a container to a second variable gives that variable the same container. `:Copy()` creates an independent one.

## Creating a Container

A container created in Lua takes a sample that declares its element type. The argument is not a value to store; the type is taken from it exactly.

```lua
local Counts = TArray(0)                -- whole numbers
local Weights = TArray(0.0)             -- fractional numbers
local Labels = TArray("")               -- strings
local Names = TArray(FName)             -- names
local Positions = TArray(FVector)       -- vectors
local Scores = TMap("", 0)              -- string keys, whole-number values
local Seen = TSet(0)                    -- whole numbers
```

Write a literal or a type name there, never a variable. A variable holding `3.0` declares a fractional array even though it looks like a whole number, and the mismatch surfaces only later, when the array is passed to something that expects whole numbers.

## TArray

### Reading and Writing Elements

Indices start at 1. Brackets do not work on a `TArray`: `Arr[1]` raises an error, for reading and for writing. Use `Get()` and `Set()`:

```lua
local Weights = TArray(0.0)
Weights:Add(1.5)

local First = Weights:Get(1)
Weights:Set(1, 2.5)
```

| Call | What it does | Returns |
| --- | --- | --- |
| `Arr:Num()` | | the number of elements |
| `Arr:Get(Index)` | | a copy of the element, or `nil` when the index is out of range |
| `Arr:GetRef(Index)` | | the element itself, or `nil` when the index is out of range |
| `Arr:Set(Index, Item)` | writes the element | `true`, or `false` when the index is out of range |
| `Arr:Set(Index, Item, true)` | writes the element, growing the array with default elements when the index is past the end | `true`, or `false` for an index below 1 |
| `Arr:Add(Item)` | adds to the end | the new element's index |
| `Arr:AddUnique(Item)` | adds to the end unless an equal element is present | the index of the added or the existing element |
| `Arr:Insert(Item, Index)` | inserts and moves the rest along; `Num() + 1` adds to the end | nothing |
| `Arr:Remove(Index)` | removes the element at that index | nothing |
| `Arr:RemoveItem(Item)` | removes every element equal to `Item` | how many were removed |
| `Arr:Find(Item)` | | the index of the first equal element, or `nil` |
| `Arr:Contains(Item)` | | whether an equal element is present |
| `Arr:IsValidIndex(Index)` | | whether the index is in range |
| `Arr:LastIndex()` | | the index of the last element |
| `Arr:Swap(FirstIndex, SecondIndex)` | exchanges two elements | nothing |
| `Arr:Resize(Size)` | grows with default elements or shrinks | nothing |
| `Arr:Reserve(Size)` | makes room without adding elements, on an empty array only | whether it did |
| `Arr:Shuffle()` | puts the elements in a random order | nothing |
| `Arr:Clear()` | removes every element | nothing |
| `Arr:Append(OtherArray)` | adds every element of another array to the end | nothing |
| `Arr:Copy()` | | an independent array |
| `Arr:CopyFrom(OtherArray)` | replaces every element with those of another array | `Arr` |
| `Arr:ToTable()` | | a Lua table copied out of the array |

An index out of range, in any of these, writes a warning to the log and changes nothing. Index 0 and negative indices are always out of range.

### Walking an Array

`pairs()` walks the elements with their indices, starting at 1. `ipairs()` raises an error on a `TArray`.

```lua
local Weights = TArray(0.0)
Weights:Add(1.5)
Weights:Add(2.5)

for Index, Weight in pairs(Weights) do
    LogInfo(Index .. ": " .. Weight)
end
```

A loop over `Num()` with `Get()` works as well.

### Append() Takes the Same Type Only

`Append()` accepts only another `TArray` with exactly the same element type. An array of a derived class is refused as well, and so is a `TSet`; either raises an error naming both types.

The reason is that `Append()` either copies everything or nothing. Deciding per element would make the same line succeed or fail depending on what happens to be in the array.

When the types differ, add the elements one by one. `Add()` checks each element's real class, so a `UObject` of the right class is accepted even from a container declared to hold something broader. For example:

```lua
local Actors = TArray(AActor)
UGameplayStatics.GetAllActorsOfClass(GetWorld(), AActor, Actors)

local Pawns = TArray(APawn)
for _, Actor in pairs(Actors) do
    if Actor:IsA(APawn) then
        Pawns:Add(Actor)
    end
end
```

## TMap

A map holds values under keys. Brackets do not work on a `TMap` either.

| Call | What it does | Returns |
| --- | --- | --- |
| `Map:Num()` | | the number of entries |
| `Map:Add(Key, Value)` | stores the value, replacing what the key held | nothing |
| `Map:Remove(Key)` | removes the key and its value | whether the key was there |
| `Map:Find(Key)` | | a copy of the value, or `nil` |
| `Map:FindRef(Key)` | | the value itself, or `nil` |
| `Map:Keys()` | | a new `TArray` of the keys, in no particular order |
| `Map:Values()` | | a new `TArray` of the values, in no particular order |
| `Map:Clear()` | removes every entry | nothing |
| `Map:Copy()` | | an independent map |
| `Map:CopyFrom(OtherMap)` | replaces every entry with those of another map | `Map` |
| `Map:ToTable()` | | a Lua table copied out of the map |

`pairs()` walks the entries as key and value:

```lua
local Scores = TMap("", 0)
Scores:Add("Alice", 3)

for Name, Score in pairs(Scores) do
    LogInfo(Name .. ": " .. Score)
end
```

## TSet

A set holds unique elements in no particular order.

| Call | What it does | Returns |
| --- | --- | --- |
| `Set:Num()` | | the number of elements |
| `Set:Add(Item)` | adds the element unless an equal one is present | nothing |
| `Set:Remove(Item)` | removes the element | whether it was there |
| `Set:Contains(Item)` | | whether an equal element is present |
| `Set:Clear()` | removes every element | nothing |
| `Set:Copy()` | | an independent set |
| `Set:CopyFrom(OtherSet)` | replaces every element with those of another set | `Set` |
| `Set:ToArray()` | | a new `TArray` of copies of the elements |
| `Set:ToTable()` | | a Lua table copied out of the set |

`pairs()` walks the elements. A set has no order and no indices, so each element comes as both the key and the value, and both forms of the loop work:

```lua
local Seen = TSet(0)
Seen:Add(7)

for Number in pairs(Seen) do
    LogInfo(tostring(Number))
end
```

## Checking Results

A lookup that finds nothing does not raise an error. It returns `nil` or `false`, so check what it returns:

| Call | On a miss |
| --- | --- |
| `TArray:Get()`, `TArray:GetRef()` | `nil`, with a warning in the log |
| `TArray:Find()` | `nil` |
| `TArray:Set()` | `false`, with a warning in the log |
| `TMap:Find()`, `TMap:FindRef()` | `nil` |
| `TMap:Remove()`, `TSet:Remove()` | `false` |

For example:

```lua
local Weights = TArray(0.0)
Weights:Add(1.5)

local Index = Weights:Find(2.0)
if Index then
    LogInfo("Found at " .. Index)
end
```

## Elements Are Views

`TArray:GetRef()`, `TMap:FindRef()` and the values `pairs()` gives you are views into the container: writing into them writes into the container. `TArray:Get()`, `TMap:Find()` and `ToTable()` give copies. `ObjectsAndValues.md` covers views and copies in general.

Writing through the elements of a `pairs()` loop works, as long as the container itself does not change:

```lua
local Positions = TArray(FVector)
Positions:Add(FVector(1, 2, 3))

for _, Position in pairs(Positions) do
    Position.Z = 0
end
```

### Do Not Change a Container While Holding Its Element

Adding or removing elements can move the container's storage. A view held from before the change then raises an error when used. Whether the storage moves depends on how much spare room the container had, so the same code may work one time and fail another. Do not rely on the error: after adding or removing, read the element again.

```lua
local Positions = TArray(FVector)
Positions:Add(FVector(1, 2, 3))

local First = Positions:GetRef(1)
Positions:Add(FVector(4, 5, 6))

-- Read again: the add may have moved the storage First pointed into
First = Positions:GetRef(1)
First.Z = 0
```

Removing an element from the middle of an array, or reusing a slot in a map or a set, can leave an old view showing a different element without any error. The rule is the same: read again after changing the container.

Elements of a container that holds delegates or soft object references are not checked this way.

### Set Elements and Map Keys Cannot Be Changed in Place

Changing an element of a `TSet` or a key of a `TMap` in place would break the container's lookup, so it raises an error. That covers writing a field of it, calling a method that changes it, passing it to a function that changes its argument, and `CopyFrom()` into it. Reading it, and calling methods that do not change it, work as usual.

To change one, remove it, change a copy, and add the copy:

```lua
local Positions = TSet(FVector)
local Old = FVector(1, 2, 3)
Positions:Add(Old)

local Changed = Old:Copy()
Changed.Z = 0

Positions:Remove(Old)
Positions:Add(Changed)
```

## Containers of UObjects

A container that holds `UObject`s follows the same rule as a field that holds one: it accepts `nil`, a live `UObject` of an acceptable class, and a class name where it holds classes. `ObjectsAndValues.md` covers the rule under `Fields That Hold a UObject`.

## Containers as Out Parameters

A container passed to a C++ function as an Out Parameter has to be a real container of the right element type, created for the purpose, never a Lua table:

```lua
local OutNames = TArray(FName)
```

## See Also

- `Basics.md`: Out Parameters, and the short version of error and warning.
- `ObjectsAndValues.md`: views, copies, and how long a view stays usable.
