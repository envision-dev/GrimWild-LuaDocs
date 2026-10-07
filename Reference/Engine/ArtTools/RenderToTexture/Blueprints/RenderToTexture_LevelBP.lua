---@meta
---@class RenderToTexture_LevelBP_C : APawn
---@field public PreviewMesh UStaticMeshComponent
---@field public TilingPreviewCapture USceneCaptureComponent2D
---@field public PlaneMesh UStaticMeshComponent
---@field public Camera1 UCameraComponent
---@field public Root UStaticMeshComponent
---@field public RotationArray TArray<FRotator>
---@field public ResolutionMultiplier integer @Resolution Multiplier for capturing high res shots.
---@field public BaseColor boolean
---@field public Specular boolean
---@field public Metallic boolean
---@field public Normal boolean
---@field public Opacity boolean
---@field public Roughness boolean
---@field public AmbientOcclusion boolean
---@field public MaterialAmbientOcclusion boolean
---@field public BufferCommands string @This is the string that the blueprint enters to specify which buffer targets to export.
---@field public ResCommand string
---@field public SheetSize number @Can be used to modify size of the render sheet. In most cases there is no need to change this.
---@field public ShotCommand string
---@field public MeshScale number @Only change this if for some reason the mesh has innaccurate bounds. Always watch the preview for edge artifacts when adjusting scale.
---@field public MaterialColor2 FLinearColor
---@field public SectorSize number
---@field public InitialOffset FVector
---@field public initialscale number
---@field public Internalscalefactor number
---@field public StaticMeshComponent UStaticMeshComponent
---@field public LevelStaticMeshActorArray TArray<AActor>
---@field public LightVector FVector @Only used when no directional light is specified. This lets you set which light vector to capture depths from.
---@field public Unwrap boolean @When this box is checked the mesh will unwrap. Requires the "UnwrapUVsforRender" material function be hooked up to worldpositionoffset.
---@field public Axis 1 Rotations integer @More than one rotation does not serve many useful purposes since generally frames will repeat.
---@field public Axis 2 Rotations integer @A second flipbook rotation can be used to create more chaotic motion.
---@field public Unwrap2sidedMIDlistA TArray<UMaterialInstanceDynamic>
---@field public Unwrap2sidedMIDListB TArray<UMaterialInstanceDynamic>
---@field public DepthMeshInitialSize FVector
---@field public DepthMID UMaterialInstanceDynamic
---@field public TextSize number @How large the vector/size info text is.
---@field public Count integer
---@field public PhysStaticMeshes TArray<UStaticMeshComponent>
---@field public StaticMobilityMeshes TArray<UStaticMeshComponent>
---@field public SavedMeshComponents TArray<UStaticMeshComponent>
---@field public SceneDepthWorldUnits boolean
---@field public DisplacementMin number @The min world value to use for displacement.
---@field public DisplacementMax number @The max world value to use for displacement.
---@field public DebugDisplacementDepth boolean @When this is enabled, all meshes will be rendered with the displacement material so you can adjust the min/max values to get the best precision. The color will clip to red if white or black are exceeded so that you can get very close to the full range in your displacement texture.
---@field public ImposterArray TArray<FTransform>
---@field public PreviewLocation FVector @This setting has a 3d widget that you can drag around the world. It lets you move the preview location around.
---@field public ImposterMeshComponents TArray<UStaticMeshComponent>
---@field public BackgroundSheetMID UMaterialInstanceDynamic
---@field public Max Pitch/Roll number @You can limit the pitch/roll. Most useful when not using physics so that grass etc spawns mostly upwards.
---@field public SceneColor boolean @Scene Color will automatically be output when rendering motion vectors, depths or lightmaps.
---@field public FlipbookMeshes TArray<UStaticMeshComponent>
---@field public OffsetVectors TArray<FVector>
---@field public CurrentRenderLoc FVector
---@field public MaterialChoice UMaterialInstance
---@field public MVFloors TArray<UStaticMeshComponent>
---@field public FlipbookMID UMaterialInstanceDynamic
---@field public UnwrappedMotionVectorMeshes TArray<UStaticMeshComponent>
---@field public MotionVectorIntensityBoost number @Useful to get better precision when the motion vectors are small. Remember to apply the inverse of this number as the vector strength in the flipbook material.
---@field public sRGB boolean
---@field public MotionVectorMaterial UMaterialInstanceConstant
---@field public MotionVectorsApplied UMaterialInstanceConstant
---@field public MotionVectorsApplied_Imposter UMaterialInstanceConstant
---@field public MIDList TArray<UMaterialInstanceDynamic>
---@field public PolyCenter FVector
---@field public TilingAmount number @Tiling amount for the preview image
---@field public UVIndex number @Which UV index to use for rendering motion vectors. Needs to be uniquely unwrapped with appropriate padding.
---@field public NewVar UMaterialInstanceDynamic
RenderToTexture_LevelBP_C = {}

---@param Meshes TArray<UStaticMeshComponent> @[out, modified in place]
---@return number Min
---@return number Max
RenderToTexture_LevelBP_C["Find Z Bounds"] = function(self, Meshes) end

function RenderToTexture_LevelBP_C:FlipBook() end

RenderToTexture_LevelBP_C["Imposter Sprites"] = function(self) end

RenderToTexture_LevelBP_C["Match Level Actors to Imposter Array"] = function(self) end

RenderToTexture_LevelBP_C["Particle System Frame Dump"] = function(self) end

---Event when play begins for this actor.
function RenderToTexture_LevelBP_C:ReceiveBeginPlay() end

---@param MID UMaterialInstanceDynamic @[out, modified in place]
RenderToTexture_LevelBP_C["Render Depth Map"] = function(self, MID) end

RenderToTexture_LevelBP_C["Render Lightmap"] = function(self) end

RenderToTexture_LevelBP_C["Render LIghtmap 2-sided"] = function(self) end

RenderToTexture_LevelBP_C["Render Random Tiling Physics Drop"] = function(self) end

RenderToTexture_LevelBP_C["Render Tiling Material"] = function(self) end

RenderToTexture_LevelBP_C["Render Tiling Material from Meshes"] = function(self) end

RenderToTexture_LevelBP_C["Render Unwrapped Mesh To Textures"] = function(self) end

RenderToTexture_LevelBP_C["Set Buffer Commands"] = function(self) end

RenderToTexture_LevelBP_C["Set up MPC"] = function(self) end

---@param Visible boolean
RenderToTexture_LevelBP_C["Setup Collision"] = function(self, Visible) end

---Construction script, the place to spawn components and do other setup.
function RenderToTexture_LevelBP_C:UserConstructionScript() end

