---@meta
---@class AudioFader_C : UUserWidget
---@field public AudioTextBox AudioTextBox_C
---@field public Slider USlider
---@field public SliderShadow UImage
---@field public OnValueChanged MulticastDelegate|fun(NewValue: number)
---@field public LinToDbCurve UCurveFloat
---@field public DbToLinCurve UCurveFloat
AudioFader_C = {}

---@param Value number
function AudioFader_C:BndEvt__Slider_K2Node_ComponentBoundEvent_0_OnFloatValueChangedEvent__DelegateSignature(Value) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function AudioFader_C:Construct() end

---@param LinValue number
---@return number DbValue
function AudioFader_C:GetDbValue(LinValue) end

---@param DbValue number
---@return number LinValue
function AudioFader_C:GetLinValue(DbValue) end

---@param Text string
---@param CommitMethod ETextCommit
function AudioFader_C:OnTextCommitted(Text, CommitMethod) end

---@param NewValue number
function AudioFader_C:OnValueChanged__DelegateSignature(NewValue) end

---@param NewValue number
function AudioFader_C:SetTextValue(NewValue) end

