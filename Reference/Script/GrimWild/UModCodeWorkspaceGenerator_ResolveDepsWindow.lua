---@meta
---Fullscreen dialog shown by UModCodeWorkspaceGenerator when a dependency has more than one installed copy
---to point the mod author's IDE at. Only ambiguous dependencies are listed; a missing one is a log warning.
---The chosen paths are read back through GetResolvedChoices().
---@class UModCodeWorkspaceGenerator_ResolveDepsWindow : UGUserWidget
---@field protected SB_Deps UGScrollBox @BindWidget
---@field protected TB_Title UGTextBlock @BindWidget
---@field protected B_Resolve UGButton @BindWidget
---@field protected B_Cancel UGButton @BindWidget
---@field protected DepSlotClass TSubclassOf<UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot> @The row widget is meaningless outside this window, so it is set per-widget rather than in settings.
---@field protected DepSlots TArray<UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot>
---@field public OnDepsResolved MulticastDelegate|fun()
---@field public OnDepsCancelled MulticastDelegate|fun()
UModCodeWorkspaceGenerator_ResolveDepsWindow = {}

---Mod id to the absolute path chosen for it.
---@return TMap<string, string>
function UModCodeWorkspaceGenerator_ResolveDepsWindow:GetResolvedChoices() end

function UModCodeWorkspaceGenerator_ResolveDepsWindow:OnCancelPressed() end

function UModCodeWorkspaceGenerator_ResolveDepsWindow:OnResolvePressed() end

---The functions of UModCodeWorkspaceGenerator_ResolveDepsWindow that an object script can override; its Super holds them.
---@class UModCodeWorkspaceGenerator_ResolveDepsWindow__Hooks : UGUserWidget__Hooks
local UModCodeWorkspaceGenerator_ResolveDepsWindow__Hooks = {}

