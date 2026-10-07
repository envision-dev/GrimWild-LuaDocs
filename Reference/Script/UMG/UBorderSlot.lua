---@meta
---The Slot for the UBorderSlot, contains the widget displayed in a border's single slot
---@class UBorderSlot : UPanelSlot
---@field protected Padding FMargin @The padding area between the slot and the content it contains.
---@field protected HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field protected VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
UBorderSlot = {}

---@param InHorizontalAlignment EHorizontalAlignment
function UBorderSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InPadding FMargin
function UBorderSlot:SetPadding(InPadding) end

---@param InVerticalAlignment EVerticalAlignment
function UBorderSlot:SetVerticalAlignment(InVerticalAlignment) end

