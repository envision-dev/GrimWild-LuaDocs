---@meta
---@class UHorizontalBoxSlot : UPanelSlot
---@field public Size FSlateChildSize @How much space this slot should occupy in the direction of the panel.
---@field public Padding FMargin @The amount of padding between the slots parent and the content.
---@field public HorizontalAlignment EHorizontalAlignment
---@field public VerticalAlignment EVerticalAlignment
UHorizontalBoxSlot = {}

---@param InHorizontalAlignment EHorizontalAlignment
function UHorizontalBoxSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InPadding FMargin
function UHorizontalBoxSlot:SetPadding(InPadding) end

---@param InSize FSlateChildSize
function UHorizontalBoxSlot:SetSize(InSize) end

---@param InVerticalAlignment EVerticalAlignment
function UHorizontalBoxSlot:SetVerticalAlignment(InVerticalAlignment) end

