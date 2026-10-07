---@meta
---@class WBP_ColorPicker_Fullscreen_C : UUserWidget
---@field public WBP_ColorPicker WBP_ColorPicker_C
---@field public bDestroyed boolean
WBP_ColorPicker_Fullscreen_C = {}

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function WBP_ColorPicker_Fullscreen_C:Construct() end

---@param Color FLinearColor
function WBP_ColorPicker_Fullscreen_C:OnColorCommitted_Event(Color) end

