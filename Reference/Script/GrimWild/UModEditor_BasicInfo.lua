---@meta
---Editor for a project's name, description and localized descriptions. Edits stay in the widgets until
---Save, so Reset and closing the editor can discard them without touching the disk.
---@class UModEditor_BasicInfo : UGUserWidget
---@field protected ETB_Name UGEditableTextBox @BindWidget
---@field protected ETB_Description UGEditableTextBoxMultiLine @BindWidget
---@field protected SB_LocalizedDescriptions UScrollBox @BindWidget
---@field protected B_AddLocalizedDesc UGButton @BindWidget
---@field protected B_Save UGButton @BindWidget
---@field protected I_SaveBlocker UGImage @BindWidget
---@field protected B_Reset UGButton @BindWidget
---@field public OnStateChanged MulticastDelegate|fun()
UModEditor_BasicInfo = {}

---@return UWidget
function UModEditor_BasicInfo:GetSaveBlockerTooltip() end

function UModEditor_BasicInfo:OnAddLocalizedDescPressed() end

---@param DescSlot UModEditor_BasicInfo_DescSlot
function UModEditor_BasicInfo:OnDescSlotChanged(DescSlot) end

---@param DescSlot UModEditor_BasicInfo_DescSlot
function UModEditor_BasicInfo:OnDescSlotRemoveClicked(DescSlot) end

---@param NewText string
function UModEditor_BasicInfo:OnFieldTextChanged(NewText) end

function UModEditor_BasicInfo:OnRemoveConfirmed() end

function UModEditor_BasicInfo:OnResetConfirmed() end

function UModEditor_BasicInfo:OnResetPressed() end

function UModEditor_BasicInfo:OnSavePressed() end

---The functions of UModEditor_BasicInfo that an object script can override; its Super holds them.
---@class UModEditor_BasicInfo__Hooks : UGUserWidget__Hooks
local UModEditor_BasicInfo__Hooks = {}

