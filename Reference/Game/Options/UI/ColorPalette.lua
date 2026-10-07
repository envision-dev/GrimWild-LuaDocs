---@meta
---@class ColorPalette_C : UOption_ColorPalette
ColorPalette_C = {}

---@param InParent UPropertySlotWidget
---@param OutWidget UWidget @[out, modified in place]
function ColorPalette_C:CreateCustomWidget(InParent, OutWidget) end

---Gathers all useful object instance debug data into string
---@return string DebugString @gathered debug data. Use Append() to support gathering from child subclasses
function ColorPalette_C:GatherDebugData() end

function ColorPalette_C:K2_Initialize() end

