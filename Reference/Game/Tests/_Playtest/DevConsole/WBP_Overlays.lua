---@meta
---@class WBP_Overlays_C : UUserWidget
---@field public GButton_19 UGButton
---@field public Image_0 UImage
---@field public VerticalBox_1 UVerticalBox
WBP_Overlays_C = {}

function WBP_Overlays_C:BndEvt__WBP_Overlays_GButton_19_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_Overlays_C:Construct() end

---Called when a widget is no longer referenced causing the slate resource to destroyed.  Just like
---Construct this event can be called multiple times.
function WBP_Overlays_C:Destruct() end

function WBP_Overlays_C:OnOverlaysUpdated_Event() end

