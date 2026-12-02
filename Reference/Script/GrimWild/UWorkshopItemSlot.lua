---@meta
---One Workshop search result. The owner's steam id is deliberately not shown: it is a raw number that
---means nothing to a player.
---@class UWorkshopItemSlot : UModListSlotBase, UGFilterableElement
---@field protected TB_Title UGTextBlock @BindWidget
---@field protected TB_SubscriberCount UGTextBlock @BindWidget
UWorkshopItemSlot = {}

---@return FWorkshopModCandidate
function UWorkshopItemSlot:GetCandidate() end

---The functions of UWorkshopItemSlot that an object script can override; its Super holds them.
---@class UWorkshopItemSlot__Hooks : UModListSlotBase__Hooks
local UWorkshopItemSlot__Hooks = {}

