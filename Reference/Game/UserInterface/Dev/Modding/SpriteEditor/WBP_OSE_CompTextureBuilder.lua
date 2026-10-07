---@meta
---@class WBP_OSE_CompTextureBuilder_C : UUserWidget
---@field public B_Build UGButton
---@field public B_Close UGButton
---@field public ETB_Aldebo UGEditableTextBox
---@field public ETB_Metallic UGEditableTextBox
---@field public ETB_OutputName UGEditableTextBox
---@field public ETB_OutputPath UGEditableTextBox
---@field public ETB_Tint UGEditableTextBox
---@field public Image UImage
---@field public Image_0 UImage
---@field public Image_2 UImage
---@field public TB_Status UGTextBlock
WBP_OSE_CompTextureBuilder_C = {}

function WBP_OSE_CompTextureBuilder_C:BndEvt__WBP_OSE_CompTextureBuilder_B_Build_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_OSE_CompTextureBuilder_C:BndEvt__WBP_OSE_ImportedTexture_B_Close_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

function WBP_OSE_CompTextureBuilder_C:ForceBuild() end

---@param Map TMap<ECompositeTextureChannel, FCompositeTextureRawChannel>
function WBP_OSE_CompTextureBuilder_C:GetChannels(Map) end

---@param bIncludeExtension boolean
---@return string
function WBP_OSE_CompTextureBuilder_C:GetFilenameToSave(bIncludeExtension) end

---@return UWidget
function WBP_OSE_CompTextureBuilder_C:GetToolTipWidget() end

---@return UWidget
function WBP_OSE_CompTextureBuilder_C:GetToolTipWidget_0() end

---@return UWidget
function WBP_OSE_CompTextureBuilder_C:GetToolTipWidget_1() end

---@return string
function WBP_OSE_CompTextureBuilder_C:OutputFormatToString() end

---@param bS boolean
function WBP_OSE_CompTextureBuilder_C:SetStatus(bS) end

