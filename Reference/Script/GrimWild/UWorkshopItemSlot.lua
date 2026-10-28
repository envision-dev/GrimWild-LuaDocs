---@meta
---One Workshop search result. The owner's steam id is deliberately not shown: it is a raw number that
---means nothing to a player.
---@class UWorkshopItemSlot : UModListSlotBase, UGFilterableElement
---@field protected TB_Title UGTextBlock
---@field protected TB_SubscriberCount UGTextBlock
UWorkshopItemSlot = {}

---@return FWorkshopModCandidate
function UWorkshopItemSlot:GetCandidate() end

