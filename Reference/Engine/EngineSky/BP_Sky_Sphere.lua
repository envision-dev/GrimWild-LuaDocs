---@meta
---Customizable sky sphere that mimics the effects of atmospheric fog
---@class BP_Sky_Sphere_C : AActor
---@field public SkySphereMesh UStaticMeshComponent
---@field public Base USceneComponent
BP_Sky_Sphere_C = {}

function BP_Sky_Sphere_C:RefreshMaterial() end

function BP_Sky_Sphere_C:UpdateSunDirection() end

---Construction script, the place to spawn components and do other setup.
function BP_Sky_Sphere_C:UserConstructionScript() end

