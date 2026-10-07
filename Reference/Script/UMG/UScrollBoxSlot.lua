---@meta
---The Slot for the UScrollBox, contains the widget that are scrollable
---@class UScrollBoxSlot : UPanelSlot
---@field private Size FSlateChildSize @How much space this slot should occupy in the direction of the panel.
---@field public Padding FMargin @The padding area between the slot and the content it contains.
---@field public HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field public VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
UScrollBoxSlot = {}

---@param InHorizontalAlignment EHorizontalAlignment
function UScrollBoxSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InPadding FMargin
function UScrollBoxSlot:SetPadding(InPadding) end

---@param InVerticalAlignment EVerticalAlignment
function UScrollBoxSlot:SetVerticalAlignment(InVerticalAlignment) end

