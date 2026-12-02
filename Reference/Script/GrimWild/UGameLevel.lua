---@meta
---Represents an isolated grid of cells.
---Usage: Levels and Planets
---@class UGameLevel : UWorldObject, UCellBuffersHolder
---@field protected ActiveForceStopHandler UCellBufferForceStopHandler
---@field protected LightManager ULightManager
UGameLevel = {}

---@param Features integer
---@return string
function UGameLevel.CellFeaturesToString(Features) end

---@param Restrictions integer
---@return string
function UGameLevel.CellRestrictionsToString(Restrictions) end

---@return ULightManager
function UGameLevel:GetLightManager() end

---@return integer OutSizeX
---@return integer OutSizeY
function UGameLevel:GetSize() end

---@param SizeX integer
---@param SizeY integer
function UGameLevel:Init(SizeX, SizeY) end

---Used to get all neighbor states for tiles.
---@param BufferName string @tile buffer name (of uint8 type)
---@param CellIndex integer @target cell index
---@param BitIndex integer @target bit index inside masked tile uint8 value
---@param bDefaultState boolean @value to use if the neighbor is out of buffer bounds
---@return integer
function UGameLevel:Test_GetTileNeighborMask(BufferName, CellIndex, BitIndex, bDefaultState) end

---The functions of UGameLevel that an object script can override; its Super holds them.
---@class UGameLevel__Hooks : UWorldObject__Hooks
local UGameLevel__Hooks = {}

