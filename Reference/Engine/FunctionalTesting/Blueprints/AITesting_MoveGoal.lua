---@meta
---@class AITesting_MoveGoal_C : AActor
---@field public ObservedPawn UObject
---@field public bStartEnabled boolean
AITesting_MoveGoal_C = {}

---Event when play begins for this actor.
function AITesting_MoveGoal_C:ReceiveBeginPlay() end

---@param bShouldBeEnabled boolean
function AITesting_MoveGoal_C:SetCollisionEnabled(bShouldBeEnabled) end

