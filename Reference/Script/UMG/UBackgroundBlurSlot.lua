---@meta
---The Slot for the UBackgroundBlurSlot, contains the widget displayed in a BackgroundBlur's single slot
---@class UBackgroundBlurSlot : UPanelSlot
---@field protected Padding FMargin @The padding area between the slot and the content it contains.
---@field protected HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field protected VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
UBackgroundBlurSlot = {}

---@param InHorizontalAlignment EHorizontalAlignment
function UBackgroundBlurSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InPadding FMargin
function UBackgroundBlurSlot:SetPadding(InPadding) end

---@param InVerticalAlignment EVerticalAlignment
function UBackgroundBlurSlot:SetVerticalAlignment(InVerticalAlignment) end

