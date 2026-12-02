---@meta
---Fullscreen window hosting a color picker. Exists so C++ can reach the picker inside the window's Blueprint layout.
---Closes itself once the picker reports a color, Confirm and Cancel alike.
---@class UColorPickerFullscreenWindow : UGUserWidget
---@field public WBP_ColorPicker UColorPicker @BindWidget
UColorPickerFullscreenWindow = {}

---@param Color FLinearColor
function UColorPickerFullscreenWindow:OnPickerColorCommitted(Color) end

---The functions of UColorPickerFullscreenWindow that an object script can override; its Super holds them.
---@class UColorPickerFullscreenWindow__Hooks : UGUserWidget__Hooks
local UColorPickerFullscreenWindow__Hooks = {}

