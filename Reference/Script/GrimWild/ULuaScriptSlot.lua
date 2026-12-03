---@meta
---One script in ULuaScriptsWindow: its require path, its kind, and a button that runs it.
---@class ULuaScriptSlot : UGUserWidget, UGFilterableElement
---@field protected ETB_Name UEditableTextBox @BindWidget Read only, so that a part of the require path, such as the env name, can be selected and copied.
---@field protected I_Kind UImage @BindWidget
---@field protected B_Run UGButton @BindWidget
---@field protected I_Run UImage @BindWidget
---@field protected RunIcon UIcon @On the run button of a script that is not loaded.
---@field protected UnloadIcon UIcon @On the run button of a loaded Module, which the button unloads.
ULuaScriptSlot = {}

---@return FLuaScriptFileInfo
function ULuaScriptSlot:GetInfo() end

---On I_Kind only, so the tooltip does not cover the list while the cursor moves over it.
---@return UWidget
function ULuaScriptSlot:GetKindTooltip() end

---@param InInfo FLuaScriptFileInfo
function ULuaScriptSlot:Init(InInfo) end

function ULuaScriptSlot:OnRunReleased() end

---The functions of ULuaScriptSlot that an object script can override; its Super holds them.
---@class ULuaScriptSlot__Hooks : UGUserWidget__Hooks
local ULuaScriptSlot__Hooks = {}

