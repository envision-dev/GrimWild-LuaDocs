---@meta
---@class WBP_AssetViewer_C : UAssetViewWindow
---@field public B_Close UGButton
---@field public Background UGBorder
---@field public CB_Loaded UGCheckBox
---@field public CB_UAssets UGCheckBox
---@field public CB_Unloaded UGCheckBox
---@field public CB_VAssets UGCheckBox
---@field public Path UGTextBlock
---@field public SearchBox USearchBox
WBP_AssetViewer_C = {}

function WBP_AssetViewer_C:BndEvt__WBP_AssetViewer_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param bIsChecked boolean
function WBP_AssetViewer_C:BndEvt__WBP_AssetViewer_CB_Loaded_K2Node_ComponentBoundEvent_5_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

---@param bIsChecked boolean
function WBP_AssetViewer_C:BndEvt__WBP_AssetViewer_CB_UAssets_K2Node_ComponentBoundEvent_3_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

---@param bIsChecked boolean
function WBP_AssetViewer_C:BndEvt__WBP_AssetViewer_CB_Unloaded_K2Node_ComponentBoundEvent_6_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

---@param bIsChecked boolean
function WBP_AssetViewer_C:BndEvt__WBP_AssetViewer_CB_VAssets_K2Node_ComponentBoundEvent_4_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end

---@param SearchText string
function WBP_AssetViewer_C:BndEvt__WBP_AssetViewer_SearchBox_155_K2Node_ComponentBoundEvent_1_OnSearchTextChanged__DelegateSignature(SearchText) end

function WBP_AssetViewer_C:FilterSlots() end

