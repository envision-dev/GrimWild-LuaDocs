---@meta
---@class WBP_OSE_ExportData_C : UUserWidget
---@field public B_Build UGButton
---@field public B_Close UGButton
---@field public ETB_FileName UGEditableTextBox
---@field public ETB_Filepath UGEditableTextBox
---@field public OSE USpriteEditorWindow
WBP_OSE_ExportData_C = {}

function WBP_OSE_ExportData_C:BndEvt__WBP_OSE_ExportData_B_Build_K2Node_ComponentBoundEvent_1_OnButtonPressedEvent__DelegateSignature() end

function WBP_OSE_ExportData_C:BndEvt__WBP_OSE_ImportedTexture_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param SpriteEditor USpriteEditorWindow
function WBP_OSE_ExportData_C:Init(SpriteEditor) end

