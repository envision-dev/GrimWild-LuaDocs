---@meta
---@class UColorPicker : UDraggableWindow
---@field public bDestroyInsteadOfHiding boolean
---@field public OnColorCommitted MulticastDelegate|fun(Color: FLinearColor)
---@field public OnColorChangedByInput MulticastDelegate|fun(Color: FLinearColor)
---@field protected InitialColor FLinearColor
---@field protected bReadOnly boolean
---@field protected CanvasSizeBox USizeBox @BindWidget ---- Canvas ----
---@field protected ColorCanvas UCanvasPanel @BindWidget
---@field protected RetainerBox_198 URetainerBox @BindWidget
---@field protected SVCrosshair UImage @BindWidget
---@field protected SVCanvasButton UButton @BindWidget
---@field protected FinalColor UImage @BindWidget ---- Swatches ----
---@field protected InitialColorSwatch UImage @BindWidget
---@field protected I_Hue_1 UImage @BindWidget ---- Gradient images ----
---@field protected I_Lightness UImage @BindWidget
---@field protected S_Hue USlider @BindWidget ---- Hue ----
---@field protected SB_Hue UGSpinBox @BindWidget
---@field protected S_Saturation USlider @BindWidget ---- Saturation ----
---@field protected SB_Saturation UGSpinBox @BindWidget
---@field protected S_Lightness USlider @BindWidget ---- Value ----
---@field protected SB_Lightness UGSpinBox @BindWidget
---@field protected Hex UGEditableTextBox @BindWidget ---- Hex / RGB ----
---@field protected R UGSpinBox @BindWidget
---@field protected G UGSpinBox @BindWidget
---@field protected B UGSpinBox @BindWidget
---@field protected Confirm UGButton @BindWidget ---- Buttons ----
---@field protected Cancel UGButton @BindWidget
---@field protected SaturationGradientMaterial UMaterialInterface @---- Material parents (assign in details panel) ----
---@field protected LightnessGradientMaterial UMaterialInterface
---@field protected SaturationGradientMID UMaterialInstanceDynamic @---- Runtime MIDs ----
---@field protected LightnessGradientMID UMaterialInstanceDynamic
---@field protected CurrentHue number @---- HSV state ----
---@field protected CurrentSaturation number
---@field protected CurrentValue number
UColorPicker = {}

---@return FLinearColor
function UColorPicker:GetSelectedColor() end

---@param InInitialColor FLinearColor
---@param bInReadOnly boolean
function UColorPicker:Init(InInitialColor, bInReadOnly) end

---@param InValue number
function UColorPicker:OnBlueSpinBoxChanged(InValue) end

function UColorPicker:OnCancelPressed() end

function UColorPicker:OnCanvasButtonPressed() end

function UColorPicker:OnCanvasButtonReleased() end

function UColorPicker:OnConfirmPressed() end

---@param InValue number
function UColorPicker:OnGreenSpinBoxChanged(InValue) end

---@param Text string
---@param CommitMethod ETextCommit
function UColorPicker:OnHexTextCommitted(Text, CommitMethod) end

------- Delegate handlers ----
---@param Value number
function UColorPicker:OnHueSliderChanged(Value) end

---@param InValue number
function UColorPicker:OnHueSpinBoxChanged(InValue) end

---@param InValue number
function UColorPicker:OnRedSpinBoxChanged(InValue) end

---@param Value number
function UColorPicker:OnSaturationSliderChanged(Value) end

---@param InValue number
function UColorPicker:OnSaturationSpinBoxChanged(InValue) end

---@param Value number
function UColorPicker:OnValueSliderChanged(Value) end

---@param InValue number
function UColorPicker:OnValueSpinBoxChanged(InValue) end

---Overridable from Object Scripts: function This.PostInit() end
function UColorPicker:PostInit() end

---The functions of UColorPicker that an object script can override; its Super holds them.
---@class UColorPicker__Hooks : UDraggableWindow__Hooks
local UColorPicker__Hooks = {}

---Overridable from Object Scripts: function This.PostInit() end
function UColorPicker__Hooks.PostInit() end

