---@meta
---Deprecated rules for setting transform on attachment, new functions should use FAttachmentTransformRules isntead
---@class EAttachLocation
---@field public KeepRelativeOffset EAttachLocation [0] Keeps current relative transform as the relative transform to the new parent.
---@field public KeepWorldPosition EAttachLocation [1] Automatically calculates the relative transform such that the attached component maintains the same world transform.
---@field public SnapToTarget EAttachLocation [2] Snaps location and rotation to the attach point. Calculates the relative scale so that the final world scale of the component remains the same.
---@field public SnapToTargetIncludingScale EAttachLocation [3] Snaps entire transform to target, including scale.
EAttachLocation = {}
