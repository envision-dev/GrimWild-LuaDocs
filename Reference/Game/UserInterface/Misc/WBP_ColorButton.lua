---@meta
---@class WBP_ColorButton_C : UUserWidget
---@field public GButton_14 UGButton
---@field public Image_23 UImage
---@field public ColorNow FLinearColor
---@field public OnColorCommitted MulticastDelegate|fun(NewColor: FLinearColor)
WBP_ColorButton_C = {}

function WBP_ColorButton_C:BndEvt__WBP_ColorButton_GButton_14_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_ColorButton_C:Construct() end

---@param NewColor FLinearColor
function WBP_ColorButton_C:OnColorCommitted__DelegateSignature(NewColor) end

---@param Color FLinearColor
function WBP_ColorButton_C:OnColorCommitted_Event(Color) end

---@param InitialColor FLinearColor
function WBP_ColorButton_C:SetColor(InitialColor) end

