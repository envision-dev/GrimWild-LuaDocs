---@meta
---A single developer console item. Represents one configurable control shown in the Dev Console window.
---@class UDevConsoleItem : UGAssetBase
---@field public Category FPrimaryAssetId
---@field public Priority number @Determines the order in which all widgets are placed in the Window
UDevConsoleItem = {}

---The functions of UDevConsoleItem that an object script can override; its Super holds them.
---@class UDevConsoleItem__Hooks : UGAssetBase__Hooks
local UDevConsoleItem__Hooks = {}

