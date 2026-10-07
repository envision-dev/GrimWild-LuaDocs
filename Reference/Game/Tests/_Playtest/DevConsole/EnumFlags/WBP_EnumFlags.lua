---@meta
---@class WBP_EnumFlags_C : UUserWidget
---@field public VB_Content UVerticalBox
---@field public Value integer
WBP_EnumFlags_C = {}

---@param Value integer
WBP_EnumFlags_C["Init Cell Effects"] = function(self, Value) end

---@param Value integer
function WBP_EnumFlags_C:Init_CellRestrictions(Value) end

---@param BitIndex integer
---@param BitState boolean
function WBP_EnumFlags_C:OnBitChanged(BitIndex, BitState) end

---@param Value integer
WBP_EnumFlags_C["Set Value"] = function(self, Value) end

