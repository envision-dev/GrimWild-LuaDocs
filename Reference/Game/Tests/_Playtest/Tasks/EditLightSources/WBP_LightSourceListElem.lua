---@meta
---@class WBP_LightSourceListElem_C : UUserWidget, UUserObjectListEntry
---@field public B_Remove UGButton
---@field public B_Select UGButton
---@field public CB_Enabled UGCheckBox
---@field public TB_Id UGTextBlock
WBP_LightSourceListElem_C = {}

function WBP_LightSourceListElem_C:BndEvt__WBP_LightSourceListElem_B_Remove_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

function WBP_LightSourceListElem_C:BndEvt__WBP_LightSourceListElem_B_Select_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

---@param bIsChecked boolean
function WBP_LightSourceListElem_C:BndEvt__WBP_LightSourceListElem_CB_Enabled_K2Node_ComponentBoundEvent_0_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

---Called when this entry is released from the owning table and no longer represents any list item
function WBP_LightSourceListElem_C:BP_OnEntryReleased() end

---Called when the expansion state of the item represented by this entry changes. Tree view entries only.
---@param bIsExpanded boolean
function WBP_LightSourceListElem_C:BP_OnItemExpansionChanged(bIsExpanded) end

---Called when the selection state of the item represented by this entry changes.
---@param bIsSelected boolean
function WBP_LightSourceListElem_C:BP_OnItemSelectionChanged(bIsSelected) end

---@return ULightManager
function WBP_LightSourceListElem_C:GetLightManager() end

---@return integer MyId
function WBP_LightSourceListElem_C:GetMyId() end

---@param OutLightSource FLightSource @[out, modified in place]
---@return boolean
function WBP_LightSourceListElem_C:GetMyLightSource(OutLightSource) end

---@param List WBP_LightSourceList_C @[out, modified in place]
function WBP_LightSourceListElem_C:GetParentList(List) end

---@param TaskWidget WBP_EditLightSources_C @[out, modified in place]
function WBP_LightSourceListElem_C:GetParentTaskWidget(TaskWidget) end

---Called when this entry is assigned a new item object to represent by the owning list view
---@param ListItemObject UObject
function WBP_LightSourceListElem_C:OnListItemObjectSet(ListItemObject) end

---@param bSelected boolean
function WBP_LightSourceListElem_C:UpdateSelection(bSelected) end

