---@meta
---Stylized single-line editable text box with Envision color style and translation support.
---@class UGEditableTextBox : UEditableTextBox, UStylizedWidget, UTranslatedWidget
---@field public EHintText FEText @Priority: 1) HintText field 2) this field. It means that if HintText is not empty, this text won't be visible. Use EText for automatic translation and HintText for FText formatting (simply calling SetHintText() is fine!)
---@field public bAllowFullscreenEdit boolean @Off for single-line: a single-line value cannot hold line breaks, so a fullscreen editor rarely fits it.
---@field public WidgetColorStyle FWidgetColorStyle @The color of the background. The text takes the contrasting foreground color in every state.
UGEditableTextBox = {}

function UGEditableTextBox:ClearFTextHint() end

---@param InText string
---@param CommitMethod ETextCommit
function UGEditableTextBox:HandleTextCommitted(InText, CommitMethod) end

---@param NewStyle FWidgetColorStyle
function UGEditableTextBox:SetWidgetColorStyle(NewStyle) end

---Data -> Widget sync. Does not trigger change/commit delegates. Defers while the user is typing.
---@param NewText string
function UGEditableTextBox:UpdateText(NewText) end

