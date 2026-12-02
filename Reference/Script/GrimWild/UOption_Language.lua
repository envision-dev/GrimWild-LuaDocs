---@meta
---NOTE: underlying option value is Culture, not LanguageData option ID!
---e.g. if the user has two mods that both add Spanish language, they'll all add just "Spanish" into the option window.
---In this case, their text elements merge, and the latter overwrites existing values.
---@class UOption_Language : UOptionData
UOption_Language = {}

---@param OptionId string
---@return string
function UOption_Language:GetComboBoxOptionName(OptionId) end

---The functions of UOption_Language that an object script can override; its Super holds them.
---@class UOption_Language__Hooks : UOptionData__Hooks
local UOption_Language__Hooks = {}

