---@meta
---@class Tutorial_BP_Class_C : AActor
---@field public DefaultSceneRoot USceneComponent
---@field public SampleVariable boolean
---@field public StoredGameMode AGameModeBase
Tutorial_BP_Class_C = {}

---Event when play begins for this actor.
function Tutorial_BP_Class_C:ReceiveBeginPlay() end

---Event called every frame, if ticking is enabled
---@param DeltaSeconds number
function Tutorial_BP_Class_C:ReceiveTick(DeltaSeconds) end

---Construction script, the place to spawn components and do other setup.
function Tutorial_BP_Class_C:UserConstructionScript() end

