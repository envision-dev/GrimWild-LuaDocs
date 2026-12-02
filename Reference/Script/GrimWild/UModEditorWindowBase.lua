---@meta
---Base class for all Mod Editor windows. UModEditor owns every window and shows the active one; a window keeps its
---state while another one is active.
---@class UModEditorWindowBase : UGUserWidget
---@field protected OwnerEditor UModEditor
---@field public Icon UIcon @Icon used in editor tabs
---@field public ReferencedAssetId FPrimaryAssetId
UModEditorWindowBase = {}

---False for windows that live as long as the editor, which then gives their tab no close button.
---@return boolean
function UModEditorWindowBase:CanClose() end

---@return UModEditor
function UModEditorWindowBase:GetOwnerEditor() end

---Shown in the tab's tooltip.
---@return string
function UModEditorWindowBase:GetTabTitle() end

---True while the window holds changes that closing it would lose.
---@return boolean
function UModEditorWindowBase:IsDirty() end

---The functions of UModEditorWindowBase that an object script can override; its Super holds them.
---@class UModEditorWindowBase__Hooks : UGUserWidget__Hooks
local UModEditorWindowBase__Hooks = {}

