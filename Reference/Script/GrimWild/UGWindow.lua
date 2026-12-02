---@meta
---Widget for in-game windows
---@class UGWindow : UGUserWidget
---@field public OnWidgetRemovedFromParent MulticastDelegate|fun()
UGWindow = {}

---The functions of UGWindow that an object script can override; its Super holds them.
---@class UGWindow__Hooks : UGUserWidget__Hooks
local UGWindow__Hooks = {}

