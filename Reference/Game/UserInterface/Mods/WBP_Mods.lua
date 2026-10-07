---@meta
---@class WBP_Mods_C : UModsWindow
---@field public I_Error UGImage
---@field public I_Warning UGImage
WBP_Mods_C = {}

---@return UWidget
function WBP_Mods_C:Get_I_UnappliedChangesPresent_ToolTipWidget() end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function WBP_Mods_C:PreConstruct(IsDesignTime) end

