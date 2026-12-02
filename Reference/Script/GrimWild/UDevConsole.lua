---@meta
---Developer console window.
---@class UDevConsole : UDraggableWindow
---@field protected B_Close UButton @BindWidget
UDevConsole = {}

---@param OutTypes TArray<string> @[out, modified in place]
function UDevConsole.GetAllPrimaryAssetTypes(OutTypes) end

function UDevConsole:OnClosePressed() end

---The functions of UDevConsole that an object script can override; its Super holds them.
---@class UDevConsole__Hooks : UDraggableWindow__Hooks
local UDevConsole__Hooks = {}

