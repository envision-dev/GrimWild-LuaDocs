---@meta
---@class BP_Task_EditLightSources_C : BP_TaskBase_C
---@field public Hold_LightId integer
BP_Task_EditLightSources_C = {}

---@return integer
function BP_Task_EditLightSources_C:GetSpawnMode() end

---@param bNowCurrentTask boolean
function BP_Task_EditLightSources_C:K2_OnStatusChanged(bNowCurrentTask) end

---@param Event EInputEvent
function BP_Task_EditLightSources_C:OnLeftMouseAction_Event(Event) end

function BP_Task_EditLightSources_C:OnLMBPressed() end

---@param DeltaTime number
function BP_Task_EditLightSources_C:OnTickFunc(DeltaTime) end

---@param Dynamic boolean
function BP_Task_EditLightSources_C:SpawnLightUnderCursor(Dynamic) end

function BP_Task_EditLightSources_C:TryRemoveHoldLight() end

