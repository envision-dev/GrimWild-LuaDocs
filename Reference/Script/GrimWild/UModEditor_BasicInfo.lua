---@meta
---Editor for a project's name, description and localized descriptions. Edits stay in the widgets until
---Save, so Reset and closing the editor can discard them without touching the disk.
---@class UModEditor_BasicInfo : UUserWidget
---@field protected ETB_Name UGEditableTextBox
---@field protected ETB_Description UGEditableTextBoxMultiLine
---@field protected SB_LocalizedDescriptions UScrollBox
---@field protected B_AddLocalizedDesc UGButton
---@field protected B_Save UGButton
---@field protected I_SaveBlocker UGImage
---@field protected B_Reset UGButton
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

