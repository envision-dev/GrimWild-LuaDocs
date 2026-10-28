---@meta
---One dependency row of UModInfo. Reports a click with the dependency id only; what a click means is the
---owner's decision.
---@class UModDependencyEntry : UUserWidget
---@field protected B_Link UGButton
---@field protected TB_Name UGTextBlock
---@field protected TB_VersionRange UGTextBlock
---@field protected TB_OptionalMark UGTextBlock
---@field public OnClicked MulticastDelegate|fun(DependencyId: string)
UModDependencyEntry = {}

function UModDependencyEntry:OnLinkReleased() end

