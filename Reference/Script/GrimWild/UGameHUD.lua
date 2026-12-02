---@meta
---HUD used in the Gameplay map
---@class UGameHUD : UHUDBase
---@field protected GameMenu UGameMenu @BindWidget
---@field protected CameraStickClass TSoftClassPtr<UCameraStick>
---@field protected CameraStickWidget UCameraStick
---@field protected PhotoModeWindowClass TSoftClassPtr<UPhotoModeWindow>
---@field protected PhotoModeWindow UPhotoModeWindow
UGameHUD = {}

---@return boolean
function UGameHUD:IsPhotoModeActive() end

function UGameHUD:SwitchGameMenu() end

---The functions of UGameHUD that an object script can override; its Super holds them.
---@class UGameHUD__Hooks : UHUDBase__Hooks
local UGameHUD__Hooks = {}

