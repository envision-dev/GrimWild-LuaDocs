---@meta
---@class WBP_EditHeat_C : UDraggableWindow
---@field public B_Close UGButton
---@field public B_CountValues UGButton
---@field public B_Fill UGButton
---@field public SB_Atm_Speed UGSpinBox
---@field public SB_Atm_Temp UGSpinBox
---@field public SB_Click_Heat UGSpinBox
---@field public SB_FillWithValue_Heat UGSpinBox
---@field public SB_OverlayMaxHeat UGSpinBox
---@field public SB_Steps UGSpinBox
WBP_EditHeat_C = {}

function WBP_EditHeat_C:BndEvt__WBP_EditHeat_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditHeat_C:BndEvt__WBP_EditHeat_SB_OverlayMaxHeat_K2Node_ComponentBoundEvent_1_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

function WBP_EditHeat_C:BndEvt__WBP_Test_Simulation_GButton_1_K2Node_ComponentBoundEvent_4_OnButtonReleasedEvent__DelegateSignature() end

function WBP_EditHeat_C:BndEvt__WBP_Test_Simulation_GButton_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditHeat_C:BndEvt__WBP_Test_Simulation_SB_Atm_Speed_K2Node_ComponentBoundEvent_7_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditHeat_C:BndEvt__WBP_Test_Simulation_SB_Atm_Temp_K2Node_ComponentBoundEvent_5_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditHeat_C:BndEvt__WBP_Test_Simulation_SB_Speed_K2Node_ComponentBoundEvent_6_OnGSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_EditHeat_C:Construct() end

---@param NewValue number
function WBP_EditHeat_C:FillBuffer(NewValue) end

---@return FCellBufferHandle
function WBP_EditHeat_C:GetBuffer() end

---@return UGameLevel
function WBP_EditHeat_C:GetGameLevel() end

---@return UWidget
function WBP_EditHeat_C:GetToolTipWidget() end

