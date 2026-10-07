---@meta
---@class CameraMoveSensitivity_C : UOptionData
CameraMoveSensitivity_C = {}

---Apply custom rules to the value set from code/UI before it's stored in the option map.
---DO NOT make changes to the game here. Do it from ApplyOptionChanges().
---@return string ValueToSet
function CameraMoveSensitivity_C:ConfigureValueToSet() end

