---@meta
---Which slot is selected is decided by the owning window's FModListSlotSelection, not by the slots, so one
---selection can span several lists and outlive the slots a rebuild destroys.
---@class UModListSlotBase : UGUserWidget
---@field protected B_Background UGButton @BindWidget
---@field public OnSelected MulticastDelegate|fun(SelectedSlot: UModListSlotBase)
UModListSlotBase = {}

---@return UWidget
function UModListSlotBase:GetBackgroundTooltip() end

---@return boolean
function UModListSlotBase:IsSelected() end

function UModListSlotBase:OnBackgroundReleased() end

---UMG hook for selection visuals beyond the background.
---Overridable from Object Scripts: function This.OnSelectionChanged() end
function UModListSlotBase:OnSelectionChanged() end

---@param bInSelected boolean
function UModListSlotBase:SetSelected(bInSelected) end

---The functions of UModListSlotBase that an object script can override; its Super holds them.
---@class UModListSlotBase__Hooks : UGUserWidget__Hooks
local UModListSlotBase__Hooks = {}

---UMG hook for selection visuals beyond the background.
---Overridable from Object Scripts: function This.OnSelectionChanged() end
function UModListSlotBase__Hooks.OnSelectionChanged() end

