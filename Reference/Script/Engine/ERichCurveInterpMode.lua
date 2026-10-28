---@meta
---Method of interpolation between this key and the next.
---@class ERichCurveInterpMode
---@field public RCIM_Linear ERichCurveInterpMode [0] Use linear interpolation between values.
---@field public RCIM_Constant ERichCurveInterpMode [1] Use a constant value. Represents stepped values.
---@field public RCIM_Cubic ERichCurveInterpMode [2] Cubic interpolation. See TangentMode for different cubic interpolation options.
---@field public RCIM_None ERichCurveInterpMode [3] No interpolation.
ERichCurveInterpMode = {}
