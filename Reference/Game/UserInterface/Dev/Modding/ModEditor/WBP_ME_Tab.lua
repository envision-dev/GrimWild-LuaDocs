---@meta
---@class WBP_ME_Tab_C : UModEditorTab
---@field public B_Close UButton
---@field public BG UButton
---@field public I_Icon UGImage
---@field public SizeBox USizeBox
---@field public ReferencedWindow UModEditorWindowBase
WBP_ME_Tab_C = {}

function WBP_ME_Tab_C:BndEvt__WBP_ME_Tab_BG_K2Node_ComponentBoundEvent_0_OnButtonHoverEvent__DelegateSignature() end

function WBP_ME_Tab_C:BndEvt__WBP_ME_Tab_BG_K2Node_ComponentBoundEvent_1_OnButtonHoverEvent__DelegateSignature() end

function WBP_ME_Tab_C:BndEvt__WBP_ME_Tab_BG_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

---@param Loaded TSubclassOf<UObject>
function WBP_ME_Tab_C:OnLoaded_E19F23E548688C68334B6C9FD34404C8(Loaded) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function WBP_ME_Tab_C:PreConstruct(IsDesignTime) end

---@param InVisibility ESlateVisibility
function WBP_ME_Tab_C:SwitchCloseButton(InVisibility) end

