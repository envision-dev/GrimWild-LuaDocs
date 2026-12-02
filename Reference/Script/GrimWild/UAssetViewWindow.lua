---@meta
---Window that displays a filterable list of primary assets loaded in the game.
---@class UAssetViewWindow : UDraggableWindow
---@field protected AssetViewEntries TArray<UAssetViewEntryObject> @All entries created, unfiltered
---@field protected B_Refresh UButton @BindWidget
---@field protected LB_Content UGListView @BindWidget List items: only includes filtered entries. To get all entries, use this->AssetViewEntries
---@field protected Properties FAssetViewProperties
UAssetViewWindow = {}

---Overridable from Object Scripts: function This.FilterSlots() end
function UAssetViewWindow:FilterSlots() end

---@param InProperties FAssetViewProperties
function UAssetViewWindow:Init(InProperties) end

function UAssetViewWindow:Refresh() end

---The functions of UAssetViewWindow that an object script can override; its Super holds them.
---@class UAssetViewWindow__Hooks : UDraggableWindow__Hooks
local UAssetViewWindow__Hooks = {}

---Overridable from Object Scripts: function This.FilterSlots() end
function UAssetViewWindow__Hooks.FilterSlots() end

