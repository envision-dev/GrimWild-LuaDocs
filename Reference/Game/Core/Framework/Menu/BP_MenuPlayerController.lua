---@meta
---@class BP_MenuPlayerController_C : AGMenuPlayerController
BP_MenuPlayerController_C = {}

---@param Key FKey
function BP_MenuPlayerController_C:InpActEvt_Seven_K2Node_InputKeyEvent_0(Key) end

---@param WrittenAchievementName string
---@param WrittenProgress number
---@param WrittenUserTag integer
function BP_MenuPlayerController_C:OnFailure_85C55EDB4FC7A7E77AD835BC68563FC6(WrittenAchievementName, WrittenProgress, WrittenUserTag) end

function BP_MenuPlayerController_C:OnFailure_954FC0EE4B494BD8F0ACC0AB85400A28() end

---@param WrittenAchievementName string
---@param WrittenProgress number
---@param WrittenUserTag integer
function BP_MenuPlayerController_C:OnSuccess_85C55EDB4FC7A7E77AD835BC68563FC6(WrittenAchievementName, WrittenProgress, WrittenUserTag) end

function BP_MenuPlayerController_C:OnSuccess_954FC0EE4B494BD8F0ACC0AB85400A28() end

---Event when play begins for this actor.
function BP_MenuPlayerController_C:ReceiveBeginPlay() end

