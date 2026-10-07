---@meta
---@class AudioKnobLarge_C : UUserWidget
---@field public DisplayMaxTextBox UTextBlock
---@field public DisplayMinTextBox UTextBlock
---@field public LabelTextBox UTextBlock
---@field public Layer00 UImage
---@field public Layer01 UImage
---@field public Layer02 UImage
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
AudioKnobLarge_C = {}

---@param Value number
function AudioKnobLarge_C:BndEvt__Slider_K2Node_ComponentBoundEvent_2_OnFloatValueChangedEvent__DelegateSignature(Value) end

---@param Text string
---@param CommitMethod ETextCommit
function AudioKnobLarge_C:BndEvt__ValueTextBox_K2Node_ComponentBoundEvent_0_OnEditableTextCommittedEvent__DelegateSignature(Text, CommitMethod) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function AudioKnobLarge_C:Construct() end

---@param NewValue number
function AudioKnobLarge_C:OnControlValueChanged__DelegateSignature(NewValue) end

---@param NewValue number
---@param Normalized boolean
---@param UpdateText boolean
function AudioKnobLarge_C:SetNewValue(NewValue, Normalized, UpdateText) end

