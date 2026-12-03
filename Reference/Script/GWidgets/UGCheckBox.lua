---@meta
---Stylized UCheckBox wrapper with Envision color style support.
---@class UGCheckBox : UCheckBox, UStylizedWidget
---@field public WidgetColorStyle FWidgetColorStyle @The color of the box. The check mark takes the contrasting foreground color.
UGCheckBox = {}

---@param NewStyle FWidgetColorStyle
function UGCheckBox:SetWidgetColorStyle(NewStyle) end

---Data -> Widget sync. Does not trigger OnCheckStateChanged.
---@param NewState ECheckBoxState
function UGCheckBox:UpdateCheckedState(NewState) end

