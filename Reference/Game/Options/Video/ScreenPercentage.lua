---@meta
---@class ScreenPercentage_C : UOptionData
ScreenPercentage_C = {}

---Fires when our underlying runtime option has changed, and we need to apply it.
---Example: VSync needs to set console variable; Window mode should change window mode from code.
---If the option is "pure data" (used as property in gameplay, no special updates needed), you may leave it unimplemented.
function ScreenPercentage_C:ApplyChanges() end

---Apply custom rules to the value set from code/UI before it's stored in the option map.
---DO NOT make changes to the game here. Do it from ApplyOptionChanges().
---@return string ValueToSet
function ScreenPercentage_C:ConfigureValueToSet() end

