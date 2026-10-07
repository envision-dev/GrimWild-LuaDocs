---@meta
---@class WBP_EditCondMap_C : UDraggableWindow
---@field public B_Close UGButton
---@field public B_Fill UGButton
---@field public SB_Click_Heat UGSpinBox
---@field public SB_FillWithValue_Heat UGSpinBox
WBP_EditCondMap_C = {}

function WBP_EditCondMap_C:BndEvt__WBP_EditHeat_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

function WBP_EditCondMap_C:BndEvt__WBP_Test_Simulation_GButton_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

---@param NewValue integer
function WBP_EditCondMap_C:FillBuffer(NewValue) end

---@return FCellBufferHandle
function WBP_EditCondMap_C:GetBuffer() end

