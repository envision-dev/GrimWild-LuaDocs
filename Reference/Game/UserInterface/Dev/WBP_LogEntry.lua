---@meta
---@class WBP_LogEntry_C : ULogEntryWidget
---@field public I_Expand_Arrow UImage
---@field public I_Expand_Shadow UImage
---@field public Image_0 UImage
---@field public SizeBox_0 USizeBox
WBP_LogEntry_C = {}

---@param bIsSelected boolean
function WBP_LogEntry_C:OnItemSelectionChanged(bIsSelected) end

---Called when this entry is assigned a new item object to represent by the owning list view
---@param ListItemObject UObject
function WBP_LogEntry_C:OnListItemObjectSet(ListItemObject) end

function WBP_LogEntry_C:UpdateSelection() end

