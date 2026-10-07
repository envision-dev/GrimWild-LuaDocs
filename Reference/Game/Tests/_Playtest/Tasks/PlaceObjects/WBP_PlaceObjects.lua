---@meta
---@class WBP_PlaceObjects_C : UDraggableWindow
---@field public B_Close UGButton
---@field public GComboBoxKey_43 UGComboBoxKey
---@field public SB_Campfire_DeltaHeat UGSpinBox
---@field public SB_Heater_DeltaHeat UGSpinBox
---@field public WS_Content UWidgetSwitcher
---@field public ObjectList TMap<string, TSubclassOf<BP_PlaytestObjectBase_C>> @Key = EText translation key; 
WBP_PlaceObjects_C = {}

function WBP_PlaceObjects_C:BndEvt__WBP_EditHeat_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param SelectedItem string
---@param SelectionType ESelectInfo
function WBP_PlaceObjects_C:BndEvt__WBP_PlaceObjects_GComboBoxKey_43_K2Node_ComponentBoundEvent_1_OnSelectionChangedEvent__DelegateSignature(SelectedItem, SelectionType) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_PlaceObjects_C:Construct() end

function WBP_PlaceObjects_C:NewFunction() end

