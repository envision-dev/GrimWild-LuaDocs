---@meta
---The default float precision for material's pixel shaders on mobile devices
---@class EMaterialFloatPrecisionMode
---@field public MFPM_Default EMaterialFloatPrecisionMode [0] Uses project based precision mode setting
---@field public MFPM_Full_MaterialExpressionOnly EMaterialFloatPrecisionMode [1] Force full-precision for MaterialFloat only, no effect on shader codes in .ush/.usf
---@field public MFPM_Full EMaterialFloatPrecisionMode [2] All the floats are full-precision
---@field public MFPM_Half EMaterialFloatPrecisionMode [3] Half precision, except explict 'float' in .ush/.usf
EMaterialFloatPrecisionMode = {}
