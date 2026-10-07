---@meta
---The Slot for the UWidgetSwitcher, contains the widget that is flowed vertically
---@class UWidgetSwitcherSlot : UPanelSlot
---@field public Padding FMargin @The padding area between the slot and the content it contains.
---@field public HorizontalAlignment EHorizontalAlignment @The alignment of the object horizontally.
---@field public VerticalAlignment EVerticalAlignment @The alignment of the object vertically.
UWidgetSwitcherSlot = {}

---@param InHorizontalAlignment EHorizontalAlignment
function UWidgetSwitcherSlot:SetHorizontalAlignment(InHorizontalAlignment) end

---@param InPadding FMargin
function UWidgetSwitcherSlot:SetPadding(InPadding) end

---@param InVerticalAlignment EVerticalAlignment
function UWidgetSwitcherSlot:SetVerticalAlignment(InVerticalAlignment) end

