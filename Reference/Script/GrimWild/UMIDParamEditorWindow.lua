---@meta
---@class UMIDParamEditorWindow : UDraggableWindow
---@field public VB_Content UVerticalBox @BindWidget
---@field public MIDPtr TWeakObjectPtr<UMaterialInstanceDynamic>
UMIDParamEditorWindow = {}

---@param SearchText string
function UMIDParamEditorWindow:FilterSlots(SearchText) end

---@return UMaterialInstanceDynamic
function UMIDParamEditorWindow:GetDynamicMaterialInstance() end

---@param MID UMaterialInstanceDynamic
function UMIDParamEditorWindow:Init(MID) end

---Overridable from Object Scripts: function This.K2_CustomizeSlot(AddedSlot) end
---@param AddedSlot UVerticalBoxSlot
function UMIDParamEditorWindow:K2_CustomizeSlot(AddedSlot) end

---Overridable from Object Scripts: function This.K2_PostInit() end
function UMIDParamEditorWindow:K2_PostInit() end

---The functions of UMIDParamEditorWindow that an object script can override; its Super holds them.
---@class UMIDParamEditorWindow__Hooks : UDraggableWindow__Hooks
local UMIDParamEditorWindow__Hooks = {}

---Overridable from Object Scripts: function This.K2_CustomizeSlot(AddedSlot) end
---@param AddedSlot UVerticalBoxSlot
function UMIDParamEditorWindow__Hooks.K2_CustomizeSlot(AddedSlot) end

---Overridable from Object Scripts: function This.K2_PostInit() end
function UMIDParamEditorWindow__Hooks.K2_PostInit() end

