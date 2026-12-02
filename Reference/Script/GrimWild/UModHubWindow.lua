---@meta
---Hub window for the Mod Editor. Entry point for mod creation and management.
---@class UModHubWindow : UModEditorWindowBase
---@field protected BasicInfo UModEditor_BasicInfo @BindWidget
---@field protected B_Build UGButton @BindWidget
---@field protected I_BuildBlocker UGImage @BindWidget
---@field protected B_OpenProjectFolder UGButton @BindWidget
---@field protected BuiltModInfo UModHubBuiltModInfo @BindWidget
---@field protected Builder UModBuilder @Non-null doubles as the busy guard on B_Build.
UModHubWindow = {}

---@return UWidget
function UModHubWindow:GetBuildBlockerTooltip() end

function UModHubWindow:OnBasicInfoStateChanged() end

---@param bSuccess boolean
---@param ResultPath string
function UModHubWindow:OnBuilderCompleted(bSuccess, ResultPath) end

function UModHubWindow:OnBuildPressed() end

function UModHubWindow:OnOpenProjectFolderPressed() end

---The functions of UModHubWindow that an object script can override; its Super holds them.
---@class UModHubWindow__Hooks : UModEditorWindowBase__Hooks
local UModHubWindow__Hooks = {}

