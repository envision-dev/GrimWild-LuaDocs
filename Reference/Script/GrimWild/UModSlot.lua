---@meta
---One entry in a UModList: a single mod reference, resolved (or not) against UModManager's discovered mods.
---Never mutates UModManager; owners decide what a click means and perform the actual mutation themselves.
---@class UModSlot : UModListSlotBase, UGFilterableElement
---@field protected I_Preview UGImage
---@field protected TB_Name UGTextBlock
---@field protected B_Enable UGButton
---@field protected B_Disable UGButton
---@field protected B_MoveUp UGButton
---@field protected B_MoveDown UGButton
---@field protected I_HasIssues UGImage @One icon showing the worst severity, because the full list is in the tooltip and in UModInfo.
---@field protected PB_Download UGProgressBar
---@field protected TB_DownloadStatus UGTextBlock
---@field protected I_SourceType UGImage
---@field protected Issues TArray<FModOrderIssue> @Validation findings that name this mod, kept as structured data so severity and text are derived where they are needed rather than stored twice.
---@field public OnEnableClicked MulticastDelegate|fun(Slot: UModSlot)
---@field public OnDisableClicked MulticastDelegate|fun(Slot: UModSlot)
---@field public OnMoveUpClicked MulticastDelegate|fun(Slot: UModSlot)
---@field public OnMoveDownClicked MulticastDelegate|fun(Slot: UModSlot)
UModSlot = {}

---@return EModDiskState
function UModSlot:GetDiskState() end

---@return TArray<FModOrderIssue>
function UModSlot:GetIssues() end

---@return UWidget
function UModSlot:GetIssuesTooltip() end

---@return EModSlotLocation
function UModSlot:GetLocation() end

---@return FModReference
function UModSlot:GetModReference() end

---@return UMod
function UModSlot:GetResolvedMod() end

---@return boolean
function UModSlot:HasProblem() end

---@return boolean
function UModSlot:IsMissing() end

function UModSlot:OnDisableReleased() end

function UModSlot:OnEnableReleased() end

function UModSlot:OnMoveDownReleased() end

function UModSlot:OnMoveUpReleased() end

---UMG hook: restyle for problem state. State is read back via HasProblem()/GetIssues().
function UModSlot:OnProblemChanged() end

---UMG hook fired at the end of Init, e.g. to restyle for the absent state.
function UModSlot:OnSlotInitialized() end

---Fed from UModManager's download tracker by the owning window; the slot never polls Steam itself.
---@param bDownloading boolean
---@param BytesDownloaded integer
---@param BytesTotal integer
function UModSlot:SetDownloadProgress(bDownloading, BytesDownloaded, BytesTotal) end

---@param InIssues TArray<FModOrderIssue>
function UModSlot:SetIssues(InIssues) end

