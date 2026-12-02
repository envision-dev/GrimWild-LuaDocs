---@meta
---Developer tool that shows the widget hierarchy of any widget as a tree view.
---@class UWidgetInspector : UDraggableWindow
---@field public TV_Content UTreeView @BindWidget
---@field public Highlighter UWidgetHighlighter
UWidgetInspector = {}

---@param InObject UWidgetInspectorObject
---@return TArray<UWidgetInspectorObject>
function UWidgetInspector:CreateOrGetChildObjects(InObject) end

---@param InRootWidget UWidget
---@return UWidgetInspectorObject
function UWidgetInspector:CreateRootObject(InRootWidget) end

---@param ItemToSelect UWidgetInspectorObject
function UWidgetInspector:TrySelectItem(ItemToSelect) end

---The functions of UWidgetInspector that an object script can override; its Super holds them.
---@class UWidgetInspector__Hooks : UDraggableWindow__Hooks
local UWidgetInspector__Hooks = {}

