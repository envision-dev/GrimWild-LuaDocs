---@meta
---@class BP_PlaytestObjectBase_C : BP_TaskBase_C
---@field public MyCell integer
---@field public PlaceObjectWidget WBP_PlaceObjects_C
BP_PlaytestObjectBase_C = {}

function BP_PlaytestObjectBase_C:OnDestroy() end

---@param Cell integer
---@param PlaceObjectWidget WBP_PlaceObjects_C
function BP_PlaytestObjectBase_C:OnSpawn(Cell, PlaceObjectWidget) end

