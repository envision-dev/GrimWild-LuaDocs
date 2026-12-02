---@meta
---One localized description row of UModEditor_BasicInfo. Never validates or saves anything itself, so the
---owner can judge every row against the others.
---@class UModEditor_BasicInfo_DescSlot : UGUserWidget
---@field protected ETB_LanguageKey UGEditableTextBox @BindWidget
---@field protected ETB_Text UGEditableTextBoxMultiLine @BindWidget
---@field protected B_Remove UGButton @BindWidget
---@field public OnChanged MulticastDelegate|fun(DescSlot: UModEditor_BasicInfo_DescSlot)
---@field public OnRemoveClicked MulticastDelegate|fun(DescSlot: UModEditor_BasicInfo_DescSlot)
UModEditor_BasicInfo_DescSlot = {}

---@param NewText string
function UModEditor_BasicInfo_DescSlot:OnAnyTextChanged(NewText) end

function UModEditor_BasicInfo_DescSlot:OnRemoveReleased() end

---The functions of UModEditor_BasicInfo_DescSlot that an object script can override; its Super holds them.
---@class UModEditor_BasicInfo_DescSlot__Hooks : UGUserWidget__Hooks
local UModEditor_BasicInfo_DescSlot__Hooks = {}

