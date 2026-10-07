---@meta
---@class AudioKnobSmall_C : UUserWidget
---@field public Background UImage
---@field public KnobLayer01 UImage
---@field public KnobLayer02 UImage
---@field public LabelTextBox UTextBlock
---@field public TextLayer01 UImage
---@field public UnitsText UEditableText
---@field public ValueTextBox UEditableText
---@field public Units string
---@field public ToolTip string
---@field public Label string
---@field public MaxIntegralDigits integer
---@field public MaxFractionalDigits integer
---@field public DisplayMin string
---@field public DisplayMax string
---@field public ControlValueNormalized number
---@field public ControlValueMin number
---@field public ControlValueMax number
---@field public OnControlValueChanged MulticastDelegate|fun(NewValue: number)
---@field public ControlValue number
AudioKnobSmall_C = {}

---@param Value number
function AudioKnobSmall_C:BndEvt__KnobSlider_K2Node_ComponentBoundEvent_2_OnFloatValueChangedEvent__DelegateSignature(Value) end

---@param Text string
---@param CommitMethod ETextCommit
function AudioKnobSmall_C:BndEvt__ValueTextBox_K2Node_ComponentBoundEvent_0_OnEditableTextCommittedEvent__DelegateSignature(Text, CommitMethod) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function AudioKnobSmall_C:Construct() end

---@param NewValue number
function AudioKnobSmall_C:OnControlValueChanged__DelegateSignature(NewValue) end

---@param NewValue number
---@param Normalized boolean
---@param UpdateText boolean
function AudioKnobSmall_C:SetNewValue(NewValue, Normalized, UpdateText) end

