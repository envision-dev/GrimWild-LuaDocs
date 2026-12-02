-- Sets or clears the roof flag on every cell of the "CellFeatures" byte buffer.

local Common = require("game.dev.lib.common")

-- PARAMETERS (edit before running)
local PlaceRoof = true -- true = roof the whole level, false = uncover it

local Playtest = Common.GetPlaytestScene()
local Buffer = Playtest:GetGameLevel():GetCellBuffer_Byte("CellFeatures")

-- A flag enum value already is a single-bit mask, so it goes to the mask fill as is. Leaving the area
-- out covers the whole buffer.
local RoofMask = ECellFeatures.HasRoof
UCellBufferLib.Fill_CPU_BitMask(Buffer, RoofMask, PlaceRoof and RoofMask or 0)
