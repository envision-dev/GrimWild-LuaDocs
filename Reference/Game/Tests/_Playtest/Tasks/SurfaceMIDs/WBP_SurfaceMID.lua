---@meta
---@class WBP_SurfaceMID_C : UDraggableWindow
---@field public B_Close UGButton
---@field public VBox UVerticalBox
---@field public MIDParamEditor WBP_MIDParamEditor_C
WBP_SurfaceMID_C = {}

function WBP_SurfaceMID_C:BndEvt__WBP_EditHeat_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_SurfaceMID_C:Construct() end

---@param MID UMaterialInstanceDynamic
function WBP_SurfaceMID_C:EditMID(MID) end

function WBP_SurfaceMID_C:RefreshList() end

