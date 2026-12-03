---@meta
---Every script of Game and of the enabled mods, with a search, a way to run it and its file location.
---@class ULuaScriptsWindow : UDraggableWindow
---@field protected SB_Content UPanelWidget @BindWidget
---@field protected SearchBox USearchBox @BindWidget
---@field protected B_Refresh UGButton @BindWidget
---@field protected B_OpenLocation UGButton @BindWidget
---@field protected B_Close UGButton @BindWidget
---@field protected CB_ShowModules UGCheckBox @BindWidget
---@field protected CB_ShowMainModules UGCheckBox @BindWidget
---@field protected CB_ShowPlainScripts UGCheckBox @BindWidget
---@field protected CB_ShowWorldObjectScripts UGCheckBox @BindWidget
---@field protected CB_ShowAssetScripts UGCheckBox @BindWidget
---@field protected CB_ShowWidgetScripts UGCheckBox @BindWidget
---@field protected SlotClass TSubclassOf<ULuaScriptSlot>
---@field protected SlotSpacing number @Space below each slot.
ULuaScriptsWindow = {}

function ULuaScriptsWindow:OnCloseReleased() end

---@param bIsChecked boolean
function ULuaScriptsWindow:OnKindFilterChanged(bIsChecked) end

function ULuaScriptsWindow:OnOpenLocationReleased() end

function ULuaScriptsWindow:OnRefreshReleased() end

---@param SearchText string
function ULuaScriptsWindow:OnSearchTextChanged(SearchText) end

---Lists the scripts on disk again.
function ULuaScriptsWindow:Refresh() end

---The functions of ULuaScriptsWindow that an object script can override; its Super holds them.
---@class ULuaScriptsWindow__Hooks : UDraggableWindow__Hooks
local ULuaScriptsWindow__Hooks = {}

