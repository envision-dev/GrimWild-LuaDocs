---@meta
---@class BP_Transform24_C : AActor
---@field public Three USceneComponent
---@field public Two USceneComponent
---@field public One USceneComponent
---@field public DefaultSceneRoot USceneComponent
---@field public Anim FSpriteTransform
---@field public Time number
BP_Transform24_C = {}

function BP_Transform24_C:CustomEvent() end

---Event when play begins for this actor.
function BP_Transform24_C:ReceiveBeginPlay() end

---Event called every frame, if ticking is enabled
---@param DeltaSeconds number
function BP_Transform24_C:ReceiveTick(DeltaSeconds) end

---Construction script, the place to spawn components and do other setup.
function BP_Transform24_C:UserConstructionScript() end

---@param Target USceneComponent
---@param Relative FSpriteTransform
---@param Attach FSpriteTransform
---@param Animation FSpriteTransform
---@param Parent FSpriteTransform
---@param Z number
function BP_Transform24_C:Work(Target, Relative, Attach, Animation, Parent, Z) end

