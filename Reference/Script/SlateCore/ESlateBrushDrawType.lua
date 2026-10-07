---@meta
---Enumerates ways in which an image can be drawn.
---@class ESlateBrushDrawType
---@field public NoDrawType ESlateBrushDrawType [0] Don't do anything
---@field public Box ESlateBrushDrawType [1] Draw a 3x3 box, where the sides and the middle stretch based on the Margin
---@field public Border ESlateBrushDrawType [2] Draw a 3x3 border where the sides tile and the middle is empty
---@field public Image ESlateBrushDrawType [3] Draw an image; margin is ignored
---@field public RoundedBox ESlateBrushDrawType [4] Draw a solid rectangle with an outline and corner radius
ESlateBrushDrawType = {}
