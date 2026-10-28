---@meta
---One entry in a UModList: a single mod pack file. Never touches the file itself; owners decide what a
---click means and perform the actual read, write or delete themselves.
---@class UModPackSlot : UModListSlotBase, UGFilterableElement
---@field protected TB_Name UGTextBlock
UModPackSlot = {}

---@return FModPackFile
function UModPackSlot:GetPackFile() end

---UMG hook fired at the end of Init.
function UModPackSlot:OnSlotInitialized() end

