---@meta
---@class UGTextEditorWindow : UUserWidget
---@field protected ETB_Single UGEditableTextBox @BindWidget
---@field protected ETB_Multi UGEditableTextBoxMultiLine @BindWidget
---@field protected B_Confirm UButton @BindWidget
---@field protected B_Cancel UButton @BindWidget
UGTextEditorWindow = {}

function UGTextEditorWindow:OnCancelClicked() end

function UGTextEditorWindow:OnConfirmClicked() end

