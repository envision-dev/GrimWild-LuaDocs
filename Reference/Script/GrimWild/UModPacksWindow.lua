---@meta
---Standalone window listing every available mod pack, the ones mods ship and the player's own, in two
---alphabetical lists. Reading a pack into the draft is the owner's job; this window only reports the choice.
---@class UModPacksWindow : UUserWidget
---@field protected SearchBox USearchBox
---@field protected ML_Installed UModList
---@field protected ML_Created UModList
---@field protected PackInfo UModPackInfo
---@field protected B_SetAsCurrent UGButton
---@field protected I_SetAsCurrentBlocker UGImage
---@field protected B_Delete UGButton
---@field protected I_DeleteBlocker UGImage
---@field protected B_Refresh UGButton
---@field protected B_OpenLocation UGButton
---@field protected B_Close UGButton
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

