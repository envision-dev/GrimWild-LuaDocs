---@meta
---@class WBP_Liquids_C : UDraggableWindow
---@field public B_Close UGButton
---@field public B_Place UGButton
---@field public B_Remove UGButton
---@field public CB_LiquidType UGComboBoxString
---@field public ToggleBox_0 UToggleBox
WBP_Liquids_C = {}

function WBP_Liquids_C:BndEvt__WBP_EditHeat_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_Liquids_C:Construct() end

---Called when a widget is no longer referenced causing the slate resource to destroyed.  Just like
---Construct this event can be called multiple times.
function WBP_Liquids_C:Destruct() end

---@param Event EInputEvent
function WBP_Liquids_C:OnCtrlAction_Event(Event) end

