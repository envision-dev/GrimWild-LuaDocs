---@meta
---Asset defining a UI category with its icon, priority and color styling.
---@class UCategoryData : UGAssetBase
---@field public Icon FPrimaryAssetId
---@field public Priority number
---@field public ColorStyle FWidgetColorStyle
UCategoryData = {}

---The functions of UCategoryData that an object script can override; its Super holds them.
---@class UCategoryData__Hooks : UGAssetBase__Hooks
local UCategoryData__Hooks = {}

