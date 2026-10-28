---@meta
---One localized description row of UModEditor_BasicInfo. Never validates or saves anything itself, so the
---owner can judge every row against the others.
---@class UModEditor_BasicInfo_DescSlot : UUserWidget
---@field protected ETB_LanguageKey UGEditableTextBox
---@field protected ETB_Text UGEditableTextBoxMultiLine
---@field protected B_Remove UGButton
---@field public OnChanged MulticastDelegate|fun(DescSlot: UModEditor_BasicInfo_DescSlot)
---@field public OnRemoveClicked MulticastDelegate|fun(DescSlot: UModEditor_BasicInfo_DescSlot)
UModEditor_BasicInfo_DescSlot = {}

---@param NewText string
function UModEditor_BasicInfo_DescSlot:OnAnyTextChanged(NewText) end

function UModEditor_BasicInfo_DescSlot:OnRemoveReleased() end

