---@meta
---@class WBP_Lua_DevScripts_C : UDraggableWindow
---@field public B_Close UGButton
---@field public B_OpenLocation UGButton
---@field public B_Refresh UGButton
---@field public SB_Content UGScrollBox
WBP_Lua_DevScripts_C = {}

function WBP_Lua_DevScripts_C:BndEvt__WBP_GameHUD_B_OpenLocation_K2Node_ComponentBoundEvent_9_OnButtonReleasedEvent__DelegateSignature() end

function WBP_Lua_DevScripts_C:BndEvt__WBP_Lua_DevScripts_B_Refresh_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_Lua_DevScripts_C:BndEvt__WBP_LuaTestWindow_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_Lua_DevScripts_C:Construct() end

function WBP_Lua_DevScripts_C:Refresh() end

