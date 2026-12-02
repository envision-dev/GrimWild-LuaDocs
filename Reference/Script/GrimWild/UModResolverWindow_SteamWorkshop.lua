---@meta
---Resolves one mod reference against the Steam Workshop: lists every Workshop item tagged with the reference's
---mod id and lets the player subscribe to one of them. Created on demand by its owner and destroyed on close.
---@class UModResolverWindow_SteamWorkshop : UGUserWidget
---@field protected B_Close UGButton @BindWidget
---@field protected WS_Content UWidgetSwitcher @BindWidget Child 0 is the results list, child 1 the in-progress page, child 2 the nothing-found page.
---@field protected SB_Results UScrollBox @BindWidget
---@field protected SearchBox USearchBox @BindWidget
---@field protected B_Subscribe UGButton @BindWidget
---@field protected I_SubscribeBlocker UGImage @BindWidget
---@field public OnCloseRequested MulticastDelegate|fun()
UModResolverWindow_SteamWorkshop = {}

---@return FModReference
function UModResolverWindow_SteamWorkshop:GetReference() end

function UModResolverWindow_SteamWorkshop:OnClosePressed() end

---@param bSuccess boolean
---@param Candidates TArray<FWorkshopModCandidate>
function UModResolverWindow_SteamWorkshop:OnSearchComplete(bSuccess, Candidates) end

---@param SearchText string
function UModResolverWindow_SteamWorkshop:OnSearchTextChanged(SearchText) end

---@param InSlot UModListSlotBase
function UModResolverWindow_SteamWorkshop:OnSlotSelected(InSlot) end

---@param bSuccess boolean
---@param FileId string
function UModResolverWindow_SteamWorkshop:OnSubscribeComplete(bSuccess, FileId) end

function UModResolverWindow_SteamWorkshop:OnSubscribePressed() end

---The functions of UModResolverWindow_SteamWorkshop that an object script can override; its Super holds them.
---@class UModResolverWindow_SteamWorkshop__Hooks : UGUserWidget__Hooks
local UModResolverWindow_SteamWorkshop__Hooks = {}

