---@meta
---@class WBP_OSE_SocketData_C : UUserWidget
---@field public B_CopySocket UGButton
---@field public ETB_Id UGEditableTextBox
---@field public GButton_1 UGButton
---@field public SB_LocationX UGSpinBox
---@field public SB_LocationY UGSpinBox
---@field public SB_Rotation UGSpinBox
---@field public SocketId string
WBP_OSE_SocketData_C = {}

---@param Text string
---@param CommitMethod ETextCommit
function WBP_OSE_SocketData_C:BndEvt__WBP_OSE_Socket_GEditableTextBox_77_K2Node_ComponentBoundEvent_0_OnEditableTextBoxCommittedEvent__DelegateSignature(Text, CommitMethod) end

function WBP_OSE_SocketData_C:BndEvt__WBP_OSE_SocketData_B_CopySocket_K2Node_ComponentBoundEvent_5_OnButtonReleasedEvent__DelegateSignature() end

function WBP_OSE_SocketData_C:BndEvt__WBP_OSE_SocketData_GButton_1_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_OSE_SocketData_C:BndEvt__WBP_OSE_SocketData_SB_LocationX_K2Node_ComponentBoundEvent_2_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_OSE_SocketData_C:BndEvt__WBP_OSE_SocketData_SB_LocationY_K2Node_ComponentBoundEvent_3_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_OSE_SocketData_C:BndEvt__WBP_OSE_SocketData_SB_Rotation_K2Node_ComponentBoundEvent_4_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

function WBP_OSE_SocketData_C:CustomEvent() end

---@param SocketId string
---@param SocketData FSpriteSocket
function WBP_OSE_SocketData_C:Init(SocketId, SocketData) end

function WBP_OSE_SocketData_C:UpdateTransform() end

