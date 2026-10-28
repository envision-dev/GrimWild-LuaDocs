---@meta
---A Material Function is a collection of material expressions that can be reused in different materials
---@class UMaterialFunctionInterface : UObject
---@field public StateId FGuid @Used by materials using this function to know when to recompile.
---@field protected MaterialFunctionUsage EMaterialFunctionUsage|integer @The intended usage of this function, required for material layers.
UMaterialFunctionInterface = {}

