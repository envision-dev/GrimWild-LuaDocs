---@meta
---@class WBP_DynamicStateViewer_C : UDynamicStateViewer
---@field public B_Close UGButton
---@field public SearchBox USearchBox
---@field public TB_MID UGTextBlock
---@field public RemovedFromParent boolean
WBP_DynamicStateViewer_C = {}

---@param SearchText string
function WBP_DynamicStateViewer_C:BndEvt__WBP_DynamicStateViewer_SearchBox_K2Node_ComponentBoundEvent_2_OnSearchTextChanged__DelegateSignature(SearchText) end

function WBP_DynamicStateViewer_C:BndEvt__WBP_MIDParamEditor_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@return string
function WBP_DynamicStateViewer_C:GetMyObjectName() end

---@param AddedSlot UVerticalBoxSlot
function WBP_DynamicStateViewer_C:K2_CustomizeSlot(AddedSlot) end

function WBP_DynamicStateViewer_C:K2_PostInit() end

