---@meta
---Enumerates brush image types.
---@class ESlateBrushImageType
---@field public NoImage ESlateBrushImageType [0] No image is loaded.  Color only brushes, transparent brushes etc.
---@field public FullColor ESlateBrushImageType [1] The image to be loaded is in full color.
---@field public Linear ESlateBrushImageType [2] The image is a special texture in linear space (usually a rendering resource such as a lookup table).
---@field public Vector ESlateBrushImageType [3] The image is vector graphics and will be rendered and cached in full color using size/scale requested by slate
ESlateBrushImageType = {}
