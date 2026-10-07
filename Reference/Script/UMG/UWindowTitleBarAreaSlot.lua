---@meta
---The Slot for the UWindowTitleBarArea
---@class UWindowTitleBarAreaSlot : UPanelSlot
---@field protected Padding FMargin @The padding area between the slot and the content it contains.
---@field protected HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field protected VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
UWindowTitleBarAreaSlot = {}

---@param InHorizontalAlignment EHorizontalAlignment
function UWindowTitleBarAreaSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InPadding FMargin
function UWindowTitleBarAreaSlot:SetPadding(InPadding) end

---@param InVerticalAlignment EVerticalAlignment
function UWindowTitleBarAreaSlot:SetVerticalAlignment(InVerticalAlignment) end

