---@meta
---@class WBP_MIDParamEditor_C : UMIDParamEditorWindow
---@field public B_Close UGButton
---@field public SearchBox USearchBox
---@field public TB_MID UGTextBlock
---@field public RemovedFromParent boolean
WBP_MIDParamEditor_C = {}

function WBP_MIDParamEditor_C:BndEvt__WBP_MIDParamEditor_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param SearchText string
function WBP_MIDParamEditor_C:BndEvt__WBP_MIDParamEditor_SearchBox_K2Node_ComponentBoundEvent_2_OnSearchTextChanged__DelegateSignature(SearchText) end

---@param AddedSlot UVerticalBoxSlot
function WBP_MIDParamEditor_C:K2_CustomizeSlot(AddedSlot) end

function WBP_MIDParamEditor_C:K2_PostInit() end

