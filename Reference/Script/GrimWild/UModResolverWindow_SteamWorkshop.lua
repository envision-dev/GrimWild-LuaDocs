---@meta
---Resolves one mod reference against the Steam Workshop: lists every Workshop item tagged with the reference's
---mod id and lets the player subscribe to one of them. Created on demand by its owner and destroyed on close.
---@class UModResolverWindow_SteamWorkshop : UUserWidget
---@field protected B_Close UGButton
---@field protected WS_Content UWidgetSwitcher @Child 0 is the results list, child 1 the in-progress page, child 2 the nothing-found page.
---@field protected SB_Results UScrollBox
---@field protected SearchBox USearchBox
---@field protected B_Subscribe UGButton
---@field protected I_SubscribeBlocker UGImage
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

