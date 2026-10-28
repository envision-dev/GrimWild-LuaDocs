---@meta
---@class FMaterialParameterInfo : Struct
---@field public Name string
---@field public Association EMaterialParameterAssociation @Whether this is a global parameter, or part of a layer or blend
---@field public Index integer @Layer or blend index this parameter is part of. INDEX_NONE for global parameters.
FMaterialParameterInfo = {}
