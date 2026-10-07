---@meta
---Stylized single-line editable text box with Envision color style and translation support.
---@class UGEditableTextBox : UEditableTextBox, UStylizedWidget, UTranslatedWidget
---@field public EHintText FEText @Priority: 1) HintText field 2) this field. It means that if HintText is not empty, this text won't be visible. Use EText for automatic translation and HintText for FText formatting (simply calling SetHintText() is fine!)
UGEditableTextBox = {}

function UGEditableTextBox:ClearFTextHint() end

---@param InText string
---@param CommitMethod ETextCommit
function UGEditableTextBox:HandleTextCommitted(InText, CommitMethod) end

---Data -> Widget sync. Does not trigger change/commit delegates. Defers while the user is typing.
---@param NewText string
function UGEditableTextBox:UpdateText(NewText) end

