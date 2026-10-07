---@meta
---The Slot for the UWrapBox, contains the widget that is flowed vertically
---@class UWrapBoxSlot : UPanelSlot
---@field public Padding FMargin @The padding area between the slot and the content it contains.
---@field public FillSpanWhenLessThan number @If the total available space in the wrap panel drops below this threshold, this slot will attempt to fill an entire line. NOTE: A value of 0, denotes no filling will occur.
---@field public HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field public VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
---@field public bFillEmptySpace boolean @Should this slot fill the remaining space on the line?
---@field public bForceNewLine boolean @Should this slot start on a new line?
UWrapBoxSlot = {}

---@param InbFillEmptySpace boolean
function UWrapBoxSlot:SetFillEmptySpace(InbFillEmptySpace) end

---@param InFillSpanWhenLessThan number
function UWrapBoxSlot:SetFillSpanWhenLessThan(InFillSpanWhenLessThan) end

---@param InHorizontalAlignment EHorizontalAlignment
function UWrapBoxSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InForceNewLine boolean
function UWrapBoxSlot:SetNewLine(InForceNewLine) end

---@param InPadding FMargin
function UWrapBoxSlot:SetPadding(InPadding) end

---@param InVerticalAlignment EVerticalAlignment
function UWrapBoxSlot:SetVerticalAlignment(InVerticalAlignment) end

