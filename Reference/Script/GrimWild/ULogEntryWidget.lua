---@meta
---/Widget
---@class ULogEntryWidget : UGUserWidget, UUserObjectListEntry
---@field protected B_Background UButton @BindWidget
---@field protected TB_Message UTextBlock @BindWidget
---@field protected TB_Time UTextBlock @BindWidget
---@field protected TB_Id UTextBlock @BindWidget
ULogEntryWidget = {}

---@return boolean
function ULogEntryWidget:IsItemSelected() end

function ULogEntryWidget:OnBackgroundPressed() end

---Overridable from Object Scripts: function This.OnItemSelectionChanged(bIsSelected) end
---@param bIsSelected boolean
function ULogEntryWidget:OnItemSelectionChanged(bIsSelected) end

---The functions of ULogEntryWidget that an object script can override; its Super holds them.
---@class ULogEntryWidget__Hooks : UGUserWidget__Hooks
local ULogEntryWidget__Hooks = {}

---Overridable from Object Scripts: function This.OnItemSelectionChanged(bIsSelected) end
---@param bIsSelected boolean
function ULogEntryWidget__Hooks.OnItemSelectionChanged(bIsSelected) end

