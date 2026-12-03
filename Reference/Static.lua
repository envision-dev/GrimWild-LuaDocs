---@meta
---Single-cast delegate. Holds at most one listener.
---Reached through a field of a live object: a delegate obtained from a function that returns a
---struct is part of a copy, and a listener attached to it never fires.
---A callback must not take a first parameter named 'self', which also rules out defining it with
---a colon.
---@class Delegate
Delegate = {}

---Bind a callback to the delegate, replacing any previous listener. Nothing reports that a previous
---listener was displaced, so two scripts binding to the same delegate is not a case either of them
---can detect.
---Returns no handle: Unbind is the only way to take the listener back.
---@param Function function @callback
function Delegate:Bind(Function) end

---Unbind the callback from the delegate. Binding again afterwards is legitimate.
function Delegate:Unbind() end

---Invoke the bound callback with the given arguments.
---Variable argument list (look for target delegate signature).
---@param ... any
function Delegate:Execute(...) end

---Returns true if a listener is bound (from Lua or from native code).
---@return boolean
function Delegate:IsBound() end

---Remove the listener if a script created it, leaving a C++ or Blueprint listener attached.
---@return integer @number of removed listeners
function Delegate:RemoveLuaListeners() end

---@class EKeys
EKeys = {}

---@type FKey
EKeys.AnyKey = nil

---@type FKey
EKeys.MouseX = nil

---@type FKey
EKeys.MouseY = nil

---@type FKey
EKeys.Mouse2D = nil

---@type FKey
EKeys.MouseScrollUp = nil

---@type FKey
EKeys.MouseScrollDown = nil

---@type FKey
EKeys.MouseWheelAxis = nil

---@type FKey
EKeys.LeftMouseButton = nil

---@type FKey
EKeys.RightMouseButton = nil

---@type FKey
EKeys.MiddleMouseButton = nil

---@type FKey
EKeys.ThumbMouseButton = nil

---@type FKey
EKeys.ThumbMouseButton2 = nil

---@type FKey
EKeys.BackSpace = nil

---@type FKey
EKeys.Tab = nil

---@type FKey
EKeys.Enter = nil

---@type FKey
EKeys.Pause = nil

---@type FKey
EKeys.CapsLock = nil

---@type FKey
EKeys.Escape = nil

---@type FKey
EKeys.SpaceBar = nil

---@type FKey
EKeys.PageUp = nil

---@type FKey
EKeys.PageDown = nil

---@type FKey
EKeys.End = nil

---@type FKey
EKeys.Home = nil

---@type FKey
EKeys.Left = nil

---@type FKey
EKeys.Up = nil

---@type FKey
EKeys.Right = nil

---@type FKey
EKeys.Down = nil

---@type FKey
EKeys.Insert = nil

---@type FKey
EKeys.Delete = nil

---@type FKey
EKeys.Zero = nil

---@type FKey
EKeys.One = nil

---@type FKey
EKeys.Two = nil

---@type FKey
EKeys.Three = nil

---@type FKey
EKeys.Four = nil

---@type FKey
EKeys.Five = nil

---@type FKey
EKeys.Six = nil

---@type FKey
EKeys.Seven = nil

---@type FKey
EKeys.Eight = nil

---@type FKey
EKeys.Nine = nil

---@type FKey
EKeys.A = nil

---@type FKey
EKeys.B = nil

---@type FKey
EKeys.C = nil

---@type FKey
EKeys.D = nil

---@type FKey
EKeys.E = nil

---@type FKey
EKeys.F = nil

---@type FKey
EKeys.G = nil

---@type FKey
EKeys.H = nil

---@type FKey
EKeys.I = nil

---@type FKey
EKeys.J = nil

---@type FKey
EKeys.K = nil

---@type FKey
EKeys.L = nil

---@type FKey
EKeys.M = nil

---@type FKey
EKeys.N = nil

---@type FKey
EKeys.O = nil

---@type FKey
EKeys.P = nil

---@type FKey
EKeys.Q = nil

---@type FKey
EKeys.R = nil

---@type FKey
EKeys.S = nil

---@type FKey
EKeys.T = nil

---@type FKey
EKeys.U = nil

---@type FKey
EKeys.V = nil

---@type FKey
EKeys.W = nil

---@type FKey
EKeys.X = nil

---@type FKey
EKeys.Y = nil

---@type FKey
EKeys.Z = nil

---@type FKey
EKeys.NumPadZero = nil

---@type FKey
EKeys.NumPadOne = nil

---@type FKey
EKeys.NumPadTwo = nil

---@type FKey
EKeys.NumPadThree = nil

---@type FKey
EKeys.NumPadFour = nil

---@type FKey
EKeys.NumPadFive = nil

---@type FKey
EKeys.NumPadSix = nil

---@type FKey
EKeys.NumPadSeven = nil

---@type FKey
EKeys.NumPadEight = nil

---@type FKey
EKeys.NumPadNine = nil

---@type FKey
EKeys.Multiply = nil

---@type FKey
EKeys.Add = nil

---@type FKey
EKeys.Subtract = nil

---@type FKey
EKeys.Decimal = nil

---@type FKey
EKeys.Divide = nil

---@type FKey
EKeys.F1 = nil

---@type FKey
EKeys.F2 = nil

---@type FKey
EKeys.F3 = nil

---@type FKey
EKeys.F4 = nil

---@type FKey
EKeys.F5 = nil

---@type FKey
EKeys.F6 = nil

---@type FKey
EKeys.F7 = nil

---@type FKey
EKeys.F8 = nil

---@type FKey
EKeys.F9 = nil

---@type FKey
EKeys.F10 = nil

---@type FKey
EKeys.F11 = nil

---@type FKey
EKeys.F12 = nil

---@type FKey
EKeys.NumLock = nil

---@type FKey
EKeys.ScrollLock = nil

---@type FKey
EKeys.LeftShift = nil

---@type FKey
EKeys.RightShift = nil

---@type FKey
EKeys.LeftControl = nil

---@type FKey
EKeys.RightControl = nil

---@type FKey
EKeys.LeftAlt = nil

---@type FKey
EKeys.RightAlt = nil

---@type FKey
EKeys.LeftCommand = nil

---@type FKey
EKeys.RightCommand = nil

---@type FKey
EKeys.Semicolon = nil

---@type FKey
EKeys.Equals = nil

---@type FKey
EKeys.Comma = nil

---@type FKey
EKeys.Underscore = nil

---@type FKey
EKeys.Hyphen = nil

---@type FKey
EKeys.Period = nil

---@type FKey
EKeys.Slash = nil

---@type FKey
EKeys.Tilde = nil

---@type FKey
EKeys.LeftBracket = nil

---@type FKey
EKeys.Backslash = nil

---@type FKey
EKeys.RightBracket = nil

---@type FKey
EKeys.Apostrophe = nil

---@type FKey
EKeys.Ampersand = nil

---@type FKey
EKeys.Asterix = nil

---@type FKey
EKeys.Caret = nil

---@type FKey
EKeys.Colon = nil

---@type FKey
EKeys.Dollar = nil

---@type FKey
EKeys.Exclamation = nil

---@type FKey
EKeys.LeftParantheses = nil

---@type FKey
EKeys.RightParantheses = nil

---@type FKey
EKeys.Quote = nil

---@type FKey
EKeys.A_AccentGrave = nil

---@type FKey
EKeys.E_AccentGrave = nil

---@type FKey
EKeys.E_AccentAigu = nil

---@type FKey
EKeys.C_Cedille = nil

---@type FKey
EKeys.Section = nil

---@type FKey
EKeys.Invalid = nil

---The settings a spawn can be given, gathered into one value for SpawnActorEx. Every field may be left as it is.
---@class FActorSpawnParameters
---@field public Name string @Name to give the spawned actor. Left as None, a name of the form [Class]_[Number] is generated.
---@field public Template AActor @Actor to copy the property values of into the spawned actor. Left unset, the class default object is copied instead.
---@field public Owner AActor @The actor that spawned this one. May be left unset.
---@field public Instigator APawn @The pawn answerable for damage the spawned actor does. May be left unset.
---@field public OverrideLevel ULevel @Level to spawn into, which becomes the actor's outer. Left unset, the owner's level is used, and the persistent level when there is no owner.
---@field public OverrideParentComponent UChildActorComponent @The child actor component the spawned actor belongs to, for an actor spawned as another actor's child actor. Left unset for an ordinary spawn.
---@field public SpawnCollisionHandlingOverride ESpawnActorCollisionHandlingMethod @What to do when the actor would be spawned inside something. Undefined leaves the decision to the actor's own setting.
---@field public bNoFail boolean @Whether to spawn anyway in the cases that would otherwise refuse: a class marked static, and a template whose class is not the class being spawned.
---@field public bDeferConstruction boolean @Whether to leave the construction script unrun, for a caller that wants to write properties before it runs. Only applies to an actor spawned from a Blueprint.
---@field public bAllowDuringConstructionScript boolean @Governs whether a spawn is refused while a construction script is running. Which way round the test goes is not stated here: the engine's comment on the field and the field's own name disagree, and nothing in this project spawns an actor from script during a construction script.
FActorSpawnParameters = {}

---Whether this actor is being spawned on a client because the server replicated it. Set by the networking code, never by script.
---@return boolean
function FActorSpawnParameters:IsRemoteOwned() end

---A reference to an asset by path rather than by pointer. The asset does not have to be loaded for the
---reference to name it: Get is nil until something loads it, and LoadSynchronous loads it there and then.
---This is what a property declared as TSoftObjectPtr or TSoftClassPtr arrives as.
---@class FSoftObjectPtr
FSoftObjectPtr = {}

---Whether the asset is loaded and reachable through this reference.
---@return boolean
function FSoftObjectPtr:IsValid() end

---Whether this reference names nothing at all, which is not the same as naming an asset that is not loaded.
---@return boolean
function FSoftObjectPtr:IsNull() end

---Whether this reference names an asset that is not loaded yet.
---@return boolean
function FSoftObjectPtr:IsPending() end

---Makes this reference name nothing.
function FSoftObjectPtr:Reset() end

---Points this reference at an object, recording the path of that object.
---@param Object UObject 
function FSoftObjectPtr:Set(Object) end

---The name of the asset alone, without its path.
---@return string
function FSoftObjectPtr:GetAssetName() end

---The package path of the asset, without the asset name.
---@return string
function FSoftObjectPtr:GetLongPackageName() end

---The object, or nil while it is not loaded. Loads nothing.
---@return UObject
function FSoftObjectPtr:Get() end

---The object, loading it first and waiting for it if it is not loaded yet.
---@return UObject
function FSoftObjectPtr:LoadSynchronous() end

---A reference that does not keep the object alive. Get is nil once the object has been destroyed, where an
---ordinary reference would still name freed memory. The cheaper of the two reference types to resolve.
---@class FWeakObjectPtr
FWeakObjectPtr = {}

---Makes this reference name nothing.
function FWeakObjectPtr:Reset() end

---Points this reference at an object.
---@param Object UObject 
function FWeakObjectPtr:Set(Object) end

---The object, or nil once it has been destroyed.
---@return UObject
function FWeakObjectPtr:Get() end

---Whether the object is still alive.
---@return boolean
function FWeakObjectPtr:IsValid() end

---Multicast delegate. Holds any number of listeners.
---Reached through a field of a live object: a delegate obtained from a function that returns a
---struct is part of a copy, and a listener attached to it never fires.
---A callback must not take a first parameter named 'self', which also rules out defining it with
---a colon.
---Every method here refuses to run once the object owning the delegate has been destroyed.
---@class MulticastDelegate
MulticastDelegate = {}

---Add a listener. Takes the callback alone; the upstream (Object, Function) form is rejected.
---Adding the same function twice from the same script produces one listener, not two.
---@param Function function @callback
---@return MulticastDelegateHandle
function MulticastDelegate:Add(Function) end

---Remove a specific listener. The function reference must match the one passed to Add.
---@param Function function @callback (must be the same reference passed to Add)
---@return integer @number of removed listeners
function MulticastDelegate:Remove(Function) end

---Broadcast: invoke all listeners with the given arguments.
---Variable argument list (look for target delegate signature).
---@param ... any
function MulticastDelegate:Broadcast(...) end

---Returns true if there is at least one listener (Lua or native).
---@return boolean
function MulticastDelegate:IsBound() end

---Clear the delegate: every listener goes, whichever script, C++ or Blueprint created it, and
---nothing is returned. The same delegate carries listeners belonging to the game and to other mods,
---so clearing it disables logic that has nothing to do with the calling script. Prefer the handle
---returned by Add, Remove, or the module-scoped methods on the script table.
function MulticastDelegate:RemoveAll() end

---Remove every script-created listener on this delegate, whichever script created it, leaving
---C++ and Blueprint listeners attached. A development tool for clearing script listeners before
---testing something, rather than everyday practice.
---@return integer @number of removed listeners
function MulticastDelegate:RemoveLuaListeners() end

---Add a listener. Takes the callback alone; the upstream (Object, Function) form is rejected.
---Adding the same function twice from the same script produces one listener, not two.
---@param Function function @callback
---@return MulticastDelegateHandle
function MulticastDelegate:Add(Function) end

---Remove a specific listener. The function reference must match the one passed to Add.
---@param Function function @callback (must be the same reference passed to Add)
---@return integer @number of removed listeners
function MulticastDelegate:Remove(Function) end

---Broadcast: invoke all listeners with the given arguments.
---Variable argument list (look for target delegate signature).
---@param ... any
function MulticastDelegate:Broadcast(...) end

---Returns true if there is at least one listener (Lua or native).
---@return boolean
function MulticastDelegate:IsBound() end

---A dynamic array whose elements all have the same type, fixed when the array is created.
---Indices start at 0, as in C++. Reading one that is out of range warns and hands back nil rather than raising.
---Assigning an array to a second variable gives that variable the same array, not a copy: use Copy for an
---independent one.
---A struct or container you read from an object's field, or receive as an argument of an event, is a live view into that memory, not a copy. It stays usable only while its source lives: the object, or the event call. To keep it longer, store `V:Copy()`.
---Do not add to or remove from a container while you hold one of its elements; read the element again afterwards. Elements of a TSet and keys of a TMap cannot be changed in place: Remove it, change a copy, Add the copy.
---'pairs' walks the elements; 'ipairs' does not work.
---@class TArray
---@overload fun(ElementType: any): TArray @Creates an empty array of the given element type.
TArray = {}

---@return integer
function TArray:Num() end

---Adds an item to the end of the array.
---@param NewItem any
---@return integer @Index of the added item.
function TArray:Add(NewItem) end

---Adds an item to the end of the array unless it is already present.
---@param NewItem any
---@return integer @Index of the added item, or of the equal item already present.
function TArray:AddUnique(NewItem) end

---Index of the first item equal to the given one.
---@param ItemToFind any
---@return integer|nil @The index it was found at, or nil.
function TArray:Find(ItemToFind) end

---Inserts an item at the given index, moving the rest along. One past the last index appends.
---@param NewItem any
---@param Index integer
function TArray:Insert(NewItem, Index) end

---Removes the item at the given index. RemoveItem removes by value instead.
---@param IndexToRemove integer
function TArray:Remove(IndexToRemove) end

---Removes every item equal to the given one.
---@param Item any
---@return boolean @True when at least one item was removed.
function TArray:RemoveItem(Item) end

function TArray:Clear() end

---Makes room for the given number of items without adding any, so Num is unchanged.
---@param Size integer
---@return boolean
function TArray:Reserve(Size) end

---Grows or shrinks the array to the given size. Growing adds default constructed items.
---@param Size integer
function TArray:Resize(Size) end

---Address of the item at the given index. For passing to a C++ API that expects one.
---@param Index integer
---@return lightuserdata
function TArray:GetData(Index) end

---A copy of the item at the given index. Writing into the copy leaves the array as it is; use Set or GetRef for that.
---@param Index integer
---@return any
function TArray:Get(Index) end

---A reference to the item at the given index. Writing into it writes into the array.
---@param Index integer
---@return any
function TArray:GetRef(Index) end

---Assigns an item to the given index.
---@param Index integer
---@param Item any
function TArray:Set(Index, Item) end

---Exchanges the items at two indices. Two equal indices leave the array as it is.
---@param FirstIndex integer
---@param SecondIndex integer
function TArray:Swap(FirstIndex, SecondIndex) end

---Puts the items in a random order.
function TArray:Shuffle() end

---The index of the last item, or -1 when the array is empty.
---@return integer
function TArray:LastIndex() end

---@param IndexToTest integer
---@return boolean
function TArray:IsValidIndex(IndexToTest) end

---@param ItemToFind any
---@return boolean
function TArray:Contains(ItemToFind) end

---Adds every item of another array to the end of this one.
---@param OtherArray TArray @An array of another element type is an error.
function TArray:Append(OtherArray) end

---A new array holding the same items. The two are independent from then on.
---@return TArray
function TArray:Copy() end

---Replaces every item of this array with the items of another one.
---@param OtherArray TArray @An array of another element type is an error.
---@return TArray @This array.
function TArray:CopyFrom(OtherArray) end

---A copy of the array as a Lua table, indexed from one. Changing the table leaves the array as it is.
---@return table
function TArray:ToTable() end

---An association from keys to values, with the key and value types fixed when the map is created.
---Assigning a map to a second variable gives that variable the same map, not a copy: use Copy for an
---independent one.
---A struct or container you read from an object's field, or receive as an argument of an event, is a live view into that memory, not a copy. It stays usable only while its source lives: the object, or the event call. To keep it longer, store `V:Copy()`.
---Do not add to or remove from a container while you hold one of its elements; read the element again afterwards. Elements of a TSet and keys of a TMap cannot be changed in place: Remove it, change a copy, Add the copy.
---'pairs' walks the entries; 'ipairs' does not work.
---@class TMap
---@overload fun(KeyType: any, ValueType: any): TMap @Creates an empty map of the given key and value types.
TMap = {}

---@return integer
function TMap:Num() end

---Associates a value with a key, replacing whatever the key held before.
---@param Key any
---@param Value any
function TMap:Add(Key, Value) end

---Removes a key and the value it holds.
---@param Key any
---@return boolean @True when the key was there to remove.
function TMap:Remove(Key) end

---A copy of the value a key holds, or nil. Writing into the copy leaves the map as it is; use Add or FindRef for that.
---@param Key any
---@return any
function TMap:Find(Key) end

---A reference to the value a key holds. Writing into it writes into the map.
---@param Key any
---@return any
function TMap:FindRef(Key) end

function TMap:Clear() end

---A new map holding the same entries. The two are independent from then on.
---@return TMap
function TMap:Copy() end

---Replaces every entry of this map with the entries of another one.
---@param OtherMap TMap @A map of other key or value types is an error.
---@return TMap @This map.
function TMap:CopyFrom(OtherMap) end

---A new array of the keys, in no particular order.
---@return TArray
function TMap:Keys() end

---A new array of the values, in no particular order.
---@return TArray
function TMap:Values() end

---A copy of the map as a Lua table. Changing the table leaves the map as it is.
---@return table
function TMap:ToTable() end

---An unordered collection of unique elements, whose type is fixed when the set is created.
---Assigning a set to a second variable gives that variable the same set, not a copy: use Copy for an
---independent one.
---A struct or container you read from an object's field, or receive as an argument of an event, is a live view into that memory, not a copy. It stays usable only while its source lives: the object, or the event call. To keep it longer, store `V:Copy()`.
---Do not add to or remove from a container while you hold one of its elements; read the element again afterwards. Elements of a TSet and keys of a TMap cannot be changed in place: Remove it, change a copy, Add the copy.
---'pairs' walks the elements; 'ipairs' does not work.
---@class TSet
---@overload fun(ElementType: any): TSet @Creates an empty set of the given element type.
TSet = {}

---@return integer
function TSet:Num() end

---Adds an element, doing nothing when an equal one is already present.
---@param NewItem any
function TSet:Add(NewItem) end

---Removes an element.
---@param Item any
---@return boolean @True when an equal element was there to remove.
function TSet:Remove(Item) end

---@param ItemToFind any
---@return boolean
function TSet:Contains(ItemToFind) end

function TSet:Clear() end

---A new set holding the same elements. The two are independent from then on.
---@return TSet
function TSet:Copy() end

---Replaces every element of this set with the elements of another one.
---@param OtherSet TSet @A set of another element type is an error.
---@return TSet @This set.
function TSet:CopyFrom(OtherSet) end

---A new array holding copies of the elements.
---@return TArray
function TSet:ToArray() end

---A copy of the set as a Lua table, indexed from one. Changing the table leaves the set as it is.
---@return table
function TSet:ToTable() end

---The table of a mod's main.lua, declared with MainModule instead of Module. It behaves like a Module table,
---except that a main module cannot unload or reload itself: it has no Unload or Reload, and those names stay
---reserved. It loads and unloads with the enabled mods. MainModule anywhere but a mod's main.lua is an error, and
---so is Module in a mod's main.lua.
---Every function of a main module, hooks included, is defined with a dot, and the engine methods are called
---with a dot.
---@class MainModule
---@field [ScriptField] any
local MainModuleHooks = {}

---Runs once while the mods load, in mod order, right before OnLoad. The only place where AddWorldObjectScript,
---AddAssetScript, AddWidgetScript and their Remove counterparts may be called; no content exists yet. An error in
---it fails the load of main.lua, as an error in OnLoad does.
function MainModuleHooks.SetupContent() end

---Runs once, right after main.lua has been loaded, before any content exists. Add listeners here; do not
---create widgets or load assets.
function MainModuleHooks.OnLoad() end

---Runs once per frame while ticking is enabled. Ticking is off until SetTickEnabled(true).
---@param DeltaTime number @seconds since the previous frame
function MainModuleHooks.OnTick(DeltaTime) end

---Runs once, when the mod is unloaded with the enabled mods, and when the game session ends, when the world
---may already be gone. Listeners, timers and the tick are still registered while it runs and are removed
---right after; anything it subscribes or schedules itself never runs.
function MainModuleHooks.OnUnload() end

---Runs once every mod and all content have loaded, before the player enters a world.
function MainModuleHooks.OnEnabledModsLoaded() end

---Runs each time the player enters a world, the Gameplay map or the Main Menu: once the world has started
---and the mods have loaded, right after its HUD is created, in the order the modules loaded. A module that loads
---while the player is in the world runs it right after OnLoad. An error in it stops only that call; the module stays loaded.
---@param WorldType EGameWorldType
function MainModuleHooks.OnEnterWorld(WorldType) end

---Runs each time the player is about to leave the world, while its objects and its HUD still exist, in the
---reverse order. A module that entered and unloads before that runs it right before OnUnload.
---@param WorldType EGameWorldType
function MainModuleHooks.OnPreLeaveWorld(WorldType) end

---Runs before the enabled mods unload, while all content still exists.
function MainModuleHooks.OnPreEnabledModsUnload() end

---Enable or disable OnTick. Works anywhere, including the top-level code and OnLoad. Enabling a
---main module that has no OnTick does nothing.
---@param bEnabled boolean
function MainModuleHooks.SetTickEnabled(bEnabled) end

---Returns the env of this mod.
---@return UScriptEnv
function MainModuleHooks.GetEnv() end

---Remove every listener this main module added, on every delegate. Listeners added by other scripts are
---left alone.
---@return integer @number of removed listeners
function MainModuleHooks.RemoveModuleListeners() end

---Remove every listener this main module added to one delegate. Passing nil is an error; it never means
---"remove everything".
---@param Delegate MulticastDelegate|Delegate
---@return integer @number of removed listeners
function MainModuleHooks.RemoveModuleListenersFrom(Delegate) end

---Returns the persistent table of a mod's main.lua, with the fields of Fields copied into it.
---@param Fields table
---@return MainModule
function MainModule(Fields) end

---Any field a script adds to its own table: a hook, a function or a value.
---@alias ScriptField string

---The hooks a module file may define and the methods Module installs on its table.
---Every function of a module, hooks included, is defined with a dot, and the engine methods are
---called with a dot.
---A hook defined with a colon, or with a first parameter named self, makes the load fail; an engine
---method called with a colon raises an error.
---Unload, Reload, SetTickEnabled, GetEnv, RemoveModuleListeners and RemoveModuleListenersFrom are
---installed by Module. A script that defines a field of any of these six names, in the table
---passed to Module or anywhere in the file, is refused, with the error naming the field.
---@class Module
---@field [ScriptField] any
local ModuleHooks = {}

---Runs once, right after the file has been loaded; require returns only after it has finished. An
---error in it unloads the module, running OnUnload, and makes the require fail.
function ModuleHooks.OnLoad() end

---Runs once per frame while ticking is enabled. Ticking is off until SetTickEnabled(true).
---@param DeltaTime number @seconds since the previous frame
function ModuleHooks.OnTick(DeltaTime) end

---Runs once, the moment the module is unloaded: from Unload, from Reload before the new version
---loads, when its mod is unloaded, and when the game session ends, when the world may already be
---gone. Listeners, timers and the tick are still registered while it runs and are removed right
---after; anything it subscribes or schedules itself never runs.
function ModuleHooks.OnUnload() end

---Runs each time the player enters a world, the Gameplay map or the Main Menu: once the world has started
---and the mods have loaded, right after its HUD is created, in the order the modules loaded. A module that loads
---while the player is in the world runs it right after OnLoad. An error in it stops only that call; the module stays loaded.
---@param WorldType EGameWorldType
function ModuleHooks.OnEnterWorld(WorldType) end

---Runs each time the player is about to leave the world, while its objects and its HUD still exist, in the
---reverse order. A module that entered and unloads before that runs it right before OnUnload.
---@param WorldType EGameWorldType
function ModuleHooks.OnPreLeaveWorld(WorldType) end

---Unload this module. OnUnload runs before this returns, then the table is emptied: any read,
---write or method call on it raises an error naming this module until it is loaded again.
---@return boolean @whether the module was unloaded
function ModuleHooks.Unload() end

---Unload this module and load its file again into the same table, so code holding the table runs
---the new version. A file that fails to compile leaves the current version loaded; one that fails
---while loading leaves the module unloaded. Modules that use this one are not reloaded.
---@return boolean @whether the new version is loaded: false when the file failed to compile or load
function ModuleHooks.Reload() end

---Enable or disable OnTick. Works anywhere, including the top-level code and OnLoad. Enabling a
---module that has no OnTick does nothing.
---@param bEnabled boolean
function ModuleHooks.SetTickEnabled(bEnabled) end

---Returns the env this module belongs to: Game, Dev or its mod.
---@return UScriptEnv
function ModuleHooks.GetEnv() end

---Remove every listener this module added, on every delegate. Listeners added by other scripts are
---left alone.
---@return integer @number of removed listeners
function ModuleHooks.RemoveModuleListeners() end

---Remove every listener this module added to one delegate. Passing nil is an error; it never means
---"remove everything".
---@param Delegate MulticastDelegate|Delegate
---@return integer @number of removed listeners
function ModuleHooks.RemoveModuleListenersFrom(Delegate) end

---Returns this file's persistent module table, with the fields of Fields copied into it.
---@generic T
---@param Fields T
---@return T
function Module(Fields) end

---The value MulticastDelegate:Add returns. Its only job is to remove the one listener that the Add
---call created. Removing twice, or removing after the listener was taken back some other way, does
---nothing and raises no error.
---Single-cast delegates do not produce one.
---@class MulticastDelegateHandle
local MulticastDelegateHandle = {}

---Remove the listener this handle came from.
function MulticastDelegateHandle:Remove() end

---What every struct can do. Not a type you create.
---Assigning a struct to a second variable gives that variable the same object, not a copy: after 'local B = A', writing to B.X changes A.X as well. Use Copy when an independent value is wanted.
---A struct or container you read from an object's field, or receive as an argument of an event, is a live view into that memory, not a copy. It stays usable only while its source lives: the object, or the event call. To keep it longer, store `V:Copy()`.
---@class Struct
local Struct = {}

---An independent copy. Writing to it leaves this struct as it is.
---@generic T
---@param self T
---@return T
function Struct:Copy() end

---Replaces the contents of this struct with another's and returns this struct, without creating a new object. The two are independent afterwards.
---@generic T
---@param self T
---@param Other T
---@return T
function Struct:CopyFrom(Other) end

---What SetTimer and Routine hand back. Not the engine's FTimerHandle.
---Cancelling twice, or cancelling something that has already fired or went with the module that
---created it, does nothing and raises no error.
---@class TimerHandle
local TimerHandle = {}

---Stop the timer or routine this handle came from.
function TimerHandle:Cancel() end

---Whether the timer or routine this handle came from is still scheduled.
---@return boolean
function TimerHandle:IsPending() end

---A reference by path to the class of T. In Lua this is an ordinary FSoftObjectPtr; the type parameter records what the class is.
---@class TSoftClassPtr<T> : FSoftObjectPtr

---A reference to an asset of type T by path. In Lua this is an ordinary FSoftObjectPtr; the type parameter records what the asset is.
---@class TSoftObjectPtr<T> : FSoftObjectPtr

---A UClass restricted to subclasses of T. In Lua this is an ordinary UClass; the type parameter records what the API will accept.
---@class TSubclassOf<T> : UClass

---A reference to a T that does not keep it alive. In Lua the reference is already resolved: a property declared this way hands back the object itself, or nil once it has been destroyed.
---@class TWeakObjectPtr<T> : UObject

---Add bitmask flags to a flag value
---@param Flags integer 
---@param FlagsToAdd integer 
---@return integer
function AddFlags(Flags, FlagsToAdd) end

---Get the debug data of an object as text, for printing or logging. Works on objects that implement IDebugInterface, such as ULuaSubsystem.Get() or ULuaSubsystem.Get():FindEnvByName("Game"); for any other object it logs a warning and returns an empty string
---@param Object UObject 
---@return string @the debug data, or an empty string
function DebugObject(Object) end

---Get Asset Manager singleton (an object used to handle runtime asset loading and management)
---@return UGAssetManager
function GetAssetManager() end

---Get the Game Instance: the object that lives for the whole session, across maps. Its OnEnterWorld and OnPreLeaveWorld fire as the player enters and leaves a world
---@return UGGameInstance
function GetGameInstance() end

---Get in-game Game Mode (use inside the Gameplay map)
---@return AGGameMode
function GetGameMode() end

---Get Game Options singleton (player-set option values)
---@return UGameOptions
function GetGameOptions() end

---Get the Game World. It exists in the main menu too
---@return UGameWorld
function GetGameWorld() end

---Get in-menu Game Mode (use inside MainMenu map)
---@return AGMenuGameMode
function GetMenuGameMode() end

---Get in-menu Player Controller (use inside MainMenu map)
---@return AGMenuPlayerController
function GetMenuPlayerController() end

---Get in-menu Player Pawn (use inside MainMenu map)
---@return AGMenuPlayerPawn
function GetMenuPlayerPawn() end

---Get the Mod Manager singleton (the installed mods and the enabled mods list)
---@return UModManager
function GetModManager() end

---Get in-game Player Controller (use inside the Gameplay map)
---@return AGPlayerController
function GetPlayerController() end

---Get in-game player pawn (use inside the Gameplay map)
---@return AGPlayerPawn
function GetPlayerPawn() end

---Get Unreal Engine World object
---@return UWorld
function GetWorld() end

---Check whether every tested bitmask flag is set
---@param Flags integer 
---@param TestFlags integer 
---@return boolean
function HasAllFlags(Flags, TestFlags) end

---Check whether at least one tested bitmask flag is set
---@param Flags integer 
---@param TestFlags integer 
---@return boolean
function HasAnyFlags(Flags, TestFlags) end

---Log an error message to the game log
---@param Msg string 
function LogError(Msg) end

---Log an info (note) message to the game log
---@param Msg string 
function LogInfo(Msg) end

---Log a warning message to the game log
---@param Msg string 
function LogWarn(Msg) end

---Remove bitmask flags from a flag value
---@param Flags integer 
---@param FlagsToRemove integer 
---@return integer
function RemoveFlags(Flags, FlagsToRemove) end

---Adds the asset script at Path to the assets Key stands for: every asset whose class is Key or derives from it, the asset Key and the assets inheriting from it, or, when Key is the require path of a script, every asset that runs that script, with Path placed right after it. Only valid inside SetupContent of a mod's main.lua; anywhere else it raises an error.
---In an asset's chain the asset's own scripts come first, then scripts added by class, from UGAssetBase down to the asset's class, then scripts added by asset, from the parent asset to the child; right after each script come the scripts added to its path. Scripts added to one key keep the order of the mods.
---Once every mod has loaded, a path that no loaded env owns, or whose file does not exist, is skipped, and so is a class path that names no asset of the game.
---@param Key UGAssetBase|FPrimaryAssetId|string @A class such as UOptionData, the path of a Blueprint class, the id of an asset, or the require path of an asset script.
---@param Path string @The require path of an asset script file.
function AddAssetScript(Key, Path) end

---Adds an asset of the mod, with no data of its own: it starts as a copy of its parent, or as an empty
---asset of its type without one. Only inside SetupContent of a mod's main.lua. Fill its data when it loads,
---with UGAssetLib.BindEventOnAssetEditAllowed. An id that is already taken, a type without assets, and a
---parent of another type are errors. A parent that no enabled mod and not the game adds removes the asset
---once every mod has loaded. The asset goes away when the mod is unloaded.
---@param Type string @the asset type, such as "OptionData"
---@param Name string @the asset name, unique within its type
---@param ParentAssetId? FPrimaryAssetId @the asset this one inherits its data and class from
---@return FPrimaryAssetId @the id of the new asset
function AddVAsset(Type, Name, ParentAssetId) end

---Adds the widget script at Path to the widgets Key stands for: every widget whose class is Key or derives from it, or, when Key is the require path of a script, every widget that runs that script, with Path placed right after it. Only valid inside SetupContent of a mod's main.lua; anywhere else it raises an error.
---In a widget's chain the scripts its class lists come first, then scripts added by class, from UGUserWidget down to the widget's class, then the scripts given to that one widget when it was created; right after each script come the scripts added to its path. Scripts added to one key keep the order of the mods. It does not matter what creates the widget.
---Once every mod has loaded, a path that no loaded env owns, or whose file does not exist, is skipped, and so is a class path that names no asset of the game.
---@param Key UGUserWidget|string @A class such as UGWindow, the path of a Blueprint class such as "/Game/UI/WBP_Inventory.WBP_Inventory_C", or the require path of a widget script.
---@param Path string @The require path of a widget script file.
function AddWidgetScript(Key, Path) end

---Adds the object script at Path to the world objects Key stands for: every object whose class is Key or derives from it, every object of the asset Key and of the assets inheriting from it, or, when Key is the require path of a script, every object that runs that script, with Path placed right after it. Only valid inside SetupContent of a mod's main.lua; anywhere else it raises an error.
---In an object's chain the asset's own scripts come first, then scripts added by class, from UWorldObject down to the object's class, then scripts added by asset, from the parent asset to the child, then the scripts given to that one object when it was created; right after each script come the scripts added to its path. Scripts added to one key keep the order of the mods.
---Once every mod has loaded, a path that no loaded env owns, or whose file does not exist, is skipped, and so is a class path that names no asset of the game.
---@param Key UWorldObject|FPrimaryAssetId|string @A class such as URenderComponent, the path of a Blueprint class such as "/Game/Objects/BP_Tree.BP_Tree_C", the id of an asset, or the require path of an object script.
---@param Path string @The require path of an object script file.
function AddWorldObjectScript(Key, Path) end

---Returns the current enabled mods phase; scripts may create content only while it is Running.
---@return EEnabledModsPhase
function GetEnabledModsPhase() end

---Returns the env of that name: "Game" or the id of a mod that IsModEnabled reports.
---Returns nil for any other name. The name is case-sensitive.
---@param Name string
---@return UScriptEnv|nil
function GetEnvByName(Name) end

---Returns the kind of the world the player is in: Gameplay for the Gameplay map, MainMenu for the Main Menu.
---Returns nil, without writing to the log, before the player enters a world and after the player leaves it,
---which is where the top-level code and OnLoad of a module run.
---@return EGameWorldType|nil
function GetGameWorldType() end

---Returns the require path of a module table, in lower case, whether the module is loaded or not.
---A table that is not a module table is an error.
---@param Module Module
---@return string
function GetModulePath(Module) end

---Returns true if the mod is installed and in the mod list the player applied, whether or not its
---scripts loaded. The answer is the same from the first script of that list to the last.
---@param ModId string
---@return boolean
function IsModEnabled(ModId) end

---Returns true once the main.lua of the mod has fully run: its top level, SetupContent and OnLoad.
---Mods load in list order, so while the mods load it is true only for mods earlier in the list,
---and never for the mod that asks. False for a mod whose main.lua failed, and after its scripts unload.
---@param ModId string
---@return boolean
function IsModLoaded(ModId) end

---Returns true if the module is currently loaded. Takes its require path or its table, which keeps
---answering after the module is unloaded. A table that is not a module table is an error.
---@param PathOrModule string|Module
---@return boolean
function IsModuleLoaded(PathOrModule) end

---Add or find a manual reference to a UObject, preventing Unreal from garbage collecting it.
---Keep the returned proxy. Discarding it makes the call close to useless: the proxy becomes
---unreachable immediately and the pin lasts only until the next Lua collection. The failure is
---silent.
---Storing the proxy on the script's table ties its lifetime to the script's, but release still
---waits for a collection rather than happening at unload. A proxy that reaches _G, or is handed to
---another script, outlives its creator entirely and is only released by UnrefObject.
---Delegate listeners do not work this way: they are removed deterministically when a script
---unloads, with no collection involved.
---@param Object UObject
---@return userdata @Proxy holding the reference. The reference is released when Lua collects the proxy.
function RefObject(Object) end

---Unloads a module by require path and loads its file again into the same table, so code holding
---the table runs the new version. The old version's OnUnload runs first. A file that fails to
---compile leaves the old version loaded; a file that fails while loading leaves the module unloaded.
---Modules that use this one are not reloaded. Does nothing if the path is a Plain Script, is not
---currently loaded, or is a mod's main.lua.
---@param path string
---@return boolean @whether the new version is loaded: false when nothing was reloaded or the new version failed to compile or load
function ReloadModule(path) end

---Removes the asset script at Path from the assets Key stands for, whether the asset lists it or a mod added it, and whatever the order of the mods. With the require path of a script as Key, only its entry added to that path is removed. Only valid inside SetupContent of a mod's main.lua; anywhere else it raises an error.
---Removing a script whose mod is not enabled does nothing.
---@param Key UGAssetBase|FPrimaryAssetId|string @The same keys as AddAssetScript.
---@param Path string @The require path of an asset script file.
function RemoveAssetScript(Key, Path) end

---Removes the widget script at Path from the widgets Key stands for. With a class as Key it is removed whether the class lists it or a mod added it; with the require path of a script as Key, only its entry added to that path is removed. The order of the mods does not matter. Only valid inside SetupContent of a mod's main.lua; anywhere else it raises an error.
---Removing a script whose mod is not enabled does nothing.
---@param Key UGUserWidget|string @The same keys as AddWidgetScript.
---@param Path string @The require path of a widget script file.
function RemoveWidgetScript(Key, Path) end

---Removes the object script at Path from the world objects Key stands for, whether their asset lists it or a mod added it, and whatever the order of the mods. With the require path of a script as Key, only its entry added to that path is removed. Only valid inside SetupContent of a mod's main.lua; anywhere else it raises an error.
---Removing a script whose mod is not enabled does nothing.
---@param Key UWorldObject|FPrimaryAssetId|string @The same keys as AddWorldObjectScript.
---@param Path string @The require path of an object script file.
function RemoveWorldObjectScript(Key, Path) end

---Runs a function on a coroutine that can pause itself with Wait.
---The body starts before this call returns, so everything ahead of its first Wait has already run by
---the time the handle arrives.
---The routine belongs to the module the body was defined in and goes with it: a script that unloads
---or reloads leaves none of its routines running.
---@param Function function
---@return TimerHandle
function Routine(Function) end

---Calls a function once the delay has passed, and again every delay while it loops.
---The timer belongs to the module the callback was defined in and goes with it: a script that
---unloads or reloads leaves none of its timers running.
---@param Seconds number @Delay before the call, and the interval between calls while looping. A negative number is an error.
---@param Function function
---@param Looping? boolean @Repeats until cancelled. Anything that is neither a boolean nor nothing is an error.
---@return TimerHandle
function SetTimer(Seconds, Function, Looping) end

---Displays a system message. Resolves FEText at the call site with Text:Get(...). By default also logs the text with the calling Lua file and line; this never auto-opens the log, even for Warning or Error when auto-open is enabled. Messages wait for the HUD and loading screen. Fail is an expected action failure; Error is a technical error.
---@param Type ESystemMessageType @Note, Success, Warning, Fail or Error.
---@param Text string @Already translated and formatted text.
---@param bWriteToLog? boolean @Defaults to true. False displays the message without writing to the log.
function SystemMessage(Type, Text, bWriteToLog) end

---Unloads a module by require path. Its OnUnload runs before this returns; afterwards any read,
---write or method call on the module's table raises an error naming it, until it is loaded again.
---Does nothing if the path is a Plain Script, is not currently loaded, or is a mod's main.lua.
---@param path string
---@return boolean @whether the module was unloaded
function UnloadModule(path) end

---Force remove every manual reference to a UObject, whatever proxies still exist.
---@param Object UObject
function UnrefObject(Object) end

---Pauses the running routine and continues it once the delay has passed.
---Only valid inside a body passed to Routine; anywhere else it raises an error.
---@param Seconds number @A negative number is an error.
function Wait(Seconds) end

---Declares this file an object script for assets of Class and of the C++ classes derived from it. Write it as the first line, at the top level, and call its result at once with the script's fields: local This, Super = AssetScript(UOptionData) {}. The file runs once for every asset given the script, each time the asset loads, right before PostDataLoad, once the asset's data and the modification files of the mods are applied. This is that run's table, with This.GetObject() returning the asset and This.GetEnv() returning the env of the script; Super calls a hook of the implementation closer to the start of the chain. A file that declares an object script cannot be loaded with require.
---@generic T
---@overload fun(Class: UAnimationData): (fun(Fields: T): T, UAnimationData__Hooks)
---@overload fun(Class: UCategoryData): (fun(Fields: T): T, UCategoryData__Hooks)
---@overload fun(Class: UDevConsoleItem): (fun(Fields: T): T, UDevConsoleItem__Hooks)
---@overload fun(Class: UGAssetBase): (fun(Fields: T): T, UGAssetBase__Hooks)
---@overload fun(Class: UIcon): (fun(Fields: T): T, UIcon__Hooks)
---@overload fun(Class: ULanguageData): (fun(Fields: T): T, ULanguageData__Hooks)
---@overload fun(Class: UObjectData): (fun(Fields: T): T, UObjectData__Hooks)
---@overload fun(Class: UOption_ColorPalette): (fun(Fields: T): T, UOption_ColorPalette__Hooks)
---@overload fun(Class: UOption_Language): (fun(Fields: T): T, UOption_Language__Hooks)
---@overload fun(Class: UOptionData): (fun(Fields: T): T, UOptionData__Hooks)
---@overload fun(Class: UPlayerTaskData): (fun(Fields: T): T, UPlayerTaskData__Hooks)
---@overload fun(Class: USpriteData): (fun(Fields: T): T, USpriteData__Hooks)
---@overload fun(Class: UVAssetTest): (fun(Fields: T): T, UVAssetTest__Hooks)
---@param Class table
---@return fun(Fields: table): table, table
function AssetScript(Class) end

---Declares this file an object script for widgets of Class and of the C++ classes derived from it. Write it as the first line, at the top level, and call its result at once with the script's fields: local This, Super = WidgetScript(UGWindow) {}. The file runs once for every widget given the script, when the widget initializes, right before BuildWidgetTree; a widget without a player context does not initialize and runs no script. This is that run's table, with This.GetObject() returning the widget and This.GetEnv() returning the env of the script; Super calls a hook of the implementation closer to the start of the chain. A file that declares an object script cannot be loaded with require.
---@generic T
---@overload fun(Class: UAssetEditorWindow): (fun(Fields: T): T, UAssetEditorWindow__Hooks)
---@overload fun(Class: UAssetViewSlot): (fun(Fields: T): T, UAssetViewSlot__Hooks)
---@overload fun(Class: UAssetViewWindow): (fun(Fields: T): T, UAssetViewWindow__Hooks)
---@overload fun(Class: UCameraStick): (fun(Fields: T): T, UCameraStick__Hooks)
---@overload fun(Class: UCategoryButton): (fun(Fields: T): T, UCategoryButton__Hooks)
---@overload fun(Class: UColorPicker): (fun(Fields: T): T, UColorPicker__Hooks)
---@overload fun(Class: UColorPickerFullscreenWindow): (fun(Fields: T): T, UColorPickerFullscreenWindow__Hooks)
---@overload fun(Class: UConfirmationWindow): (fun(Fields: T): T, UConfirmationWindow__Hooks)
---@overload fun(Class: UCreateNewModWindow): (fun(Fields: T): T, UCreateNewModWindow__Hooks)
---@overload fun(Class: UDevConsole): (fun(Fields: T): T, UDevConsole__Hooks)
---@overload fun(Class: UDraggableWindow): (fun(Fields: T): T, UDraggableWindow__Hooks)
---@overload fun(Class: UDynamicStateViewer): (fun(Fields: T): T, UDynamicStateViewer__Hooks)
---@overload fun(Class: UFAQWindow): (fun(Fields: T): T, UFAQWindow__Hooks)
---@overload fun(Class: UFAQWindowContent): (fun(Fields: T): T, UFAQWindowContent__Hooks)
---@overload fun(Class: UForkModOptionsWindow): (fun(Fields: T): T, UForkModOptionsWindow__Hooks)
---@overload fun(Class: UGameHUD): (fun(Fields: T): T, UGameHUD__Hooks)
---@overload fun(Class: UGameMenu): (fun(Fields: T): T, UGameMenu__Hooks)
---@overload fun(Class: UGUserWidget): (fun(Fields: T): T, UGUserWidget__Hooks)
---@overload fun(Class: UGWindow): (fun(Fields: T): T, UGWindow__Hooks)
---@overload fun(Class: UHUDBase): (fun(Fields: T): T, UHUDBase__Hooks)
---@overload fun(Class: ULoadingScreen): (fun(Fields: T): T, ULoadingScreen__Hooks)
---@overload fun(Class: ULogEntryWidget): (fun(Fields: T): T, ULogEntryWidget__Hooks)
---@overload fun(Class: ULogWindow): (fun(Fields: T): T, ULogWindow__Hooks)
---@overload fun(Class: ULuaScriptSlot): (fun(Fields: T): T, ULuaScriptSlot__Hooks)
---@overload fun(Class: ULuaScriptsWindow): (fun(Fields: T): T, ULuaScriptsWindow__Hooks)
---@overload fun(Class: UMenuHUD): (fun(Fields: T): T, UMenuHUD__Hooks)
---@overload fun(Class: UMIDParamEditorWindow): (fun(Fields: T): T, UMIDParamEditorWindow__Hooks)
---@overload fun(Class: UModCodeWorkspaceGenerator_ResolveDepsWindow): (fun(Fields: T): T, UModCodeWorkspaceGenerator_ResolveDepsWindow__Hooks)
---@overload fun(Class: UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot): (fun(Fields: T): T, UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot__Hooks)
---@overload fun(Class: UModDependencyEntry): (fun(Fields: T): T, UModDependencyEntry__Hooks)
---@overload fun(Class: UModEditor): (fun(Fields: T): T, UModEditor__Hooks)
---@overload fun(Class: UModEditor_BasicInfo): (fun(Fields: T): T, UModEditor_BasicInfo__Hooks)
---@overload fun(Class: UModEditor_BasicInfo_DescSlot): (fun(Fields: T): T, UModEditor_BasicInfo_DescSlot__Hooks)
---@overload fun(Class: UModEditorTab): (fun(Fields: T): T, UModEditorTab__Hooks)
---@overload fun(Class: UModEditorWindowBase): (fun(Fields: T): T, UModEditorWindowBase__Hooks)
---@overload fun(Class: UModHubBuiltModInfo): (fun(Fields: T): T, UModHubBuiltModInfo__Hooks)
---@overload fun(Class: UModHubWindow): (fun(Fields: T): T, UModHubWindow__Hooks)
---@overload fun(Class: UModInfo): (fun(Fields: T): T, UModInfo__Hooks)
---@overload fun(Class: UModList): (fun(Fields: T): T, UModList__Hooks)
---@overload fun(Class: UModListSlotBase): (fun(Fields: T): T, UModListSlotBase__Hooks)
---@overload fun(Class: UModPackInfo): (fun(Fields: T): T, UModPackInfo__Hooks)
---@overload fun(Class: UModPackSlot): (fun(Fields: T): T, UModPackSlot__Hooks)
---@overload fun(Class: UModPacksWindow): (fun(Fields: T): T, UModPacksWindow__Hooks)
---@overload fun(Class: UModProjectsWindow): (fun(Fields: T): T, UModProjectsWindow__Hooks)
---@overload fun(Class: UModPublishWindow_SteamWorkshop): (fun(Fields: T): T, UModPublishWindow_SteamWorkshop__Hooks)
---@overload fun(Class: UModResolverWindow_SteamWorkshop): (fun(Fields: T): T, UModResolverWindow_SteamWorkshop__Hooks)
---@overload fun(Class: UModSlot): (fun(Fields: T): T, UModSlot__Hooks)
---@overload fun(Class: UModsWindow): (fun(Fields: T): T, UModsWindow__Hooks)
---@overload fun(Class: UNewGameWindow): (fun(Fields: T): T, UNewGameWindow__Hooks)
---@overload fun(Class: UObjectUPropertyViewer): (fun(Fields: T): T, UObjectUPropertyViewer__Hooks)
---@overload fun(Class: UOptionsWindow): (fun(Fields: T): T, UOptionsWindow__Hooks)
---@overload fun(Class: UPhotoModeWindow): (fun(Fields: T): T, UPhotoModeWindow__Hooks)
---@overload fun(Class: UPropertySlotElementActions): (fun(Fields: T): T, UPropertySlotElementActions__Hooks)
---@overload fun(Class: UPropertySlotWidget): (fun(Fields: T): T, UPropertySlotWidget__Hooks)
---@overload fun(Class: UPropertySlotWidget_Color): (fun(Fields: T): T, UPropertySlotWidget_Color__Hooks)
---@overload fun(Class: USaveModListAsPackWindow): (fun(Fields: T): T, USaveModListAsPackWindow__Hooks)
---@overload fun(Class: USpriteEditorSocketData): (fun(Fields: T): T, USpriteEditorSocketData__Hooks)
---@overload fun(Class: USpriteEditorWindow): (fun(Fields: T): T, USpriteEditorWindow__Hooks)
---@overload fun(Class: USystemMessageList): (fun(Fields: T): T, USystemMessageList__Hooks)
---@overload fun(Class: USystemMessageWidget): (fun(Fields: T): T, USystemMessageWidget__Hooks)
---@overload fun(Class: UTempTest_AddedObjectScripts_Widget): (fun(Fields: T): T, UTempTest_AddedObjectScripts_Widget__Hooks)
---@overload fun(Class: UTempTest_ObjectScripts_BoundWidget): (fun(Fields: T): T, UTempTest_ObjectScripts_BoundWidget__Hooks)
---@overload fun(Class: UTempTest_ObjectScripts_NeverTickWidget): (fun(Fields: T): T, UTempTest_ObjectScripts_NeverTickWidget__Hooks)
---@overload fun(Class: UTempTest_ObjectScripts_Widget): (fun(Fields: T): T, UTempTest_ObjectScripts_Widget__Hooks)
---@overload fun(Class: UTempTest_SystemMessages_List): (fun(Fields: T): T, UTempTest_SystemMessages_List__Hooks)
---@overload fun(Class: UTempTest_SystemMessages_Row): (fun(Fields: T): T, UTempTest_SystemMessages_Row__Hooks)
---@overload fun(Class: UTextTooltip): (fun(Fields: T): T, UTextTooltip__Hooks)
---@overload fun(Class: UWidgetHighlighter): (fun(Fields: T): T, UWidgetHighlighter__Hooks)
---@overload fun(Class: UWidgetInspector): (fun(Fields: T): T, UWidgetInspector__Hooks)
---@overload fun(Class: UWidgetInspectorEntryWidget): (fun(Fields: T): T, UWidgetInspectorEntryWidget__Hooks)
---@overload fun(Class: UWorkshopItemSlot): (fun(Fields: T): T, UWorkshopItemSlot__Hooks)
---@param Class table
---@return fun(Fields: table): table, table
function WidgetScript(Class) end

---Declares this file an object script for world objects of Class and of the C++ classes derived from it. Write it as the first line, at the top level, and call its result at once with the script's fields: local This, Super = WorldObjectScript(URenderComponent) {}. The file runs once for every object given the script. This is that run's table, with This.GetObject() returning the object and This.GetEnv() returning the env of the script; Super calls a hook of the implementation closer to the start of the chain. A file that declares an object script cannot be loaded with require.
---@generic T
---@overload fun(Class: UGameLevel): (fun(Fields: T): T, UGameLevel__Hooks)
---@overload fun(Class: UObjectComponent): (fun(Fields: T): T, UObjectComponent__Hooks)
---@overload fun(Class: UPlayerTask): (fun(Fields: T): T, UPlayerTask__Hooks)
---@overload fun(Class: UPlaytestPlayerTask): (fun(Fields: T): T, UPlaytestPlayerTask__Hooks)
---@overload fun(Class: URenderComponent): (fun(Fields: T): T, URenderComponent__Hooks)
---@overload fun(Class: UTempTest_AddedObjectScripts_Object): (fun(Fields: T): T, UTempTest_AddedObjectScripts_Object__Hooks)
---@overload fun(Class: UTempTest_AddedObjectScripts_OtherObject): (fun(Fields: T): T, UTempTest_AddedObjectScripts_OtherObject__Hooks)
---@overload fun(Class: UTempTest_AddedObjectScripts_RemoveObject): (fun(Fields: T): T, UTempTest_AddedObjectScripts_RemoveObject__Hooks)
---@overload fun(Class: UTempTest_AddedObjectScripts_SubObject): (fun(Fields: T): T, UTempTest_AddedObjectScripts_SubObject__Hooks)
---@overload fun(Class: UTempTest_ObjectScripts_LateObject): (fun(Fields: T): T, UTempTest_ObjectScripts_LateObject__Hooks)
---@overload fun(Class: UTempTest_ObjectScripts_Object): (fun(Fields: T): T, UTempTest_ObjectScripts_Object__Hooks)
---@overload fun(Class: UTempTest_ObjectScripts_SubObject): (fun(Fields: T): T, UTempTest_ObjectScripts_SubObject__Hooks)
---@overload fun(Class: UWorldObject): (fun(Fields: T): T, UWorldObject__Hooks)
---@param Class table
---@return fun(Fields: table): table, table
function WorldObjectScript(Class) end

