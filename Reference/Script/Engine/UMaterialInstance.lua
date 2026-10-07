---@meta
---@class UMaterialInstance : UMaterialInterface
---@field public Parent UMaterialInterface @Parent material.
---@field public bHasStaticPermutationResource boolean @Indicates whether the instance has static permutation resources (which are required when static parameters are present) Read directly from the rendering thread, can only be modified with the use of a FMaterialUpdateContext. When true, StaticPermutationMaterialResources will always be valid and non-null.
---@field public bOverrideSubsurfaceProfile boolean @Defines if SubsurfaceProfile from this instance is used or it uses the parent one.
---@field public ScalarParameterValues TArray<FScalarParameterValue> @Scalar parameters.
---@field public VectorParameterValues TArray<FVectorParameterValue> @Vector parameters.
---@field public TextureParameterValues TArray<FTextureParameterValue> @Texture parameters.
---@field public FontParameterValues TArray<FFontParameterValue> @Font parameters.
---@field public BasePropertyOverrides FMaterialInstanceBasePropertyOverrides
UMaterialInstance = {}

