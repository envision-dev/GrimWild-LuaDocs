---@meta
---@class Pseudo2D_Cam_C : AActor
---@field public Camera UCameraComponent
---@field public GSpringArm UGSpringArmComponent
---@field public DefaultSceneRoot USceneComponent
---@field public AccumulatedTime number
---@field public SceneTime number
---@field public Curve UCurveVector
Pseudo2D_Cam_C = {}

---Event when play begins for this actor.
function Pseudo2D_Cam_C:ReceiveBeginPlay() end

---Event called every frame, if ticking is enabled
---@param DeltaSeconds number
function Pseudo2D_Cam_C:ReceiveTick(DeltaSeconds) end

