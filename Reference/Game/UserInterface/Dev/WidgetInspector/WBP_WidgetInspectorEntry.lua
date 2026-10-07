---@meta
---@class WBP_WidgetInspectorEntry_C : UWidgetInspectorEntryWidget, UUserObjectListEntry
---@field public B_CopyClassRef UGButton
---@field public B_CopyName UGButton
---@field public B_CopyPath UGButton
---@field public B_Expand UButton
---@field public B_SetAsRoot UGButton
---@field public Background UGBorder
---@field public HB_Buttons UHorizontalBox
---@field public I_DepthBackground UImage
---@field public I_Expand UImage
---@field public S_Indent USpacer
---@field public TB_Class UGTextBlock
---@field public TB_Clickable UGTextBlock
---@field public TB_Name UGTextBlock
---@field public TB_Visible UGTextBlock
---@field public Object UWidgetInspectorObject
---@field public IndentWidth integer
---@field public BGChangePerDepth number
WBP_WidgetInspectorEntry_C = {}

function WBP_WidgetInspectorEntry_C:BndEvt__WBP_WidgetInspectorEntry_B_CopyClassRef_K2Node_ComponentBoundEvent_4_OnButtonReleasedEvent__DelegateSignature() end

function WBP_WidgetInspectorEntry_C:BndEvt__WBP_WidgetInspectorEntry_B_CopyName_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

function WBP_WidgetInspectorEntry_C:BndEvt__WBP_WidgetInspectorEntry_B_CopyPath_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

function WBP_WidgetInspectorEntry_C:BndEvt__WBP_WidgetInspectorEntry_B_Expand_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_WidgetInspectorEntry_C:BndEvt__WBP_WidgetInspectorEntry_B_SetAsRoot_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called when this entry is released from the owning table and no longer represents any list item
function WBP_WidgetInspectorEntry_C:BP_OnEntryReleased() end

---Called when the expansion state of the item represented by this entry changes. Tree view entries only.
---@param bIsExpanded boolean
function WBP_WidgetInspectorEntry_C:BP_OnItemExpansionChanged(bIsExpanded) end

---Called when the selection state of the item represented by this entry changes.
---@param bIsSelected boolean
function WBP_WidgetInspectorEntry_C:BP_OnItemSelectionChanged(bIsSelected) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_WidgetInspectorEntry_C:Construct() end

function WBP_WidgetInspectorEntry_C:GenerateIndent() end

function WBP_WidgetInspectorEntry_C:GenerateVisuals() end

---@return UWidget
function WBP_WidgetInspectorEntry_C:Get_B_CopyClassRef_ToolTipWidget() end

---@return UWidget
function WBP_WidgetInspectorEntry_C:Get_B_CopyName_ToolTipWidget() end

---@return UWidget
function WBP_WidgetInspectorEntry_C:Get_B_CopyPath_ToolTipWidget() end

---@return UWidget
function WBP_WidgetInspectorEntry_C:Get_B_SetAsRoot_ToolTipWidget() end

---@return UWidget
function WBP_WidgetInspectorEntry_C:Get_Background_ToolTipWidget() end

---@return UWidget
function WBP_WidgetInspectorEntry_C:Get_TB_Class_ToolTipWidget() end

---@return string Str
function WBP_WidgetInspectorEntry_C:GetParentName() end

---@return WBP_WidgetInspector_C
function WBP_WidgetInspectorEntry_C:GetParentWidgetInspector() end

---@param In boolean
---@param Out FWidgetColorStyle @[out, modified in place]
function WBP_WidgetInspectorEntry_C:GetTextColorForBool(In, Out) end

---@param Widget UWidget
---@param ShowIndex boolean
---@return string Res
function WBP_WidgetInspectorEntry_C:GetTooltipFromWidgetChildren(Widget, ShowIndex) end

---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
---@return FEventReply
WBP_WidgetInspectorEntry_C["On Mouse Button Down 0"] = function(self, MyGeometry, MouseEvent) end

---Called when this entry is assigned a new item object to represent by the owning list view
---@param ListItemObject UObject
function WBP_WidgetInspectorEntry_C:OnListItemObjectSet(ListItemObject) end

WBP_WidgetInspectorEntry_C["Update Selection"] = function(self) end

function WBP_WidgetInspectorEntry_C:UpdateExpansion() end

