---@meta
---@class WBP_OSE_ImportData_C : UUserWidget
---@field public B_Build UGButton
---@field public B_Close UGButton
---@field public ETB_Aldebo UGEditableTextBox
---@field public OSE USpriteEditorWindow
WBP_OSE_ImportData_C = {}

function WBP_OSE_ImportData_C:BndEvt__WBP_OSE_ImportData_B_Build_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_OSE_ImportData_C:BndEvt__WBP_OSE_ImportedTexture_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param SpriteEditor USpriteEditorWindow
function WBP_OSE_ImportData_C:Init(SpriteEditor) end

