---@meta
---@class WBP_SurfaceMIDElem_C : UUserWidget
---@field public B_Hide UGButton
---@field public B_Options UGButton
---@field public Text UGTextBlock
---@field public Name string
---@field public IsRealBuffer boolean
---@field public MIDParamEditor WBP_MIDParamEditor_C
WBP_SurfaceMIDElem_C = {}

function WBP_SurfaceMIDElem_C:BndEvt__WBP_OverlayElem_GButton_7_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SurfaceMIDElem_C:BndEvt__WBP_SurfaceMIDElem_B_Hide_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

---@param Name string
function WBP_SurfaceMIDElem_C:Init(Name) end

