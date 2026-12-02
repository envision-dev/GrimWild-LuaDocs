---@meta
---Read-only display for a single mod pack, embedded via BindWidget in UModPacksWindow. WS_State child 0 is
---the content page, child 1 is the empty ("select a pack") page.
---@class UModPackInfo : UGUserWidget
---@field protected WS_State UWidgetSwitcher @BindWidget
---@field protected TB_Name UGTextBlock @BindWidget
---@field protected TB_Origin UGTextBlock @BindWidget
---@field protected ML_Mods UModList @BindWidget
---@field protected B_OpenFolder UGButton @BindWidget
UModPackInfo = {}

function UModPackInfo:OnOpenFolderReleased() end

---The functions of UModPackInfo that an object script can override; its Super holds them.
---@class UModPackInfo__Hooks : UGUserWidget__Hooks
local UModPackInfo__Hooks = {}

