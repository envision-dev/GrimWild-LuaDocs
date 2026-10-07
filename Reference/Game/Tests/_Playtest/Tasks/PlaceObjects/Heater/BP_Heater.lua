---@meta
---@class BP_Heater_C : BP_PlaytestObjectBase_C
---@field public Proxy_Body integer
---@field public DeltaHeat number
---@field public Proxy_Fan integer
---@field public Proxy_Top integer
---@field public FanSpeed number
---@field public Proxy_FanNullScene integer
BP_Heater_C = {}

function BP_Heater_C:CustomEvent() end

function BP_Heater_C:OnDestroy() end

---@param Cell integer
---@param PlaceObjectWidget WBP_PlaceObjects_C
function BP_Heater_C:OnSpawn(Cell, PlaceObjectWidget) end

---@param DeltaTime number
function BP_Heater_C:Tick(DeltaTime) end

