---@meta
---@class WBP_LightSourceList_C : UUserWidget
---@field public B_RemoveAll UGButton
---@field public GButton_3 UGButton
---@field public GListView_23 UGListView
---@field public RemoveAllTooltip FEText
---@field public Objects TMap<integer, LightSourceObj_C>
---@field public LastKnownLSMapNum integer
---@field public LastKnownNextHandle integer
---@field public LastKnownMapLength_Static integer
---@field public LastKnownMapLength_Dynamic integer
WBP_LightSourceList_C = {}

function WBP_LightSourceList_C:BndEvt__WBP_EditLightSources_B_RemoveAll_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

function WBP_LightSourceList_C:BndEvt__WBP_LightSourceList_GButton_3_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_LightSourceList_C:Construct() end

function WBP_LightSourceList_C:CustomEvent() end

---@return UWidget
function WBP_LightSourceList_C:Get_B_Close_ToolTipWidget() end

function WBP_LightSourceList_C:Refresh() end

WBP_LightSourceList_C["Refresh Impl"] = function(self) end

---@param TargetMap TMap<integer, FLightSource>
---@param Dynamic boolean
function WBP_LightSourceList_C:RefreshImpl_Impl(TargetMap, Dynamic) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_LightSourceList_C:Tick(MyGeometry, InDeltaTime) end

