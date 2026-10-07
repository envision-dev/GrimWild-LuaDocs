---@meta
---@class WBP_SpriteEditor_C : USpriteEditorWindow
---@field public AtlasPayloadBox UHorizontalBox
---@field public AtlasPayloadBox_1 UHorizontalBox
---@field public B_CopySockets UGButton
---@field public B_PasteSockets UGButton
---@field public B_Remove UGButton
---@field public B_RemoveSockets UGButton
---@field public B_ReplaceSourceTexture UGButton
---@field public B_ShowImportedTexture UGButton
---@field public B_SpriteIndex_Next UGButton
---@field public B_SpriteIndex_Prev UGButton
---@field public B_Test_Export UGButton
---@field public B_Test_Import UGButton
---@field public BG_ScaleBox UScaleBox
---@field public CB_PivotPoint UGCheckBox
---@field public CB_ShowMesh UGCheckBox
---@field public CB_Sockets UGCheckBox
---@field public CB_UseCRT UGCheckBox
---@field public CBS_AssetType UGComboBoxString
---@field public GTextBlock UGTextBlock
---@field public GTextBlock_114 UGTextBlock
---@field public I_IncompleteAmountOfSprites UGImage
---@field public OffsetX UGSpinBox
---@field public OffsetY UGSpinBox
---@field public Remove_1 UGButton
---@field public SB_SizeUV_X UGSpinBox
---@field public SB_SizeUV_Y UGSpinBox
---@field public SB_StartUV_X UGSpinBox
---@field public SB_StartUV_Y UGSpinBox
---@field public Slider_Scale UGSlider
---@field public Sockets UGScrollBox
---@field public Spin_Scale UGSpinBox
---@field public TB_SizePercentX UGTextBlock
---@field public TB_SizePercentY UGTextBlock
---@field public TB_SizePX UGTextBlock
---@field public TB_SizeSlots UGTextBlock
---@field public TB_TextureSize UGTextBlock
---@field public TB_TotalSprites UGTextBlock
---@field public VB_TileSetProps UVerticalBox
---@field public WBP_OSE_Sprite WBP_OSE_Sprite_C
---@field public WBP_OSE_TileSetMaskElem WBP_OSE_TileSetMaskElem_C
---@field public WBP_OSE_TileSetMaskElem_1 WBP_OSE_TileSetMaskElem_C
---@field public WBP_OSE_TileSetMaskElem_2 WBP_OSE_TileSetMaskElem_C
---@field public WBP_OSE_TileSetMaskElem_3 WBP_OSE_TileSetMaskElem_C
---@field public WBP_OSE_TileSetMaskElem_4 WBP_OSE_TileSetMaskElem_C
---@field public WBP_OSE_TileSetMaskElem_5 WBP_OSE_TileSetMaskElem_C
---@field public WBP_OSE_TileSetMaskElem_6 WBP_OSE_TileSetMaskElem_C
---@field public WBP_OSE_TileSetMaskElem_7 WBP_OSE_TileSetMaskElem_C
---@field public InitializedScale number
---@field public SelectedScale number
---@field public Offset FVector2D
WBP_SpriteEditor_C = {}

function WBP_SpriteEditor_C:BndEvt__EUW_ObjectSpriteEditor_B_NewSocket_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

---@param Value number
function WBP_SpriteEditor_C:BndEvt__EUW_ObjectSpriteEditor_EditorUtilitySlider_64_K2Node_ComponentBoundEvent_4_OnFloatValueChangedEvent__DelegateSignature(Value) end

---@param bIsChecked boolean
function WBP_SpriteEditor_C:BndEvt__EUW_ObjectSpriteEditor_PivotPoint_K2Node_ComponentBoundEvent_1_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

function WBP_SpriteEditor_C:BndEvt__WBP_OSE_B_ReplaceSourceTexture_1_K2Node_ComponentBoundEvent_14_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SpriteEditor_C:BndEvt__WBP_OSE_B_Test_Import_K2Node_ComponentBoundEvent_16_OnButtonReleasedEvent__DelegateSignature() end

---@param bIsChecked boolean
function WBP_SpriteEditor_C:BndEvt__WBP_OSE_CB_UseCRT_K2Node_ComponentBoundEvent_6_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditor_B_Remove_K2Node_ComponentBoundEvent_18_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditor_B_SpriteIndex_Prev_K2Node_ComponentBoundEvent_24_OnButtonReleasedEvent__DelegateSignature() end

---@param bIsChecked boolean
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditor_CB_ShowMesh_K2Node_ComponentBoundEvent_22_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_B_AddSocket_1_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_B_CopySockets_K2Node_ComponentBoundEvent_20_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_B_PasteSockets_K2Node_ComponentBoundEvent_21_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_B_RemoveSockets_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_B_ReplaceSourceTexture_K2Node_ComponentBoundEvent_5_OnButtonReleasedEvent__DelegateSignature() end

---@param SelectedItem string
---@param SelectionType ESelectInfo
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_CBS_AssetType_K2Node_ComponentBoundEvent_19_OnSelectionChangedEvent__DelegateSignature(SelectedItem, SelectionType) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_OffsetX_K2Node_ComponentBoundEvent_15_OnGSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_OffsetY_K2Node_ComponentBoundEvent_17_OnGSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_Remove_1_K2Node_ComponentBoundEvent_8_OnButtonReleasedEvent__DelegateSignature() end

function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_Remove_K2Node_ComponentBoundEvent_7_OnButtonReleasedEvent__DelegateSignature() end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_SB_SizeUV_X_K2Node_ComponentBoundEvent_11_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_SB_SizeUV_Y_K2Node_ComponentBoundEvent_12_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_SB_StartUV_X_K2Node_ComponentBoundEvent_9_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_SB_StartUV_Y_K2Node_ComponentBoundEvent_10_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

---@param InValue number
---@param CommitMethod ETextCommit
function WBP_SpriteEditor_C:BndEvt__WBP_SpriteEditorWindow_Spin_Scale_K2Node_ComponentBoundEvent_13_OnGSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end

function WBP_SpriteEditor_C:Confirmed_RemoveSockets() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_SpriteEditor_C:Construct() end

function WBP_SpriteEditor_C:ForceInit() end

---@return UWidget
function WBP_SpriteEditor_C:Get_B_AddSocket_ToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:Get_B_CopySockets_ToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:Get_B_PasteSockets_ToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:Get_B_RemoveSockets_ToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:Get_B_ShowImportedTexture_ToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:Get_I_IncompleteAmountOfSprites_ToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:Get_Remove_1_ToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:Get_Remove_ToolTipWidget() end

---@return FObjectSprite
---@return boolean bSuccess
function WBP_SpriteEditor_C:GetCurrentSprite() end

---@param AsTexture 2D UTexture2D @[out, modified in place]
function WBP_SpriteEditor_C:GetCurrentSpriteTexture(AsTexture 2D) end

---@return UWidget
function WBP_SpriteEditor_C:GetToolTipWidget() end

---@return UWidget
function WBP_SpriteEditor_C:GetToolTipWidget_0() end

function WBP_SpriteEditor_C:InitEmptySpriteData() end

---@param InAssetName string
function WBP_SpriteEditor_C:InitFromAsset(InAssetName) end

function WBP_SpriteEditor_C:Remove_Confirmed() end

WBP_SpriteEditor_C["Set Background"] = function(self) end

---@param Offset FVector2D
function WBP_SpriteEditor_C:SetOffset(Offset) end

---@param SelectedScale number
---@param Method integer
function WBP_SpriteEditor_C:SetSelectedScale(SelectedScale, Method) end

function WBP_SpriteEditor_C:SetSocketData() end

function WBP_SpriteEditor_C:SetSpinBoxes() end

---@param Sprite FObjectSprite
function WBP_SpriteEditor_C:SetTextBlocks(Sprite) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_SpriteEditor_C:Tick(MyGeometry, InDeltaTime) end

