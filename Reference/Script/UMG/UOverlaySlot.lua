---@meta
---Slot for the UOverlay panel.  Allows content to be hover above other content.
---@class UOverlaySlot : UPanelSlot
---@field public Padding FMargin @The padding area between the slot and the content it contains.
---@field public HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field public VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
UOverlaySlot = {}

---Set the alignment of the object horizontally.
---@param InHorizontalAlignment EHorizontalAlignment
function UOverlaySlot:SetHorizontalAlignment(InHorizontalAlignment) end

---Set padding area between the slot and the content it contains.
---@param InPadding FMargin
function UOverlaySlot:SetPadding(InPadding) end

---Set the alignment of the object vertically.
---@param InVerticalAlignment EVerticalAlignment
function UOverlaySlot:SetVerticalAlignment(InVerticalAlignment) end

