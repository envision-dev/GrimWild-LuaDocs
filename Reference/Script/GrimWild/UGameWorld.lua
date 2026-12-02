---@meta
---Game World is a singleton that represents the place where all gameplay logic happens.
---In-game objects (items, pawns, quests, planets) existing inside it are called "World Instances" (in contrast to "Template" objects from Assets).
---@class UGameWorld : UTickableWorldSubsystem, UDebugInterface, UObjectMapHolder
---@field protected Seed integer @World Seed
---@field protected GlobalMatParamCollectionInstance UMaterialParameterCollectionInstance
---@field protected GlobalMatParamCollection UMaterialParameterCollection @The soft reference in the dev settings does not keep the collection loaded, and the full collection on an enabled mods change would free it in a packaged build.
---@field protected CurrentSyncTick integer @Current world time in SyncTicks
---@field protected BufferSyncManager UCellBufferSyncManager
---@field public OnGameSpeedChanged MulticastDelegate|fun(NewTimeSpeed: number)
---@field public OnTimeUpdated MulticastDelegate|fun() @Executes when the current Time has changed
---@field public OnSyncTick MulticastDelegate|fun() @Fires once per SyncTick
---@field public OnMinutePassed MulticastDelegate|fun() @Fires when CurrentSyncTick crosses a minute boundary. NOTE: If TicksInMinute is later set to 1, this delegate is useless — use OnSyncTick instead and remove it.
---@field public OnHourPassed MulticastDelegate|fun()
---@field public OnDayPassed MulticastDelegate|fun()
---@field public OnSeasonPassed MulticastDelegate|fun()
---@field public OnYearPassed MulticastDelegate|fun()
---@field public OnTick MulticastDelegate|fun(DeltaTime: number) @Regular tick function. Executes every frame
---@field public OnPreTick MulticastDelegate|fun(DeltaTime: number) @TODO
---@field public OnPostTick MulticastDelegate|fun(DeltaTime: number) @Tick function that executes in TG_PostUpdateWorld group. Executes every frame
---@field protected Objects TMap<integer, TWeakObjectPtr<UWorldObject>> @Object map. Keys = InstanceIds
---@field protected TopLevelObjects TMap<integer, UWorldObject>
---@field public OnTopLevelObjectAttached MulticastDelegate|fun(Object: UWorldObject) @Fired when an object is attached to the world as a Top-Level Object.
---@field public OnTopLevelObjectDetached MulticastDelegate|fun(Object: UWorldObject) @Fired when a Top-Level Object is detached from the world.
UGameWorld = {}

---Attaches a WorldInstance object to the world, making it a Top-Level Object. Only Strong Individual attachment is possible here. Static, Shared and COW-Awaiting objects can't be attached to the World directly.
---@param ObjectToAttach UWorldObject
function UGameWorld:AttachObject(ObjectToAttach) end

---Copies the given World Instance object. New object will have the same sub-objects (components and attached objects), but unique InstanceId.
---@param ObjectToCopy UWorldObject
---@param bAttachToWorld boolean
---@return UWorldObject
function UGameWorld:CopyWorldInstance(ObjectToCopy, bAttachToWorld) end

---Creates a new WorldInstance object from the corresponding asset.
---The object must be attached to something to work properly.
---@param AssetId FPrimaryAssetId
---@param Params? FObjectCreationParams @[default: FObjectCreationParams()] Creation parameters (attachment, transient override).
---@return UWorldObject
function UGameWorld:CreateNewObject(AssetId, Params) end

---Detaches a WorldInstance object from the world (removes it as a Top-Level Object).
---@param ObjectToDetach UWorldObject
---@param bReAttaching boolean @only useful for Strong Individual attachment
function UGameWorld:DetachObject(ObjectToDetach, bReAttaching) end

---Lua
---@return UGameWorld
function UGameWorld.Get() end

---@return UCellBufferSyncManager
function UGameWorld:GetCellBufferSyncManager() end

---Returns current world time in SyncTicks
---@return integer
function UGameWorld:GetCurrentSyncTick() end

---@return number
function UGameWorld:GetGameSpeed() end

---BP version. Identical to Get()
---@return UGameWorld
function UGameWorld.GetGameWorld() end

---BP version. Identical to Get()
---@param WorldContext UObject
---@return UGameWorld
function UGameWorld.GetGameWorldFromContext(WorldContext) end

---The kind of this world. Valid from the moment the player enters the world until the player has left it, which is
---where every script hook runs; asked outside that window it is an error.
---@return EGameWorldType
function UGameWorld:GetGameWorldType() end

---@return UMaterialParameterCollectionInstance
function UGameWorld:GetGlobalMatParamCollectionInstance() end

---@return FNameRegistry
function UGameWorld:GetNameRegistry() end

---Returns an object from the Game World (works for all World Instances, not just top-level ones)
---@param InInstanceId integer
---@return UWorldObject
function UGameWorld:GetObject(InInstanceId) end

---@return integer
function UGameWorld:GetSeed() end

---@return number
function UGameWorld:GetVisualGameTime() end

---True for the rest of the UE frame after ExecuteSyncTick fires. Reset at PreTick start
---and at PostTick end. Read by PostTick to drive the sync process call.
---@return boolean
function UGameWorld:IsSyncTickInThisFrame() end

---@param InNewSpeed number
function UGameWorld:SetGameSpeed(InNewSpeed) end

---@param InValue number
function UGameWorld:SetVisualGameTime(InValue) end

