---@meta
---A StaticMesh is a piece of geometry that consists of a static set of polygons.
---Static Meshes can be translated, rotated, and scaled, but they cannot have their vertices animated in any way. As such, they are more efficient
---to render than other types of geometry such as USkeletalMesh, and they are often the basic building block of levels created in the engine.
---@class UStaticMesh : UStreamableRenderAsset
---@field private LightmapUVDensity number
---@field public LightMapResolution integer @The light map resolution
---@field public LightMapCoordinateIndex integer @The light map coordinate index
---@field public DistanceFieldSelfShadowBias number @Useful for reducing self shadowing from distance field methods when using world position offset to animate the mesh's vertices.
---@field public LODForCollision integer @Specifies which mesh LOD to use for complex (per-poly) collision. Sometimes it can be desirable to use a lower poly representation for collision to reduce memory usage, improve performance and behaviour. Collision representation does not change based on distance to camera.
---@field public bGenerateMeshDistanceField boolean @Whether to generate a distance field for this mesh, which can be used by DistanceField Indirect Shadows. This is ignored if the project's 'Generate Mesh Distance Fields' setting is enabled.
---@field public bHasNavigationData boolean @If true, mesh will have NavCollision property with additional data for navmesh generation and usage. Set to false for distant meshes (always outside navigation bounds) to save memory on collision data.
---@field public bSupportUniformlyDistributedSampling boolean @Mesh supports uniformly distributed sampling in constant time. Memory cost is 8 bytes per triangle. Example usage is uniform spawning of particles.
---@field public bSupportPhysicalMaterialMasks boolean @If true, complex collision data will store UVs and face remap table for use when performing PhysicalMaterialMask lookups in cooked builds. Note the increased memory cost for this functionality.
---@field public bSupportRayTracing boolean @If true, a ray tracing acceleration structure will be built for this mesh and it may be used in ray tracing effects
---@field public bDoFastBuild boolean
---@field public bAllowCPUAccess boolean @If true, will keep geometry data CPU-accessible in cooked builds, rather than uploading to GPU memory and releasing it from CPU memory. This is required if you wish to access StaticMesh geometry data on the CPU at runtime in cooked builds (e.g. to convert StaticMesh to ProceduralMeshComponent)
---@field public bSupportGpuUniformlyDistributedSampling boolean @If true, a GPU buffer containing required data for uniform mesh surface sampling will be created at load time. It is created from the cpu data so bSupportUniformlyDistributedSampling is also required to be true.
---@field public Sockets TArray<UStaticMeshSocket> @Array of named socket locations, set up in editor and used as a shortcut instead of specifying everything explicitly to AttachComponent in the StaticMeshComponent.
---@field public PositiveBoundsExtension FVector
---@field public NegativeBoundsExtension FVector
---@field public ExtendedBounds FBoxSphereBounds
---@field protected ElementToIgnoreForTexFactor integer @Index of an element to ignore while gathering streaming texture factors. This is useful to disregard automatically generated vertex data which breaks texture factor heuristics.
---@field protected AssetUserData TArray<UAssetUserData> @Array of user data stored with the asset
UStaticMesh = {}

---Adds a new material and return its slot name
---@param Material UMaterialInterface
---@return string
function UStaticMesh:AddMaterial(Material) end

---Add a socket object in this StaticMesh.
---@param Socket UStaticMeshSocket
function UStaticMesh:AddSocket(Socket) end

---Find a socket object in this StaticMesh by name.
---Entering NAME_None will return NULL. If there are multiple sockets with the same name, will return the first one.
---@param InSocketName string
---@return UStaticMeshSocket
function UStaticMesh:FindSocket(InSocketName) end

---Returns the bounding box, in local space including bounds extension(s), of the StaticMesh asset
---@return FBox
function UStaticMesh:GetBoundingBox() end

---Returns the number of bounds of the mesh.
---@return FBoxSphereBounds
function UStaticMesh:GetBounds() end

---Gets a Material given a Material Index and an LOD number
---@param MaterialIndex integer
---@return UMaterialInterface
function UStaticMesh:GetMaterial(MaterialIndex) end

---Gets a Material index given a slot name
---@param MaterialSlotName string
---@return integer
function UStaticMesh:GetMaterialIndex(MaterialSlotName) end

---@param PlatformName string
---@return integer
function UStaticMesh:GetMinimumLODForPlatform(PlatformName) end

---@param PlatformMinimumLODs TMap<string, integer> @[out, modified in place]
function UStaticMesh:GetMinimumLODForPlatforms(PlatformMinimumLODs) end

---@param QualityLevel string
---@return integer
function UStaticMesh:GetMinimumLODForQualityLevel(QualityLevel) end

---@param QualityLevelMinimumLODs TMap<string, integer> @[out, modified in place]
function UStaticMesh:GetMinimumLODForQualityLevels(QualityLevelMinimumLODs) end

---Returns the number of LODs used by the mesh.
---@return integer
function UStaticMesh:GetNumLODs() end

---Returns number of Sections that this StaticMesh has, in the supplied LOD (LOD 0 is the highest)
---@param InLOD integer
---@return integer
function UStaticMesh:GetNumSections(InLOD) end

---Returns the number of triangles in the render data for the specified LOD.
---@param LODIndex integer
---@return integer
function UStaticMesh:GetNumTriangles(LODIndex) end

---Returns a list of sockets with the provided tag.
---@param InSocketTag string
---@return TArray<UStaticMeshSocket>
function UStaticMesh:GetSocketsByTag(InSocketTag) end

---Remove a socket object in this StaticMesh by providing it's pointer. Use FindSocket() if needed.
---@param Socket UStaticMeshSocket
function UStaticMesh:RemoveSocket(Socket) end

---@param PlatformName string
---@param InMinLOD integer
function UStaticMesh:SetMinimumLODForPlatform(PlatformName, InMinLOD) end

---@param PlatformMinimumLODs TMap<string, integer>
function UStaticMesh:SetMinimumLODForPlatforms(PlatformMinimumLODs) end

