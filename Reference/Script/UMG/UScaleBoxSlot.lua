---@meta
---The Slot for the UScaleBoxSlot, contains the widget displayed in a button's single slot
---@class UScaleBoxSlot : UPanelSlot
---@field public HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field public VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
UScaleBoxSlot = {}

---@param InHorizontalAlignment EHorizontalAlignment
function UScaleBoxSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InPadding FMargin
function UScaleBoxSlot:SetPadding(InPadding) end

---@param InVerticalAlignment EVerticalAlignment
function UScaleBoxSlot:SetVerticalAlignment(InVerticalAlignment) end

