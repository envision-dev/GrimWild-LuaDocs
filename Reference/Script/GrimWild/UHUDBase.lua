---@meta
---Base class for creating UI windows.
---Subclassed for the Gameplay and MainMenu maps.
---@class UHUDBase : UGUserWidget
---@field public SystemMessages USystemMessageList @BindWidget
---@field public RootPanel UCanvasPanel @BindWidget Main canvas. Cannot be hidden
---@field public SwitchablePanel UCanvasPanel @BindWidget Canvas for widgets that can be hidden
---@field protected DevConsoleClass TSoftClassPtr<UDevConsole>
---@field protected DevConsoleWidget UDevConsole
---@field protected LogWindowClass TSoftClassPtr<ULogWindow>
---@field protected LogWindowWidget ULogWindow
---@field protected TextTooltipClass TSoftClassPtr<UTextTooltip>
---@field protected TextTooltipWidget UTextTooltip
---@field protected ConfirmationWindowClass TSoftClassPtr<UConfirmationWindow>
---@field protected OptionsWindowClass TSoftClassPtr<UOptionsWindow>
---@field protected OptionsWindowWidget UOptionsWindow
---@field protected ColorPickerWidget UColorPicker
UHUDBase = {}

---Shows Dialog fullscreen directly above the window Owner belongs to, in that window's own layer: the viewport,
---or one of this HUD's canvases. A dialog never needs a z-order of its own, so every window, a mod's included,
---gets its dialogs on top without reserving numbers. Returns false when Owner is shown in neither.
---@param Dialog UUserWidget
---@param Owner UWidget
---@return boolean
function UHUDBase:AddDialogAbove(Dialog, Owner) end

---@param String string
---@param OnConfirmed fun()
---@return UConfirmationWindow
function UHUDBase:CreateConfirmationWindow(String, OnConfirmed) end

---@param Text FEText
---@param OnConfirmed fun()
---@return UConfirmationWindow
function UHUDBase:CreateConfirmationWindow_EText(Text, OnConfirmed) end

---@param bNewVisible boolean
function UHUDBase:ForceSetVisibility(bNewVisible) end

---@return UColorPicker
function UHUDBase:GetColorPicker() end

---@return ULogWindow
function UHUDBase:GetLogWindow() end

---@return UOptionsWindow
function UHUDBase:GetOptionsWindow() end

---@generic T : UUserWidget
---@param InClass T
---@param InPosition FVector2D
---@param InZOrder integer
---@param Params? FUserWidgetCreationParams @[default: FUserWidgetCreationParams()] Its individual scripts and its name.
---@return T
function UHUDBase:K2_CreateDraggableWindow(InClass, InPosition, InZOrder, Params) end

---@generic T : UUserWidget
---@param InClass T
---@param InZOrder integer
---@param Params? FUserWidgetCreationParams @[default: FUserWidgetCreationParams()] Its individual scripts and its name.
---@return T
function UHUDBase:K2_CreateFullScreenWindow(InClass, InZOrder, Params) end

---Does everything necessary to return a valid text tooltip widget with the given text
---@param String string
---@return UTextTooltip
function UHUDBase.SetupTooltip(String) end

---@param Text? FEText @[default: FEText()]
---@return UTextTooltip
function UHUDBase.SetupTooltip_EText(Text) end

function UHUDBase:SwitchDevConsole() end

function UHUDBase:SwitchLogWindow() end

function UHUDBase:SwitchPhotoModeWindow() end

function UHUDBase:SwitchVisibility() end

---Should be called from Options after the Dev Mode is turned off
function UHUDBase:TryDestroyDevConsole() end

---The functions of UHUDBase that an object script can override; its Super holds them.
---@class UHUDBase__Hooks : UGUserWidget__Hooks
local UHUDBase__Hooks = {}

