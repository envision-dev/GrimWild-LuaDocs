---@meta
---@class TextureAtlasSizeInSlots_C : UOptionData
TextureAtlasSizeInSlots_C = {}

---Fires when our underlying runtime option has changed, and we need to apply it.
---Example: VSync needs to set console variable; Window mode should change window mode from code.
---If the option is "pure data" (used as property in gameplay, no special updates needed), you may leave it unimplemented.
function TextureAtlasSizeInSlots_C:ApplyChanges() end

---Used in ComboBoxes to generate the list of all available values for this option.
---If bTranslateText == true in Style, provide the list of Translation Keys (FNames); or plain strings otherwise.
---@param Options TArray<string> @[out, modified in place]
function TextureAtlasSizeInSlots_C:GetAvailableOptions(Options) end

