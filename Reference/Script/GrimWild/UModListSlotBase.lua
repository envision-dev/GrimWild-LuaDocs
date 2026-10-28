---@meta
---Which slot is selected is decided by the owning window's FModListSlotSelection, not by the slots, so one
---selection can span several lists and outlive the slots a rebuild destroys.
---@class UModListSlotBase : UUserWidget
---@field protected B_Background UGButton
---@field public OnSelected MulticastDelegate|fun(SelectedSlot: UModListSlotBase)
UModListSlotBase = {}

---@return UWidget
function UModListSlotBase:GetBackgroundTooltip() end

---@return boolean
function UModListSlotBase:IsSelected() end

function UModListSlotBase:OnBackgroundReleased() end

---UMG hook for selection visuals beyond the background.
function UModListSlotBase:OnSelectionChanged() end

---@param bInSelected boolean
function UModListSlotBase:SetSelected(bInSelected) end

