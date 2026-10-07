---@meta
---@class WBP_Option_ColorPalette_C : UUserWidget
---@field public B_Edit UGButton
---@field public CB_Content UGComboBoxString
---@field public Image_22 UImage
---@field public bRefreshingCB boolean
WBP_Option_ColorPalette_C = {}

---@param TargetWidget UWidget
function WBP_Option_ColorPalette_C:ApplyStyle(TargetWidget) end

function WBP_Option_ColorPalette_C:BndEvt__WBP_Option_ColorPalette_B_Edit_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param SelectedItem string
---@param SelectionType ESelectInfo
function WBP_Option_ColorPalette_C:BndEvt__WBP_Option_ColorPalette_CB_Content_K2Node_ComponentBoundEvent_3_OnSelectionChangedEvent__DelegateSignature(SelectedItem, SelectionType) end

---@param Asset UOption_ColorPalette @[out, modified in place]
function WBP_Option_ColorPalette_C:GetColorPaletteOption(Asset) end

---@param TargetWidget UWidget
---@return string OutValue
function WBP_Option_ColorPalette_C:GetWidgetValue(TargetWidget) end

---@param Style UPropertySlotStyle_Custom
function WBP_Option_ColorPalette_C:Init(Style) end

function WBP_Option_ColorPalette_C:OnValueChanged_Event() end

function WBP_Option_ColorPalette_C:RefreshComboBox() end

function WBP_Option_ColorPalette_C:SetVisualValue() end

---@param TargetWidget UWidget
---@param InValue string
function WBP_Option_ColorPalette_C:SetWidgetValue(TargetWidget, InValue) end

