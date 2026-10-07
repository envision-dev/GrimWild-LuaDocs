---@meta
---@class WBP_EditLightSources_C : UDraggableWindow
---@field public B_Close UGButton
---@field public B_Hold UGButton
---@field public B_Mode_List UGButton
---@field public B_Mode_New UGButton
---@field public B_Place UGButton
---@field public B_ResetSunlight UGButton
---@field public LightSourceList WBP_LightSourceList_C
---@field public List_Content WBP_LS_Content_C
---@field public SB_BlurRadius UGSpinBox
---@field public SB_Bounce_Steps UGSpinBox
---@field public SB_Bounce_Strength UGSpinBox
---@field public SB_Brightness UGSpinBox
---@field public SB_PeakInfluence UGSpinBox
---@field public SpawnLightSourceParams WBP_LS_Content_C
---@field public SS_SunlightAmount USliderSpin
---@field public TB_Mode UToggleBox
---@field public ToggleBox_0 UToggleBox
---@field public WBP_ColorButton_2 WBP_ColorButton_C
---@field public WidgetSwitcher_0 UWidgetSwitcher
---@field public RemoveAllTooltip FEText
---@field public SelectedLightSource integer
WBP_EditLightSources_C = {}

function WBP_EditLightSources_C:BndEvt__WBP_EditLightSources_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

function WBP_EditLightSources_C:BndEvt__WBP_EditLightSources_B_ResetSunlight_K2Node_ComponentBoundEvent_5_OnButtonReleasedEvent__DelegateSignature() end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditLightSources_C:BndEvt__WBP_EditLightSources_SB_Bounce_Steps_K2Node_ComponentBoundEvent_2_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditLightSources_C:BndEvt__WBP_EditLightSources_SB_Bounce_Strength_K2Node_ComponentBoundEvent_3_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditLightSources_C:BndEvt__WBP_EditLightSources_SB_Brightness_K2Node_ComponentBoundEvent_8_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param Value number
function WBP_EditLightSources_C:BndEvt__WBP_EditLightSources_SS_SunlightAmount_K2Node_ComponentBoundEvent_10_OnSliderSpinValueEvent__DelegateSignature(Value) end

---@param Index integer
function WBP_EditLightSources_C:BndEvt__WBP_EditLightSources_ToggleBox_K2Node_ComponentBoundEvent_1_OnToggleBoxSelectionChanged__DelegateSignature(Index) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditLightSources_C:BndEvt__WBP_EditRoofs_SB_BlurRadius_K2Node_ComponentBoundEvent_1_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_EditLightSources_C:BndEvt__WBP_EditRoofs_SB_PeakInfluence_K2Node_ComponentBoundEvent_4_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_EditLightSources_C:Construct() end

function WBP_EditLightSources_C:OnLightListRefreshed() end

---@param NewColor FLinearColor
function WBP_EditLightSources_C:OnSunlightColorCommitted_Event(NewColor) end

function WBP_EditLightSources_C:PollSelectedLS() end

---@param Id integer
---@param bCallingFromListRefresh boolean
function WBP_EditLightSources_C:SelectLightSource(Id, bCallingFromListRefresh) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_EditLightSources_C:Tick(MyGeometry, InDeltaTime) end

