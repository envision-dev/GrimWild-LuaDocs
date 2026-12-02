---@meta
---@class ULoadingScreen : UGUserWidget
---@field protected StatusText UTextBlock @BindWidget
---@field protected OverlayRenderTarget UTextureRenderTarget2D @Valid only with Overlay type. Destroyed after the loading screen is done
---@field protected Type ELoadingScreenType
ULoadingScreen = {}

---Overridable from Object Scripts: function This.K2_Init() end
function ULoadingScreen:K2_Init() end

---@param NewStatus string
function ULoadingScreen:SetStatusText(NewStatus) end

---The functions of ULoadingScreen that an object script can override; its Super holds them.
---@class ULoadingScreen__Hooks : UGUserWidget__Hooks
local ULoadingScreen__Hooks = {}

---Overridable from Object Scripts: function This.K2_Init() end
function ULoadingScreen__Hooks.K2_Init() end

