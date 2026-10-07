---@meta
---@class WBP_TestItemSlot_C : UUserWidget
---@field public GTextBlock_43 UGTextBlock
---@field public Image_182 UImage
---@field public Icon UTexture2D
---@field public Number string
WBP_TestItemSlot_C = {}

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function WBP_TestItemSlot_C:PreConstruct(IsDesignTime) end

