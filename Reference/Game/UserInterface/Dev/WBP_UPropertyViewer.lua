---@meta
---@class WBP_UPropertyViewer_C : UObjectUPropertyViewer
---@field public B_Close UGButton
---@field public SearchBox USearchBox
---@field public TB_MID UGTextBlock
---@field public RemovedFromParent boolean
WBP_UPropertyViewer_C = {}

function WBP_UPropertyViewer_C:BndEvt__WBP_MIDParamEditor_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param SearchText string
function WBP_UPropertyViewer_C:BndEvt__WBP_UPropertyViewer_SearchBox_K2Node_ComponentBoundEvent_2_OnSearchTextChanged__DelegateSignature(SearchText) end

function WBP_UPropertyViewer_C:Close() end

---@return string
function WBP_UPropertyViewer_C:GetMyObjectName() end

---@param AddedSlot UVerticalBoxSlot
function WBP_UPropertyViewer_C:K2_CustomizeSlot(AddedSlot) end

function WBP_UPropertyViewer_C:K2_PostInit() end

