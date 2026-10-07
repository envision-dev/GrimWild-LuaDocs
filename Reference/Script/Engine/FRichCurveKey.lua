---@meta
---One key in a rich, editable float curve
---@class FRichCurveKey : Struct
---@field public Time number @Time at this key
---@field public Value number @Value at this key
---@field public ArriveTangent number @If RCIM_Cubic, the arriving tangent at this key
---@field public ArriveTangentWeight number @If RCTWM_WeightedArrive or RCTWM_WeightedBoth, the weight of the left tangent
---@field public LeaveTangent number @If RCIM_Cubic, the leaving tangent at this key
---@field public LeaveTangentWeight number @If RCTWM_WeightedLeave or RCTWM_WeightedBoth, the weight of the right tangent
FRichCurveKey = {}
