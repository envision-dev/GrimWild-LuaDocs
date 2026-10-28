---@meta
---Allows the user to type in custom text.  Only permits a single line of text to be entered.
---No Children
---Text Entry
---@class UEditableTextBox : UWidget
---@field public Text string @The text content for this editable text box widget
---@field public TextDelegate Delegate|fun(): string @A bindable delegate to allow logic to drive the text of the widget
---@field public WidgetStyle FEditableTextBoxStyle @The style
---@field public HintText string @Hint text that appears when there is no text in the text box
---@field public HintTextDelegate Delegate|fun(): string @A bindable delegate to allow logic to drive the hint text of the widget
---@field public IsReadOnly boolean @Sets the Text Box as Readonly to prevent it from being modified interactively by the user
---@field public IsPassword boolean @Sets whether this text box is for storing a password
---@field public MinimumDesiredWidth number @The minimum desired size for the text
---@field public IsCaretMovedWhenGainFocus boolean @Workaround as we lose focus when the auto completion closes.
---@field public SelectAllTextWhenFocused boolean @Whether to select all text when the user clicks to give focus on the widget
---@field public RevertTextOnEscape boolean @Whether to allow the user to back out of changes when they press the escape key
---@field public ClearKeyboardFocusOnCommit boolean @Whether to clear keyboard focus when pressing enter to commit changes
---@field public SelectAllTextOnCommit boolean @Whether to select all text when pressing enter to commit changes
---@field public AllowContextMenu boolean @Whether the context menu can be opened
---@field public KeyboardType EVirtualKeyboardType|integer @If we're on a platform that requires a virtual keyboard, what kind of keyboard should this widget use?
---@field public VirtualKeyboardOptions FVirtualKeyboardOptions @Additional options to use for the virtual keyboard summoned by this widget
---@field public VirtualKeyboardTrigger EVirtualKeyboardTrigger|integer @The type of event that will trigger the display of the virtual keyboard
---@field public VirtualKeyboardDismissAction EVirtualKeyboardDismissAction|integer @What action should be taken when the virtual keyboard is dismissed?
---@field public Justification ETextJustify @How the text should be aligned with the margin.
---@field public OverflowPolicy ETextOverflowPolicy @Sets what happens to text that is clipped and doesn't fit within the clip rect for this widget
---@field public ShapedTextOptions FShapedTextOptions @Controls how the text within this widget should be shaped.
---@field public OnTextChanged MulticastDelegate|fun(Text: string) @Called whenever the text is changed programmatically or interactively by the user
---@field public OnTextCommitted MulticastDelegate|fun(Text: string, CommitMethod: ETextCommit) @Called whenever the text is committed.  This happens when the user presses enter or the text box loses focus.
UEditableTextBox = {}

function UEditableTextBox:ClearError() end

---Gets the widget text
---@return string
function UEditableTextBox:GetText() end

---@return boolean
function UEditableTextBox:HasError() end

---@param Text string
function UEditableTextBox:OnEditableTextBoxChangedEvent__DelegateSignature(Text) end

---@param Text string
---@param CommitMethod ETextCommit
function UEditableTextBox:OnEditableTextBoxCommittedEvent__DelegateSignature(Text, CommitMethod) end

---@param InError string
function UEditableTextBox:SetError(InError) end

---@param color FLinearColor
function UEditableTextBox:SetForegroundColor(color) end

---Sets the Hint text that appears when there is no text in the text box
---@param InText string
function UEditableTextBox:SetHintText(InText) end

---@param bIsPassword boolean
function UEditableTextBox:SetIsPassword(bIsPassword) end

---Sets the Text as Readonly to prevent it from being modified interactively by the user
---@param bReadOnly boolean
function UEditableTextBox:SetIsReadOnly(bReadOnly) end

---@param InJustification ETextJustify
function UEditableTextBox:SetJustification(InJustification) end

---Directly sets the widget text.
---Warning: This will wipe any binding created for the Text property!
---@param InText string @The text to assign to the widget
function UEditableTextBox:SetText(InText) end

---Set the text overflow policy for this text box.
---@param InOverflowPolicy ETextOverflowPolicy @the new text overflow policy.
function UEditableTextBox:SetTextOverflowPolicy(InOverflowPolicy) end

