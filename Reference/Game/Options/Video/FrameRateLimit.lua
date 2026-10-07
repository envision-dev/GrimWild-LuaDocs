---@meta
---@class FrameRateLimit_C : UOptionData
FrameRateLimit_C = {}

---Fires when our underlying runtime option has changed, and we need to apply it.
---Example: VSync needs to set console variable; Window mode should change window mode from code.
---If the option is "pure data" (used as property in gameplay, no special updates needed), you may leave it unimplemented.
function FrameRateLimit_C:ApplyChanges() end

---Apply custom rules to the value set from code/UI before it's stored in the option map.
---DO NOT make changes to the game here. Do it from ApplyOptionChanges().
---@return string ValueToSet
function FrameRateLimit_C:ConfigureValueToSet() end

---Used in ComboBoxes to generate the list of all available values for this option.
---If bTranslateText == true in Style, provide the list of Translation Keys (FNames); or plain strings otherwise.
---@param Options TArray<string> @[out, modified in place]
function FrameRateLimit_C:GetAvailableOptions(Options) end

