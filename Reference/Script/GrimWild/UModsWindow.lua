---@meta
---Main menu window for enabling/disabling mods. Player actions on ML_Discovered/ML_Enabled only edit a
---local draft; the draft is validated after every change but only reaches UModManager when the player
---explicitly presses Apply.
---@class UModsWindow : UGUserWidget
---@field protected B_Close UGButton @BindWidget
---@field protected SearchBox USearchBox @BindWidget
---@field protected ML_Discovered UModList @BindWidget
---@field protected ML_Enabled UModList @BindWidget
---@field protected B_Apply UGButton @BindWidget
---@field protected B_Fix UGButton @BindWidget
---@field protected B_Reset UGButton @BindWidget
---@field protected B_ModPacks UGButton @BindWidget
---@field protected B_SaveAsPack UGButton @BindWidget
---@field protected B_DisableAll UGButton @BindWidget
---@field protected B_Refresh UGButton @BindWidget
---@field protected B_OpenModsFolder UGButton @BindWidget
---@field protected B_DownloadMissing UGButton @BindWidget Visible only while the draft holds at least one entry that resolves to nothing installed.
---@field protected I_UnappliedChangesPresent UGImage @BindWidget Decorative indicator only (Close is never hard-blocked); the confirmation happens in OnClosePressed.
---@field protected HB_Issues_Warnings UHorizontalBox @BindWidget
---@field protected TB_IssueNumber_Warning UGTextBlock @BindWidget
---@field protected I_Warning UGImage @BindWidget
---@field protected HB_Issues_Errors UHorizontalBox @BindWidget
---@field protected TB_IssueNumber_Error UGTextBlock @BindWidget
---@field protected I_Error UGImage @BindWidget
---@field protected ModInfo UModInfo @BindWidget
---@field protected ForkModOptionsWindowWidget UForkModOptionsWindow @Owned dialogs, created on demand and destroyed on close (see OnCloseRequested handlers below).
---@field protected ModResolverWindowWidget UModResolverWindow_SteamWorkshop
---@field protected ModPacksWindowWidget UModPacksWindow
---@field protected SaveModListAsPackWindowWidget USaveModListAsPackWindow
---@field protected CodeWorkspaceGenerator UModCodeWorkspaceGenerator @The only strong reference keeping a generation alive; non-null doubles as the busy guard.
UModsWindow = {}

---@return integer
function UModsWindow:GetErrorCount() end

---@return UWidget
function UModsWindow:GetErrorsTooltip() end

---@return integer
function UModsWindow:GetWarningCount() end

---@return UWidget
function UModsWindow:GetWarningsTooltip() end

function UModsWindow:OnApplyPressed() end

function UModsWindow:OnApplyWithIssuesConfirmed() end

function UModsWindow:OnCloseConfirmed() end

function UModsWindow:OnClosePressed() end

---@param bSuccess boolean
---@param ResultPath string
function UModsWindow:OnCodeWorkspaceGeneratorCompleted(bSuccess, ResultPath) end

function UModsWindow:OnDisableAllConfirmed() end

function UModsWindow:OnDisableAllPressed() end

function UModsWindow:OnDownloadMissingPressed() end

---@param bSuccess boolean
---@param FileId string
function UModsWindow:OnDownloadMissingSubscribeComplete(bSuccess, FileId) end

function UModsWindow:OnFixPressed() end

function UModsWindow:OnForkModOptionsWindowCloseRequested() end

function UModsWindow:OnManagerDiscoveredModsChanged() end

function UModsWindow:OnManagerEnabledModsChanged() end

---@param DependencyId string
function UModsWindow:OnModInfoDependencyClicked(DependencyId) end

---@param Reference FModReference
function UModsWindow:OnModInfoForkClicked(Reference) end

---@param Reference FModReference
function UModsWindow:OnModInfoGenerateCodeWorkspaceClicked(Reference) end

---@param Reference FModReference
function UModsWindow:OnModInfoGetFromWorkshopClicked(Reference) end

function UModsWindow:OnModPacksPressed() end

function UModsWindow:OnModPacksWindowCloseRequested() end

function UModsWindow:OnModResolverWindowCloseRequested() end

function UModsWindow:OnOpenModsFolderPressed() end

---@param PackFile FModPackFile
function UModsWindow:OnPackChosen(PackFile) end

function UModsWindow:OnRefreshPressed() end

function UModsWindow:OnReplaceDraftWithPackConfirmed() end

function UModsWindow:OnResetConfirmed() end

function UModsWindow:OnResetPressed() end

function UModsWindow:OnSaveAsPackPressed() end

function UModsWindow:OnSaveModListAsPackWindowCloseRequested() end

---@param SearchText string
function UModsWindow:OnSearchTextChanged(SearchText) end

---@param InSlot UModSlot
function UModsWindow:OnSlotCreated(InSlot) end

---@param InSlot UModSlot
function UModsWindow:OnSlotDisableClicked(InSlot) end

---@param InSlot UModSlot
function UModsWindow:OnSlotEnableClicked(InSlot) end

---@param InSlot UModSlot
function UModsWindow:OnSlotMoveDownClicked(InSlot) end

---@param InSlot UModSlot
function UModsWindow:OnSlotMoveUpClicked(InSlot) end

---@param InSlot UModListSlotBase
function UModsWindow:OnSlotSelected(InSlot) end

---@param Progress TArray<FWorkshopDownloadProgress>
function UModsWindow:OnWorkshopDownloadProgressUpdated(Progress) end

---Shows the window and re-runs mod discovery. Called by UMenuHUD in place of a bare SetVisibility.
function UModsWindow:Open() end

---The functions of UModsWindow that an object script can override; its Super holds them.
---@class UModsWindow__Hooks : UGUserWidget__Hooks
local UModsWindow__Hooks = {}

