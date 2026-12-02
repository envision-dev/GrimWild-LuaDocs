---@meta
---Tab widget in the Mod Editor. Represents and tracks a single open editor window.
---@class UModEditorTab : UGUserWidget, UStylizedWidget
---@field protected B_Select UButton @BindWidget The whole tab is this button.
---@field protected I_Icon UGImage @BindWidget Its designer brush is kept; only the image comes from the window.
---@field protected SB_Width USizeBox @BindWidget A tab that cannot be closed drops its width override and takes the width of its content.
---@field protected B_Close UButton @BindWidget
---@field protected HoveredColorStyle FWidgetColorStyle
---@field protected PressedColorStyle FWidgetColorStyle
---@field protected ActiveColorStyle FWidgetColorStyle @Tint of the active tab when it is neither hovered nor pressed.
---@field protected OwnerEditor UModEditor
---@field protected Window UModEditorWindowBase
UModEditorTab = {}

---@return UWidget
function UModEditorTab:GetTabTooltip() end

---@return UModEditorWindowBase
function UModEditorTab:GetWindow() end

function UModEditorTab:OnCloseReleased() end

function UModEditorTab:OnSelectReleased() end

---The functions of UModEditorTab that an object script can override; its Super holds them.
---@class UModEditorTab__Hooks : UGUserWidget__Hooks
local UModEditorTab__Hooks = {}

