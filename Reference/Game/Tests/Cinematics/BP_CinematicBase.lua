---@meta
---@class BP_CinematicBase_C : AActor
---@field public DefaultSceneRoot USceneComponent
---@field public TimeBetweenExporting number
---@field public ExportDeltaTime number
---@field public ExportFolder string @Absolute Path
---@field public ExportResolution FVector2D
---@field public ExportName string @Without extension, like "MyScene"
---@field public CurrentDeltaTime number
---@field public TimeFromStart number
---@field public CurrentFrame integer
---@field public FramesToExport integer
---@field public bMainScene boolean
---@field public bRunning boolean
---@field public bPreviewing boolean
---@field public StartFrameToScreenshot integer @frames >= this are exported to the disk
---@field public CameraLoc_Start FVector2D
---@field public Zoom_Start number
---@field public Zoom_End number
---@field public CameraLoc_End FVector2D
BP_CinematicBase_C = {}

---@param DeltaTime number
function BP_CinematicBase_C:CustomTick(DeltaTime) end

---@param DT number
function BP_CinematicBase_C:CustomTickBase(DT) end

function BP_CinematicBase_C:DebugCurrentFrame() end

---@return number TargetTime
function BP_CinematicBase_C:GetTimeToRender() end

---Event called every frame, if ticking is enabled
---@param DeltaSeconds number
function BP_CinematicBase_C:ReceiveTick(DeltaSeconds) end

function BP_CinematicBase_C:RenderFrame() end

---@return boolean
function BP_CinematicBase_C:ShouldMakeScreenshotThisFrame() end

---@param bPreview boolean
function BP_CinematicBase_C:Start(bPreview) end

