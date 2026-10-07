---@meta
---@class WBP_EnumFlags_Elem_C : UUserWidget
---@field public CB_Box UGCheckBox
---@field public TB_Name UGTextBlock
WBP_EnumFlags_Elem_C = {}

---@param bIsChecked boolean
function WBP_EnumFlags_Elem_C:BndEvt__WBP_EnumFlags_Elem_CB_Box_K2Node_ComponentBoundEvent_0_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

---@param BitIndex integer
---@param InitialState boolean
---@param Name string
function WBP_EnumFlags_Elem_C:Init(BitIndex, InitialState, Name) end

---@param Val boolean
function WBP_EnumFlags_Elem_C:SetValue(Val) end

