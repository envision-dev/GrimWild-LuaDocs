---@meta
---Read-only display for a single mod pack, embedded via BindWidget in UModPacksWindow. WS_State child 0 is
---the content page, child 1 is the empty ("select a pack") page.
---@class UModPackInfo : UUserWidget
---@field protected WS_State UWidgetSwitcher
---@field protected TB_Name UGTextBlock
---@field protected TB_Origin UGTextBlock
---@field protected ML_Mods UModList
---@field protected B_OpenFolder UGButton
UModPackInfo = {}

function UModPackInfo:OnOpenFolderReleased() end

