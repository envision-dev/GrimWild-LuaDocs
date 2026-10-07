---@meta
---@class WBP_AssetViewSlot_C : UAssetViewSlot, UUserObjectListEntry
---@field public B_Background UGBorder
---@field public B_CopyName UGButton
---@field public TB_Format UGTextBlock
---@field public TB_LoadedStatus UGTextBlock
---@field public TB_Name UGTextBlock
---@field public TB_Path UGTextBlock
---@field public TB_Type UGTextBlock
WBP_AssetViewSlot_C = {}

function WBP_AssetViewSlot_C:BndEvt__WBP_AssetViewSlot_B_CopyName_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called when this entry is released from the owning table and no longer represents any list item
function WBP_AssetViewSlot_C:BP_OnEntryReleased() end

---Called when the expansion state of the item represented by this entry changes. Tree view entries only.
---@param bIsExpanded boolean
function WBP_AssetViewSlot_C:BP_OnItemExpansionChanged(bIsExpanded) end

---Called when the selection state of the item represented by this entry changes.
---@param bIsSelected boolean
function WBP_AssetViewSlot_C:BP_OnItemSelectionChanged(bIsSelected) end

---@return UWidget
function WBP_AssetViewSlot_C:Get_B_Close_ToolTipWidget() end

---Called when this entry is assigned a new item object to represent by the owning list view
---@param ListItemObject UObject
function WBP_AssetViewSlot_C:OnListItemObjectSet(ListItemObject) end

---The system will use this event to notify a widget that the cursor has entered it. This event is NOT bubbled.
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
function WBP_AssetViewSlot_C:OnMouseEnter(MyGeometry, MouseEvent) end

---The system will use this event to notify a widget that the cursor has left it. This event is NOT bubbled.
---@param MouseEvent FPointerEvent @Information about the input event
function WBP_AssetViewSlot_C:OnMouseLeave(MouseEvent) end

function WBP_AssetViewSlot_C:PostInit() end

---@param Pressed boolean
function WBP_AssetViewSlot_C:SetBackground(Pressed) end

