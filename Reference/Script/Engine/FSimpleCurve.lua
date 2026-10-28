---@meta
---A rich, editable float curve
---@class FSimpleCurve : FRealCurve, Struct
---@field public InterpMode ERichCurveInterpMode @Interpolation mode between this key and the next
---@field public Keys TArray<FSimpleCurveKey> @Sorted array of keys
FSimpleCurve = {}
