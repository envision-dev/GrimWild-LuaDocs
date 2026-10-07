---@meta
---@class Boosty_Decal_C : UUserWidget
---@field public B_Close UGButton
---@field public GSlider_79 UGSlider
---@field public Image_46 UImage
---@field public Image_91 UImage
---@field public MID UMaterialInstanceDynamic
Boosty_Decal_C = {}

function Boosty_Decal_C:BndEvt__Boosty_Decal_B_Close_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

---@param Value number
function Boosty_Decal_C:BndEvt__NewWidgetBlueprint_GSlider_79_K2Node_ComponentBoundEvent_0_OnFloatValueChangedEvent__DelegateSignature(Value) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function Boosty_Decal_C:PreConstruct(IsDesignTime) end

