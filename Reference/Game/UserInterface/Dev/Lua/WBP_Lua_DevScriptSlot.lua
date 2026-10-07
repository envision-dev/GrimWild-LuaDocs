---@meta
---@class WBP_Lua_DevScriptSlot_C : UUserWidget
---@field public B_CopyName UGButton
---@field public B_Run UGButton
---@field public I_Run UImage
---@field public I_Run_1 UImage
---@field public TB_Name UGTextBlock
---@field public MyInfo FLuaScriptFileInfo
WBP_Lua_DevScriptSlot_C = {}

function WBP_Lua_DevScriptSlot_C:BndEvt__WBP_Lua_DevScriptSlot_B_CopyName_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_Lua_DevScriptSlot_C:BndEvt__WBP_Lua_DevScriptSlot_B_Run_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@return UWidget
function WBP_Lua_DevScriptSlot_C:Get_B_CopyName_ToolTipWidget() end

---@param Info FLuaScriptFileInfo
function WBP_Lua_DevScriptSlot_C:Init(Info) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_Lua_DevScriptSlot_C:Tick(MyGeometry, InDeltaTime) end

