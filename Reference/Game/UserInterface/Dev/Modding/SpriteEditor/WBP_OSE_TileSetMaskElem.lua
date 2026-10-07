---@meta
---@class WBP_OSE_TileSetMaskElem_C : UUserWidget
---@field public Free UGButton
---@field public GImage_1 UGImage
---@field public GImage_57 UGImage
---@field public Name UGTextBlock
---@field public Occupied UGButton
---@field public Unspecified UGButton
---@field public MyIndex integer
---@field public CurrentValue integer
WBP_OSE_TileSetMaskElem_C = {}

function WBP_OSE_TileSetMaskElem_C:BndEvt__WBP_OSE_TileSetMaskElem_Free_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

function WBP_OSE_TileSetMaskElem_C:BndEvt__WBP_OSE_TileSetMaskElem_Occupied_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_OSE_TileSetMaskElem_C:BndEvt__WBP_OSE_TileSetMaskElem_Unspecified_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param Value (0/1/2) integer
function WBP_OSE_TileSetMaskElem_C:InitVisual(Value (0/1/2)) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function WBP_OSE_TileSetMaskElem_C:PreConstruct(IsDesignTime) end

---@param Value integer
function WBP_OSE_TileSetMaskElem_C:SetValue(Value) end

