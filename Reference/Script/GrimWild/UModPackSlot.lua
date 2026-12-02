---@meta
---One entry in a UModList: a single mod pack file. Never touches the file itself; owners decide what a
---click means and perform the actual read, write or delete themselves.
---@class UModPackSlot : UModListSlotBase, UGFilterableElement
---@field protected TB_Name UGTextBlock @BindWidget
UModPackSlot = {}

---@return FModPackFile
function UModPackSlot:GetPackFile() end

---UMG hook fired at the end of Init.
---Overridable from Object Scripts: function This.OnSlotInitialized() end
function UModPackSlot:OnSlotInitialized() end

---The functions of UModPackSlot that an object script can override; its Super holds them.
---@class UModPackSlot__Hooks : UModListSlotBase__Hooks
local UModPackSlot__Hooks = {}

---UMG hook fired at the end of Init.
---Overridable from Object Scripts: function This.OnSlotInitialized() end
function UModPackSlot__Hooks.OnSlotInitialized() end

