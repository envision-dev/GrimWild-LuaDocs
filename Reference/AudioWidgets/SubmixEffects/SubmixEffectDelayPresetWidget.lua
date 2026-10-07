---@meta
---@class SubmixEffectDelayPresetWidget_C : UUserWidget
---@field public LargeKnobDelay AudioKnobLarge_C
---@field public LargeKnobDelayMax AudioKnobLarge_C
---@field public LargeKnobTimeInterp AudioKnobLarge_C
SubmixEffectDelayPresetWidget_C = {}

---@param NewValue number
function SubmixEffectDelayPresetWidget_C:BndEvt__LargeKnobDelay_K2Node_ComponentBoundEvent_0_OnControlValueChanged__DelegateSignature(NewValue) end

---@param NewValue number
function SubmixEffectDelayPresetWidget_C:BndEvt__LargeKnobDelayMax_K2Node_ComponentBoundEvent_1_OnControlValueChanged__DelegateSignature(NewValue) end

---@param NewValue number
function SubmixEffectDelayPresetWidget_C:BndEvt__LargeKnobTimeInterp_K2Node_ComponentBoundEvent_2_OnControlValueChanged__DelegateSignature(NewValue) end

---@return string
function SubmixEffectDelayPresetWidget_C:GetEditorName() end

---@return string
function SubmixEffectDelayPresetWidget_C:GetIconBrushName() end

---@param Selection string
function SubmixEffectDelayPresetWidget_C:OnPresetUpdated(Selection) end

---@param DelayLength number
function SubmixEffectDelayPresetWidget_C:SetDelayLength(DelayLength) end

---@param DelayLengthMax number
function SubmixEffectDelayPresetWidget_C:SetDelayMaxLength(DelayLengthMax) end

---@param InterpTime number
function SubmixEffectDelayPresetWidget_C:SetInterpTime(InterpTime) end

