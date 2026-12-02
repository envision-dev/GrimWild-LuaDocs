---@meta
---The hub's section about the mod built from the project: whether it matches the project, and publishing it.
---Compares the project with the mod only while it is ticked, that is, while the hub is the visible window.
---@class UModHubBuiltModInfo : UGUserWidget, UTranslatedWidget
---@field protected TB_State UGTextBlock @BindWidget
---@field protected TB_Version UGTextBlock @BindWidget
---@field protected TB_BuiltAt UGTextBlock @BindWidget
---@field protected B_OpenModFolder UGButton @BindWidget
---@field protected B_Publish_SteamWorkshop UGButton @BindWidget
---@field protected I_PublishBlocker UGImage @BindWidget
---@field protected OwnerEditor UModEditor
---@field protected Publisher UModPublisher_SteamWorkshop @Non-null doubles as the busy guard on B_Publish_SteamWorkshop.
UModHubBuiltModInfo = {}

---@return EModBuildState
function UModHubBuiltModInfo:GetBuildState() end

---@return UWidget
function UModHubBuiltModInfo:GetPublishBlockerTooltip() end

function UModHubBuiltModInfo:OnOpenModFolderPressed() end

---@param bSuccess boolean
function UModHubBuiltModInfo:OnPublisherCompleted(bSuccess) end

function UModHubBuiltModInfo:OnPublishPressed() end

---Fired whenever the shown status is refreshed, so the layout can style itself by state.
---Overridable from Object Scripts: function This.OnStatusRefreshed(State) end
---@param State EModBuildState
function UModHubBuiltModInfo:OnStatusRefreshed(State) end

---The functions of UModHubBuiltModInfo that an object script can override; its Super holds them.
---@class UModHubBuiltModInfo__Hooks : UGUserWidget__Hooks
local UModHubBuiltModInfo__Hooks = {}

---Fired whenever the shown status is refreshed, so the layout can style itself by state.
---Overridable from Object Scripts: function This.OnStatusRefreshed(State) end
---@param State EModBuildState
function UModHubBuiltModInfo__Hooks.OnStatusRefreshed(State) end

