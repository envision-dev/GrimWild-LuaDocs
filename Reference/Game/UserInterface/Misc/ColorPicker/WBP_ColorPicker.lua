---@meta
---@class WBP_ColorPicker_C : UColorPicker
---@field public I_Hue UImage
---@field public CurrentColor FLinearColor
---@field public bProcessCanvasDrag boolean
---@field public CurrentHue (0-360) number @If we set the color to White, the widget's Hue resets to 0.  To keep it, we need to cache it individually.
---@field public bSetColorRunning boolean
WBP_ColorPicker_C = {}

