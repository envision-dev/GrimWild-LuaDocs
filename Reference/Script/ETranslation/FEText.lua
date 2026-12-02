---@meta
---Translated String
---@class FEText : Struct
---@field public bTranslate boolean @True = value gathered from FETranslationStorage. False = from inline string
---@field public TranslationKey string @Text element key. Works only if bTranslate == true
---@field public InlineText string @Untranslated text value: used if bTranslate == false instead of looking up in translation manager
FEText = {}

---Returns the text in the current language, or InlineText when bTranslate is false. With arguments, substitutes zero-based placeholders such as {0} and {1}; placeholders may be reordered or repeated. Without arguments, returns the text unchanged. The returned string does not update when the language changes.
---@param ... string|number @Values for {0}, {1}, and subsequent placeholders. Integers retain their full precision. Other types raise an error identifying the argument.
---@return string @The resolved text, with substitutions when arguments are supplied.
function FEText:Get(...) end
