---@meta
---@class WBP_TimeSpeed_C : UUserWidget
---@field public GSpinBox_50 UGSpinBox
---@field public bCanSet boolean
WBP_TimeSpeed_C = {}

---@param InValue number
function WBP_TimeSpeed_C:BndEvt__WBP_TimeSpeed_GSpinBox_50_K2Node_ComponentBoundEvent_1_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_TimeSpeed_C:Construct() end

---@param NewTimeSpeed number
function WBP_TimeSpeed_C:OnGameSpeedChanged_Event(NewTimeSpeed) end

