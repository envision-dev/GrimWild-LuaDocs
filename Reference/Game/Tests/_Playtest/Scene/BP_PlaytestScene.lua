---@meta
---@class BP_PlaytestScene_C : APlaytestScene
---@field public Objects TMap<integer, BP_PlaytestObjectBase_C> @managed externally
BP_PlaytestScene_C = {}

---@param BufferName string
---@return FCellBufferHandle
function BP_PlaytestScene_C:GetBufferByName(BufferName) end

---@param Cell integer
---@return integer Mask
function BP_PlaytestScene_C:GetWallMask(Cell) end

---@param Index integer
---@return FPrimaryAssetId
function BP_PlaytestScene_C:TileSetToAsset(Index) end

---@param Cell integer
---@param TileSetType integer
---@param HeatCond integer
function BP_PlaytestScene_C:TryPlaceWall(Cell, TileSetType, HeatCond) end

---@param Cell integer
function BP_PlaytestScene_C:TryRemoveWall(Cell) end

---@param CellIndex integer
function BP_PlaytestScene_C:UpdateTileAndNeighborIndices(CellIndex) end

---@param CellIndex integer
---@param bPlacing boolean
---@param IsWindow boolean
BP_PlaytestScene_C["Wall Update Cell Bitmasks"] = function(self, CellIndex, bPlacing, IsWindow) end

