---@meta
---@class CameraZoomSensitivity_C : UOptionData
CameraZoomSensitivity_C = {}

---Apply custom rules to the value set from code/UI before it's stored in the option map.
---DO NOT make changes to the game here. Do it from ApplyOptionChanges().
---@return string ValueToSet
function CameraZoomSensitivity_C:ConfigureValueToSet() end

