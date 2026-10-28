---@meta
---Read-only manifest display for a single mod reference, embedded via BindWidget in UModsWindow and
---UModProjectsWindow. WS_State child 0 is the content page, child 1 is the empty ("select a mod") page.
---@class UModInfo : UUserWidget
---@field protected WS_State UWidgetSwitcher
---@field protected TB_Name UGTextBlock
---@field protected TB_Id UGTextBlock
---@field protected TB_Version UGTextBlock
---@field protected TB_Description UGTextBlock
---@field protected TB_Authors UGTextBlock
---@field protected VB_DependenciesBox UVerticalBox
---@field protected SB_Dependencies UGScrollBox
---@field protected TB_Source UGTextBlock
---@field protected HB_Issues_Warnings UHorizontalBox
---@field protected TB_IssueNumber_Warning UGTextBlock
---@field protected I_Warning UGImage
---@field protected HB_Issues_Errors UHorizontalBox
---@field protected TB_IssueNumber_Error UGTextBlock
---@field protected I_Error UGImage
---@field protected I_Preview UGImage @TODO: route through the future project-wide transient texture registry once it exists.
---@field protected B_GetFromWorkshop UGButton
---@field protected B_OpenFolder UGButton
---@field protected B_Fork UGButton
---@field protected B_Edit UGButton
---@field protected B_GenerateCodeWorkspace UGButton
---@field protected StoredIssues TArray<FModOrderIssue>
---@field public OnGetFromWorkshopClicked MulticastDelegate|fun(Reference: FModReference)
---@field public OnDependencyClicked MulticastDelegate|fun(DependencyId: string)
---@field public OnForkClicked MulticastDelegate|fun(Reference: FModReference)
---@field public OnEditClicked MulticastDelegate|fun(Reference: FModReference)
---@field public OnGenerateCodeWorkspaceClicked MulticastDelegate|fun(Reference: FModReference)
UModInfo = {}

---@return UWidget
function UModInfo:GetErrorsTooltip() end

---@return UWidget
function UModInfo:GetWarningsTooltip() end

---@param DependencyId string
function UModInfo:OnDependencyEntryClicked(DependencyId) end

function UModInfo:OnEditReleased() end

function UModInfo:OnForkReleased() end

function UModInfo:OnGenerateCodeWorkspaceReleased() end

function UModInfo:OnGetFromWorkshopReleased() end

function UModInfo:OnOpenFolderReleased() end

---@param InIssues TArray<FModOrderIssue>
function UModInfo:SetIssues(InIssues) end

---Switches to the content page and writes every field. Resolved fills the full manifest and hides
---B_GetFromWorkshop; unresolvable shows only the id and last known source and reveals B_GetFromWorkshop.
---ShowNoMod deliberately clears nothing, so overwriting every field here is what keeps the content
---page from ever showing a previous selection's stale data.
---@param Reference FModReference
function UModInfo:ShowMod(Reference) end

function UModInfo:ShowNoMod() end

