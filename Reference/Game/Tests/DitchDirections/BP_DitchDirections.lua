---@meta
---@class BP_DitchDirections_C : AActor
---@field public Human USceneComponent
---@field public DefaultSceneRoot USceneComponent
---@field public RotSpeed number
---@field public Dir EGDirection
---@field public Rot number
---@field public CrosshairDistance number
---@field public bNewLook boolean
---@field public MoveTest boolean
---@field public MovementTime number
---@field public Curve_X UCurveFloat
---@field public Curve_Y UCurveFloat
---@field public AccumulatedDT number
---@field public Curve_Rot UCurveFloat
---@field public bFlipSpriteSN boolean
---@field public bForceFlip boolean
BP_DitchDirections_C = {}

function BP_DitchDirections_C:Build() end

function BP_DitchDirections_C:ConfigureDirection() end

---@param DT number
function BP_DitchDirections_C:MoveTestt(DT) end

---Event called every frame, if ticking is enabled
---@param DeltaSeconds number
function BP_DitchDirections_C:ReceiveTick(DeltaSeconds) end

function BP_DitchDirections_C:SetLook() end

---Construction script, the place to spawn components and do other setup.
function BP_DitchDirections_C:UserConstructionScript() end

