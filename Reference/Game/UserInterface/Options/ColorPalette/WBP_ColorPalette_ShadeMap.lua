---@meta
---@class WBP_ColorPalette_ShadeMap_C : UUserWidget
---@field public 0 WBP_ColorPalette_ColorSlot_C
---@field public 1 WBP_ColorPalette_ColorSlot_C
---@field public 2 WBP_ColorPalette_ColorSlot_C
---@field public 3 WBP_ColorPalette_ColorSlot_C
---@field public 4 WBP_ColorPalette_ColorSlot_C
---@field public 5 WBP_ColorPalette_ColorSlot_C
---@field public 6 WBP_ColorPalette_ColorSlot_C
---@field public 7 WBP_ColorPalette_ColorSlot_C
---@field public 8 WBP_ColorPalette_ColorSlot_C
---@field public B_Color0_CP UGButton
---@field public B_Color1_CP UGButton
---@field public ETB_Color0 UGEditableTextBox
---@field public ETB_Color1 UGEditableTextBox
---@field public GButton_79 UGButton
---@field public Image UImage
---@field public Image_22 UImage
---@field public TB_EmphasisName UGTextBlock
---@field public TB_EmphasisName_1 UGTextBlock
---@field public TB_EmphasisName_2 UGTextBlock
---@field public Emphasis EWidgetEmphasis
---@field public InterpolationType string
WBP_ColorPalette_ShadeMap_C = {}

function WBP_ColorPalette_ShadeMap_C:BndEvt__WBP_ColorPalette_ShadeMap_B_Color0_CP_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

function WBP_ColorPalette_ShadeMap_C:BndEvt__WBP_ColorPalette_ShadeMap_B_Color1_CP_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

function WBP_ColorPalette_ShadeMap_C:BndEvt__WBP_ColorPalette_ShadeMap_GButton_79_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

---@param Color FLinearColor
function WBP_ColorPalette_ShadeMap_C:C0_OnColorCommitted_Event(Color) end

---@param Color FLinearColor
function WBP_ColorPalette_ShadeMap_C:C1_OnColorCommitted_Event(Color) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function WBP_ColorPalette_ShadeMap_C:PreConstruct(IsDesignTime) end

function WBP_ColorPalette_ShadeMap_C:SetEmphasisName() end

