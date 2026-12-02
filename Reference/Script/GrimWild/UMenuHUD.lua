---@meta
---Main UI window used in Main Menu
---@class UMenuHUD : UHUDBase
---@field protected NewGameWindowClass TSoftClassPtr<UNewGameWindow>
---@field protected NewGameWindowWidget UNewGameWindow
---@field protected LoadGameWindowClass TSoftClassPtr<ULoadGameWindow>
---@field protected LoadGameWindowWidget ULoadGameWindow
---@field protected ModsWindowWidget UModsWindow
---@field protected ModProjectsWindowWidget UModProjectsWindow
---@field public B_NewGame UGButton @BindWidget
---@field public B_LoadGame UGButton @BindWidget
---@field public B_Mods UGButton @BindWidget
---@field public B_MyMods UGButton @BindWidget
---@field public B_Options UGButton @BindWidget
---@field public B_Quit UGButton @BindWidget
---@field public B_OpenLog UGButton @BindWidget
---@field public B_OpenDevConsole UGButton @BindWidget
UMenuHUD = {}

---@return integer
function UMenuHUD.GetMenuWindowsZOrder() end

function UMenuHUD:OnLoadGamePressed() end

function UMenuHUD:OnModsPressed() end

function UMenuHUD:OnMyModsPressed() end

function UMenuHUD:OnNewGamePressed() end

function UMenuHUD:OnOpenDevConsolePressed() end

function UMenuHUD:OnOpenLogPressed() end

function UMenuHUD:OnOptionsPressed() end

function UMenuHUD:OnQuitPressed() end

---The functions of UMenuHUD that an object script can override; its Super holds them.
---@class UMenuHUD__Hooks : UHUDBase__Hooks
local UMenuHUD__Hooks = {}

