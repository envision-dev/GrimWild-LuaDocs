---@meta
---@class BP_AttachmentTest_v4_C : AActor
---@field public Cube2 UStaticMeshComponent
---@field public Cube1 UStaticMeshComponent
---@field public Cube UStaticMeshComponent
---@field public Three UStaticMeshComponent
---@field public Two UStaticMeshComponent
---@field public One UStaticMeshComponent
---@field public DefaultSceneRoot USceneComponent
BP_AttachmentTest_v4_C = {}

---@param Scene USceneComponent
---@param InternalMeshT FSpriteTransform
---@param RelativeT FSpriteTransform
---@param AttachmentT FSpriteTransform
---@param AnimationT FSpriteTransform
---@param ParentT FSpriteTransform
---@param MyTransform FSpriteTransform @[out, modified in place]
function BP_AttachmentTest_v4_C:DTU(Scene, InternalMeshT, RelativeT, AttachmentT, AnimationT, ParentT, MyTransform) end

---@param Scene USceneComponent
---@param InternalMeshT FSpriteTransform
---@param RelativeT FSpriteTransform
---@param AttachmentT FSpriteTransform
---@param AnimationT FSpriteTransform
---@param ParentT FSpriteTransform
---@param MyTransform FSpriteTransform @[out, modified in place]
BP_AttachmentTest_v4_C["DTU_no-attachment-no-anims"] = function(self, Scene, InternalMeshT, RelativeT, AttachmentT, AnimationT, ParentT, MyTransform) end

---@param SpriteTransform FSpriteTransform @[out, modified in place]
function BP_AttachmentTest_v4_C:GetAttachmentTransform(SpriteTransform) end

---Construction script, the place to spawn components and do other setup.
function BP_AttachmentTest_v4_C:UserConstructionScript() end

