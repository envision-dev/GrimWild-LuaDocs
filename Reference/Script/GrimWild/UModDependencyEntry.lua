---@meta
---One dependency row of UModInfo. Reports a click with the dependency id only; what a click means is the
---owner's decision.
---@class UModDependencyEntry : UGUserWidget
---@field protected B_Link UGButton @BindWidget
---@field protected TB_Name UGTextBlock @BindWidget
---@field protected TB_VersionRange UGTextBlock @BindWidget
---@field protected TB_OptionalMark UGTextBlock @BindWidget
---@field public OnClicked MulticastDelegate|fun(DependencyId: string)
UModDependencyEntry = {}

function UModDependencyEntry:OnLinkReleased() end

---The functions of UModDependencyEntry that an object script can override; its Super holds them.
---@class UModDependencyEntry__Hooks : UGUserWidget__Hooks
local UModDependencyEntry__Hooks = {}

