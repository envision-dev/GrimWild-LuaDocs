---@meta
---If using RCIM_Cubic, this enum describes how the tangents should be controlled in editor.
---@class ERichCurveTangentMode
---@field public RCTM_Auto ERichCurveTangentMode [0] Automatically calculates tangents to create smooth curves between values.
---@field public RCTM_User ERichCurveTangentMode [1] User specifies the tangent as a unified tangent where the two tangents are locked to each other, presenting a consistent curve before and after.
---@field public RCTM_Break ERichCurveTangentMode [2] User specifies the tangent as two separate broken tangents on each side of the key which can allow a sharp change in evaluation before or after.
---@field public RCTM_None ERichCurveTangentMode [3] No tangents.
---@field public RCTM_SmartAuto ERichCurveTangentMode [4] New Auto tangent that creates smoother curves than Auto.
ERichCurveTangentMode = {}
