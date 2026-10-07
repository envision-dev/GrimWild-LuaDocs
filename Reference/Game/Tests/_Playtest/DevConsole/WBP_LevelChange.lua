---@meta
---@class WBP_LevelChange_C : UUserWidget
---@field public GButton_5 UGButton
---@field public GButton_7 UGButton
---@field public GComboBoxString_128 UGComboBoxString
WBP_LevelChange_C = {}

function WBP_LevelChange_C:BndEvt__WBP_GameHUD_GButton_5_K2Node_ComponentBoundEvent_5_OnButtonReleasedEvent__DelegateSignature() end

function WBP_LevelChange_C:BndEvt__WBP_GameHUD_GButton_7_K2Node_ComponentBoundEvent_11_OnButtonReleasedEvent__DelegateSignature() end

---@param SelectedItem string
---@param SelectionType ESelectInfo
function WBP_LevelChange_C:BndEvt__WBP_GameHUD_GComboBoxString_128_K2Node_ComponentBoundEvent_12_OnSelectionChangedEvent__DelegateSignature(SelectedItem, SelectionType) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_LevelChange_C:Construct() end

---@return ELevelChangeType
function WBP_LevelChange_C:GetSelectedEnum() end

