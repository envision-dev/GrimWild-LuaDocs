---@meta
---A scrollable list of mod or mod pack slot widgets. Owns no mutation logic: SetMods/SetModPacks do a
---full rebuild every call (no diffing, no slot reuse), and the OnSlotCreated delegates are the only way
---owners learn about the slots it makes, so they can bind directly to each slot's own delegates.
---@class UModList : UGUserWidget, UGFilterableElement
---@field protected SB_Mods UScrollBox @BindWidget
---@field public OnSlotCreated MulticastDelegate|fun(Slot: UModSlot)
---@field public OnPackSlotCreated MulticastDelegate|fun(PackSlot: UModPackSlot)
UModList = {}

---@return integer
function UModList:GetModCount() end

---Overridable from Object Scripts: function This.OnRefreshed() end
function UModList:OnRefreshed() end

---Clears SB_Mods and creates one UModPackSlot per pack file, in order.
---@param InPackFiles TArray<FModPackFile>
function UModList:SetModPacks(InPackFiles) end

---Clears SB_Mods and creates one UModSlot per reference, in order.
---@param InReferences TArray<FModReference>
function UModList:SetMods(InReferences) end

---The functions of UModList that an object script can override; its Super holds them.
---@class UModList__Hooks : UGUserWidget__Hooks
local UModList__Hooks = {}

---Overridable from Object Scripts: function This.OnRefreshed() end
function UModList__Hooks.OnRefreshed() end

