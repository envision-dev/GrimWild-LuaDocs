---@meta
---Stylized UCheckBox wrapper with Envision color style support.
---@class UGCheckBox : UCheckBox, UStylizedWidget
UGCheckBox = {}

---Data -> Widget sync. Does not trigger OnCheckStateChanged.
---@param NewState ECheckBoxState
function UGCheckBox:UpdateCheckedState(NewState) end

