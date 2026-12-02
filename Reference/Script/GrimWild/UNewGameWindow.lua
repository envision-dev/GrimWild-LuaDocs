---@meta
---Main menu window for starting a new game session.
---@class UNewGameWindow : UGUserWidget
---@field protected B_Close UGButton @BindWidget
UNewGameWindow = {}

function UNewGameWindow:OnClosePressed() end

---The functions of UNewGameWindow that an object script can override; its Super holds them.
---@class UNewGameWindow__Hooks : UGUserWidget__Hooks
local UNewGameWindow__Hooks = {}

