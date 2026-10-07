---@meta
---@class WBP_WidgetInspector_C : UWidgetInspector
---@field public B_Close UGButton
---@field public B_Refresh UGButton
---@field public B_ResetRootWidget UGButton
---@field public TB_Clickable UGTextBlock
---@field public TB_Visible UGTextBlock
WBP_WidgetInspector_C = {}

function WBP_WidgetInspector_C:BndEvt__WBP_WidgetInspector_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

function WBP_WidgetInspector_C:BndEvt__WBP_WidgetInspector_B_ResetRootWidget_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

function WBP_WidgetInspector_C:BndEvt__WBP_WidgetInspector_GButton_3_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_WidgetInspector_C:Construct() end

---@param RootWidget UWidget
function WBP_WidgetInspector_C:Generate(RootWidget) end

---@return UWidget
function WBP_WidgetInspector_C:Get_B_CollapseAll_ToolTipWidget() end

---@param Item UObject
---@param Children TArray<UObject> @[out, modified in place]
function WBP_WidgetInspector_C:OnBP_OnGetItemChildren(Item, Children) end

function WBP_WidgetInspector_C:Regenerate() end

