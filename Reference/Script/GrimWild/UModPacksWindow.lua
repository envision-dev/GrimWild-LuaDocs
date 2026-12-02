---@meta
---Standalone window listing every available mod pack, the ones mods ship and the player's own, in two
---alphabetical lists. Reading a pack into the draft is the owner's job; this window only reports the choice.
---@class UModPacksWindow : UGUserWidget
---@field protected SearchBox USearchBox @BindWidget
---@field protected ML_Installed UModList @BindWidget
---@field protected ML_Created UModList @BindWidget
---@field protected PackInfo UModPackInfo @BindWidget
---@field protected B_SetAsCurrent UGButton @BindWidget
---@field protected I_SetAsCurrentBlocker UGImage @BindWidget
---@field protected B_Delete UGButton @BindWidget
---@field protected I_DeleteBlocker UGImage @BindWidget
---@field protected B_Refresh UGButton @BindWidget
---@field protected B_OpenLocation UGButton @BindWidget
---@field protected B_Close UGButton @BindWidget
---@field public OnPackChosen MulticastDelegate|fun(PackFile: FModPackFile)
---@field public OnCloseRequested MulticastDelegate|fun()
UModPacksWindow = {}

function UModPacksWindow:OnClosePressed() end

function UModPacksWindow:OnDeleteConfirmed() end

function UModPacksWindow:OnDeletePressed() end

function UModPacksWindow:OnManagerDiscoveredModsChanged() end

function UModPacksWindow:OnOpenLocationPressed() end

---@param PackSlot UModPackSlot
function UModPacksWindow:OnPackSlotCreated(PackSlot) end

---@param InSlot UModListSlotBase
function UModPacksWindow:OnPackSlotSelected(InSlot) end

function UModPacksWindow:OnRefreshPressed() end

---@param SearchText string
function UModPacksWindow:OnSearchTextChanged(SearchText) end

function UModPacksWindow:OnSetAsCurrentPressed() end

---Shows the window and re-enumerates the available packs.
function UModPacksWindow:Open() end

---Re-enumerates the available packs and rebuilds the lists.
function UModPacksWindow:RefreshAll() end

---The functions of UModPacksWindow that an object script can override; its Super holds them.
---@class UModPacksWindow__Hooks : UGUserWidget__Hooks
local UModPacksWindow__Hooks = {}

