---@meta
---@class BP_TaskBase_C : UPlayerTask
BP_TaskBase_C = {}

---@return integer Cell
function BP_TaskBase_C:GetCellUnderCursor() end

---@param DevConsole WBP_DevConsole_C @[out, modified in place]
function BP_TaskBase_C:GetDevConsole(DevConsole) end

---@param Level UGameLevel @[out, modified in place]
function BP_TaskBase_C:GetGameLevel(Level) end

---@param OutputPin UUserWidget @[out, modified in place]
function BP_TaskBase_C:GetMyWidget(OutputPin) end

---@param Pawn BP_PlayerPawn_C @[out, modified in place]
function BP_TaskBase_C:GetPlayerPawn(Pawn) end

---@param Intro BP_PlaytestScene_C @[out, modified in place]
function BP_TaskBase_C:GetPlaytestScene(Intro) end

