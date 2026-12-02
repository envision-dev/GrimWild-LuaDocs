---@meta
---Root widget for the Mod Editor. Manages mod editor windows and tabs; the windows themselves hold every feature.
---@class UModEditor : UGUserWidget
---@field protected B_Close UGButton @BindWidget
---@field protected SB_Tabs UPanelWidget @BindWidget Holds only the tabs; the layout around it, the close button included, belongs to other panels.
---@field protected WindowContainer UBorder @BindWidget Holds the active window only. The others stay alive in Windows, keeping their state.
---@field protected Windows TArray<UModEditorWindowBase> @In tab order. The hub is always first.
---@field protected Tabs TArray<UModEditorTab> @Tabs[i] belongs to Windows[i].
---@field protected ActiveWindow UModEditorWindowBase
UModEditor = {}

---@param Window UModEditorWindowBase
function UModEditor:ActivateWindow(Window) end

---Asks first when the window holds unsaved changes. The active window passes activation to the tab on its left.
---@param Window UModEditorWindowBase
function UModEditor:CloseWindow(Window) end

---@return UMod
function UModEditor:GetProjectMod() end

---@return FModReference
function UModEditor:GetProjectReference() end

---@return boolean
function UModEditor:IsDirty() end

function UModEditor:OnCloseConfirmed() end

function UModEditor:OnClosePressed() end

function UModEditor:OnCloseWindowConfirmed() end

---Activates the window already editing AssetId, or opens the window its asset type is edited in
---(UGDevSettings::AssetTypeTraits).
---@param AssetId FPrimaryAssetId
---@return UModEditorWindowBase
function UModEditor:OpenAssetEditor(AssetId) end

---Creates a window of InType from UGDevSettings::ModEditorWindows, gives it a tab and activates it.
---@param InType EModEditorWindowType
---@param AssetId FPrimaryAssetId
---@return UModEditorWindowBase
function UModEditor:OpenWindow(InType, AssetId) end

---The functions of UModEditor that an object script can override; its Super holds them.
---@class UModEditor__Hooks : UGUserWidget__Hooks
local UModEditor__Hooks = {}

