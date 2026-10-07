---@meta
---@class WBP_GradientDesigner_C : UDraggableWindow
---@field public B_Close UGButton
---@field public B_LoadSpriteData UGButton
---@field public BG_ScaleBox UScaleBox
---@field public ETB_SpriteDataName UGEditableTextBox
---@field public HB_PreviewSlots UHorizontalBox
---@field public SB_SpriteIndex UGSpinBox
---@field public Slider_Scale UGSlider
---@field public Spin_Scale UGSpinBox
---@field public WBP_OSE_Sprite WBP_OSE_Sprite_C
---@field public PreviewSlots integer
---@field public BaseColorSlot integer
WBP_GradientDesigner_C = {}

function WBP_GradientDesigner_C:BndEvt__WBP_MaterialColorDesigner_B_LoadSpriteData_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_GradientDesigner_C:Construct() end

---@param InAssetName string
function WBP_GradientDesigner_C:InitFromAsset(InAssetName) end

---@param Context FPaintContext @[out, modified in place]
function WBP_GradientDesigner_C:OnPaint(Context) end

