---@meta
---@class SpritePoolLifespan_C : UOptionData
SpritePoolLifespan_C = {}

---Fires when our underlying runtime option has changed, and we need to apply it.
---Example: VSync needs to set console variable; Window mode should change window mode from code.
---If the option is "pure data" (used as property in gameplay, no special updates needed), you may leave it unimplemented.
function SpritePoolLifespan_C:ApplyChanges() end

