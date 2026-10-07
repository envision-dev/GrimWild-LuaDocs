---@meta
---@class WindowMode_C : UOptionData
WindowMode_C = {}

---Fires when our underlying runtime option has changed, and we need to apply it.
---Example: VSync needs to set console variable; Window mode should change window mode from code.
---If the option is "pure data" (used as property in gameplay, no special updates needed), you may leave it unimplemented.
function WindowMode_C:ApplyChanges() end

---Used in ComboBoxes to generate the list of all available values for this option.
---If bTranslateText == true in Style, provide the list of Translation Keys (FNames); or plain strings otherwise.
---@param Options TArray<string> @[out, modified in place]
function WindowMode_C:GetAvailableOptions(Options) end

function WindowMode_C:K2_Initialize() end

---@param Str string
---@return EWindowMode Out
function WindowMode_C:StringToWindowMode(Str) end

---@param WM EWindowMode
---@return string Str
function WindowMode_C:WindowModeToString(WM) end

