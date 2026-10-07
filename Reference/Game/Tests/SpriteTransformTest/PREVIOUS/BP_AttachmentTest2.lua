---@meta
---@class BP_AttachmentTest2_C : AActor
---@field public One USceneComponent
---@field public Two USceneComponent
---@field public DefaultSceneRoot USceneComponent
---@field public PARENT FSpriteTransform
---@field public Two_Internal FSpriteTransform
---@field public Two_Relative FSpriteTransform
---@field public Two_Attachment FSpriteTransform
BP_AttachmentTest2_C = {}

---@param ST FSpriteTransform
---@param T FTransform @[out, modified in place]
BP_AttachmentTest2_C["Sprite Transform to Transform"] = function(self, ST, T) end

---@param T FTransform
---@param ST FSpriteTransform @[out, modified in place]
function BP_AttachmentTest2_C:TransformToSpriteTransform(T, ST) end

---Construction script, the place to spawn components and do other setup.
function BP_AttachmentTest2_C:UserConstructionScript() end

---@param Target USceneComponent
---@param Parent (World) FSpriteTransform
---@param InternalMesh FSpriteTransform
---@param Relative FSpriteTransform
---@param Attachment FSpriteTransform
function BP_AttachmentTest2_C:Work(Target, Parent (World), InternalMesh, Relative, Attachment) end

