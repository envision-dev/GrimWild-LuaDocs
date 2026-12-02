---@meta
---One row of UModCodeWorkspaceGenerator_ResolveDepsWindow: a dependency id and the installed copies that
---satisfy it. The absolute path alone identifies a copy.
---@class UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot : UGUserWidget
---@field protected TB_ModId UGTextBlock @BindWidget
---@field protected CB_Paths UGComboBoxString @BindWidget
UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot = {}

---@return string
function UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot:GetModId() end

---@return string
function UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot:GetSelectedPath() end

---The functions of UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot that an object script can override; its Super holds them.
---@class UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot__Hooks : UGUserWidget__Hooks
local UModCodeWorkspaceGenerator_ResolveDepsWindow_DepSlot__Hooks = {}

