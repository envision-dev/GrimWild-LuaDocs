---@meta
---In-game pause menu widget.
---@class UGameMenu : UGUserWidget
---@field protected B_Continue UGButton @BindWidget
---@field protected B_SaveGame UGButton @BindWidget
---@field protected B_LoadGame UGButton @BindWidget
---@field protected B_Options UGButton @BindWidget
---@field protected B_QuitToMenu UGButton @BindWidget
UGameMenu = {}

function UGameMenu:ForceQuitToMenu() end

function UGameMenu:OnContinuePressed() end

function UGameMenu:OnLoadGamePressed() end

---@param InVisibility ESlateVisibility
function UGameMenu:OnMenuVisibilityChanged(InVisibility) end

function UGameMenu:OnOptionsPressed() end

function UGameMenu:OnQuitToMenuPressed() end

function UGameMenu:OnSaveGamePressed() end

---The functions of UGameMenu that an object script can override; its Super holds them.
---@class UGameMenu__Hooks : UGUserWidget__Hooks
local UGameMenu__Hooks = {}

