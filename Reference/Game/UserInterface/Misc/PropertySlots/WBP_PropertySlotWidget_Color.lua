---@meta
---@class WBP_PropertySlotWidget_Color_C : UPropertySlotWidget_Color
---@field public B_Color UButton
---@field public B_ColorPicker UGButton
---@field public GTextBlock_34 UGTextBlock
---@field public Image_45 UImage
WBP_PropertySlotWidget_Color_C = {}

function WBP_PropertySlotWidget_Color_C:BndEvt__WBP_PropertySlotWidget_Color_B_Color_K2Node_ComponentBoundEvent_2_OnButtonHoverEvent__DelegateSignature() end

function WBP_PropertySlotWidget_Color_C:BndEvt__WBP_PropertySlotWidget_Color_B_Color_K2Node_ComponentBoundEvent_3_OnButtonHoverEvent__DelegateSignature() end

function WBP_PropertySlotWidget_Color_C:BndEvt__WBP_PropertySlotWidget_Color_B_ColorPicker_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

function WBP_PropertySlotWidget_Color_C:BndEvt__WBP_PropertySlotWidget_Color_GButton_51_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

---@param Color FLinearColor
function WBP_PropertySlotWidget_Color_C:ColorPicker_OnColorCommitted(Color) end

---@return string
function WBP_PropertySlotWidget_Color_C:GetWidgetValue() end

---@param bReadOnly boolean
function WBP_PropertySlotWidget_Color_C:SetReadOnly(bReadOnly) end

---@param InValue string
function WBP_PropertySlotWidget_Color_C:SetWidgetValue(InValue) end

