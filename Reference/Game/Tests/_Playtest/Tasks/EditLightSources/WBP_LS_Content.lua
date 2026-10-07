---@meta
---@class WBP_LS_Content_C : UUserWidget
---@field public HB_Position UHorizontalBox
---@field public I_PositionQ UGImage
---@field public SB_Intensity UGSpinBox
---@field public SB_PosX UGSpinBox
---@field public SB_PosY UGSpinBox
---@field public SB_Radius UGSpinBox
---@field public SB_Spotlight_ConeWidth UGSpinBox
---@field public SB_Spotlight_FacingAngle UGSpinBox
---@field public VB_DynamicOnly UVerticalBox
---@field public WBP_ColorButton WBP_ColorButton_C
---@field public Mode integer @0 = This widget is used for "New Light Source" creation. It represents a list of params to be gathered on source spawn. 1 = Used to represent existring light source. Editing fields = changing the light source.
---@field public bInitOngoing boolean
WBP_LS_Content_C = {}

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_LS_Content_C:BndEvt__WBP_LightSourceListElem_SB_PosX_K2Node_ComponentBoundEvent_1_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_LS_Content_C:BndEvt__WBP_LightSourceListElem_SB_PosY_K2Node_ComponentBoundEvent_2_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param NewColor FLinearColor
function WBP_LS_Content_C:BndEvt__WBP_LightSourceListElem_WBP_ColorButton_K2Node_ComponentBoundEvent_3_OnColorCommitted__DelegateSignature(NewColor) end

---@param InValue number
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Intensity_K2Node_ComponentBoundEvent_11_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Intensity_K2Node_ComponentBoundEvent_4_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_PosX_K2Node_ComponentBoundEvent_17_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end

---@param InValue number
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_PosY_K2Node_ComponentBoundEvent_19_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end

---@param InValue number
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Radius_K2Node_ComponentBoundEvent_15_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Radius_K2Node_ComponentBoundEvent_5_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Spotlight_ConeWidth_K2Node_ComponentBoundEvent_0_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Spotlight_ConeWidth_K2Node_ComponentBoundEvent_10_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Spotlight_FacingAngle_K2Node_ComponentBoundEvent_6_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
function WBP_LS_Content_C:BndEvt__WBP_LS_Content_SB_Spotlight_FacingAngle_K2Node_ComponentBoundEvent_8_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_LS_Content_C:Construct() end

---@param Data FLightSource @[out, modified in place]
function WBP_LS_Content_C:GatherLightSourceData(Data) end

---@return UWidget
function WBP_LS_Content_C:Get_I_PositionQ_ToolTipWidget() end

---@return ULightManager
function WBP_LS_Content_C:GetLightManager() end

---@return integer MyId
function WBP_LS_Content_C:GetMyId() end

---@param OutLightSource1 FLightSource @[out, modified in place]
---@return boolean
function WBP_LS_Content_C:GetMyLightSource(OutLightSource1) end

function WBP_LS_Content_C:PollData() end

---@param MyId integer
function WBP_LS_Content_C:ReInit(MyId) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_LS_Content_C:Tick(MyGeometry, InDeltaTime) end

