---@meta
---@class BP_Campfire_C : BP_PlaytestObjectBase_C
---@field public Proxy_Campfire integer
---@field public DeltaHeat number
---@field public Proxy_Fire integer
---@field public AccumulatedWorldTime number
---@field public Light_Main integer
---@field public Light_Static integer
---@field public Light_Dynamic integer
---@field public DynamicLightOffset FVector2D @X = wiggle (in cells). Valid range: [0..0.5)
---@field public InitialLightPosition FVector2D
---@field public MID_Fire UMaterialInstanceDynamic
---@field public LightIntensity number
---@field public AnimTime number
---@field public X UCurveFloat
---@field public CurveY UCurveFloat
BP_Campfire_C = {}

function BP_Campfire_C:CustomEvent() end

function BP_Campfire_C:DestroyLight() end

function BP_Campfire_C:OnDestroy() end

---@param Cell integer
---@param PlaceObjectWidget WBP_PlaceObjects_C
function BP_Campfire_C:OnSpawn(Cell, PlaceObjectWidget) end

function BP_Campfire_C:SpawnLight() end

---@param DeltaTime number
function BP_Campfire_C:Tick(DeltaTime) end

function BP_Campfire_C:TickLight() end

---@param LightSourceId integer
---@param TimeOffset number
---@param TimeSpeed number
function BP_Campfire_C:TickLightImpl(LightSourceId, TimeOffset, TimeSpeed) end

