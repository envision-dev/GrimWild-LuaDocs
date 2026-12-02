---@meta
---@class UWidgetInspectorEntryWidget : UGUserWidget
UWidgetInspectorEntryWidget = {}

---@return UImage
function UWidgetInspectorEntryWidget:CreateImageWidget() end

---@param MyObject UWidgetInspectorObject
---@param CurrentRoot UWidget
---@return string
function UWidgetInspectorEntryWidget:GetPathToCurrentRoot(MyObject, CurrentRoot) end

---The functions of UWidgetInspectorEntryWidget that an object script can override; its Super holds them.
---@class UWidgetInspectorEntryWidget__Hooks : UGUserWidget__Hooks
local UWidgetInspectorEntryWidget__Hooks = {}

