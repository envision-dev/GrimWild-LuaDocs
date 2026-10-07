---@meta
---@class WBP_ColorPalette_ColorSlot_C : UUserWidget
---@field public B_CP UGButton
---@field public GEditableTextBox_95 UGEditableTextBox
---@field public GTextBlock UGTextBlock
---@field public GTextBlock_28 UGTextBlock
---@field public HB_OnHovered UHorizontalBox
---@field public Image_22 UImage
---@field public Image_40 UImage
---@field public SimpleMode boolean
WBP_ColorPalette_ColorSlot_C = {}

function WBP_ColorPalette_ColorSlot_C:BndEvt__WBP_ColorPalette_ColorSlot_B_CP_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

---@param Text string
---@param CommitMethod ETextCommit
function WBP_ColorPalette_ColorSlot_C:BndEvt__WBP_ColorPalette_ColorSlot_GEditableTextBox_95_K2Node_ComponentBoundEvent_0_OnEditableTextBoxCommittedEvent__DelegateSignature(Text, CommitMethod) end

---@param Color FLinearColor
function WBP_ColorPalette_ColorSlot_C:C0_OnColorCommitted_Event(Color) end

---@param Clr FLinearColor
function WBP_ColorPalette_ColorSlot_C:ForceSetColor(Clr) end

---@param Color FColor @[out, modified in place]
function WBP_ColorPalette_ColorSlot_C:GetTargetColor(Color) end

---The system will use this event to notify a widget that the cursor has entered it. This event is NOT bubbled.
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
function WBP_ColorPalette_ColorSlot_C:OnMouseEnter(MyGeometry, MouseEvent) end

---The system will use this event to notify a widget that the cursor has left it. This event is NOT bubbled.
---@param MouseEvent FPointerEvent @Information about the input event
function WBP_ColorPalette_ColorSlot_C:OnMouseLeave(MouseEvent) end

WBP_ColorPalette_ColorSlot_C["Set Visual Color from Text Box"] = function(self) end

