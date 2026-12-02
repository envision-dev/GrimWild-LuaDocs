---@meta
---@class UDynamicStateViewer : UDraggableWindow
---@field public VB_Content UVerticalBox @BindWidget
---@field public ObjectPtr TWeakObjectPtr<UWorldObject>
UDynamicStateViewer = {}

---@param SearchText string
function UDynamicStateViewer:FilterSlots(SearchText) end

---@return UWorldObject
function UDynamicStateViewer:GetObject() end

---@param InObject UWorldObject
---@param bReadOnly? boolean @[default: false]
function UDynamicStateViewer:Init(InObject, bReadOnly) end

---Overridable from Object Scripts: function This.K2_CustomizeSlot(AddedSlot) end
---@param AddedSlot UVerticalBoxSlot
function UDynamicStateViewer:K2_CustomizeSlot(AddedSlot) end

---Overridable from Object Scripts: function This.K2_PostInit() end
function UDynamicStateViewer:K2_PostInit() end

---The functions of UDynamicStateViewer that an object script can override; its Super holds them.
---@class UDynamicStateViewer__Hooks : UDraggableWindow__Hooks
local UDynamicStateViewer__Hooks = {}

---Overridable from Object Scripts: function This.K2_CustomizeSlot(AddedSlot) end
---@param AddedSlot UVerticalBoxSlot
function UDynamicStateViewer__Hooks.K2_CustomizeSlot(AddedSlot) end

---Overridable from Object Scripts: function This.K2_PostInit() end
function UDynamicStateViewer__Hooks.K2_PostInit() end

