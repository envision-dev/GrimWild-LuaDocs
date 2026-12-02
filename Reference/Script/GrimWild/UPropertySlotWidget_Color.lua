---@meta
---Color value of a property slot: a swatch that copies the value when clicked, and a button that opens a color picker.
---A read-only slot still opens the picker, so the color can be inspected, but nothing it confirms is committed.
---@class UPropertySlotWidget_Color : UGUserWidget
---@field protected B_Color UButton @BindWidget
---@field protected B_ColorPicker UGButton @BindWidget
---@field protected TB_HoverHint UGTextBlock @BindWidget Shown over the swatch while it is hovered.
---@field public OnColorCommitted MulticastDelegate|fun(Color: FLinearColor)
---@field public OnCopyRequested MulticastDelegate|fun() @The owning slot copies its own value, so a click on the swatch behaves exactly like the copy shortcut.
UPropertySlotWidget_Color = {}

function UPropertySlotWidget_Color:OnColorButtonHovered() end

function UPropertySlotWidget_Color:OnColorButtonReleased() end

function UPropertySlotWidget_Color:OnColorButtonUnhovered() end

function UPropertySlotWidget_Color:OnColorPickerButtonReleased() end

---@param Color FLinearColor
function UPropertySlotWidget_Color:OnPickerColorCommitted(Color) end

---The functions of UPropertySlotWidget_Color that an object script can override; its Super holds them.
---@class UPropertySlotWidget_Color__Hooks : UGUserWidget__Hooks
local UPropertySlotWidget_Color__Hooks = {}

