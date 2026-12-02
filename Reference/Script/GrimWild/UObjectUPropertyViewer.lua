---@meta
---@class UObjectUPropertyViewer : UDraggableWindow
---@field public VB_Content UVerticalBox @BindWidget
---@field public ObjectPtr TWeakObjectPtr<UObject>
UObjectUPropertyViewer = {}

---@param SearchText string
function UObjectUPropertyViewer:FilterSlots(SearchText) end

---@return UObject
function UObjectUPropertyViewer:GetObject() end

---@param InObject UObject
---@param InContext? FPropertySlotBuildContext @[default: FPropertySlotBuildContext()]
---@param bForceReadOnly? boolean @[default: false]
function UObjectUPropertyViewer:Init(InObject, InContext, bForceReadOnly) end

---Overridable from Object Scripts: function This.K2_PostInit() end
function UObjectUPropertyViewer:K2_PostInit() end

---The functions of UObjectUPropertyViewer that an object script can override; its Super holds them.
---@class UObjectUPropertyViewer__Hooks : UDraggableWindow__Hooks
local UObjectUPropertyViewer__Hooks = {}

---Overridable from Object Scripts: function This.K2_PostInit() end
function UObjectUPropertyViewer__Hooks.K2_PostInit() end

