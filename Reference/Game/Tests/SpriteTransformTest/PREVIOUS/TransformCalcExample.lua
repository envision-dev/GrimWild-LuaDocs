---@meta
---@class TransformCalcExample_C : AActor
---@field public DefaultSceneRoot USceneComponent
---@field public Timeline_NewTrack_0_85C3DEFC40F2DCCF1916BABED881ECAD number
---@field public 0_RelativeTransfowm FTransform
---@field public Template FTransform
---@field public 1_RT FTransform
---@field public 2_RT FTransform
---@field public 4_RT FTransform
TransformCalcExample_C = {}

TransformCalcExample_C["1"] = function(self) end

---Event when play begins for this actor.
function TransformCalcExample_C:ReceiveBeginPlay() end

function TransformCalcExample_C:Test() end

function TransformCalcExample_C:Timeline__FinishedFunc() end

function TransformCalcExample_C:Timeline__UpdateFunc() end

function TransformCalcExample_C:Update() end

---Construction script, the place to spawn components and do other setup.
function TransformCalcExample_C:UserConstructionScript() end

