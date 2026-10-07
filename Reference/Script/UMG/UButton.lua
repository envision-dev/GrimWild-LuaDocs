---@meta
---The button is a click-able primitive widget to enable basic interaction, you
---can place any other widget inside a button to make a more complex and
---interesting click-able element in your UI.
---Single Child
---Clickable
---@class UButton : UContentWidget
---@field public WidgetStyle FButtonStyle @The button style used at runtime
---@field public ColorAndOpacity FLinearColor @The color multiplier for the button content
---@field public BackgroundColor FLinearColor @The color multiplier for the button background
---@field public ClickMethod EButtonClickMethod @The type of mouse action required by the user to trigger the buttons 'Click'
---@field public TouchMethod EButtonTouchMethod @The type of touch action required by the user to trigger the buttons 'Click'
---@field public PressMethod EButtonPressMethod @The type of keyboard/gamepad button press action required by the user to trigger the buttons 'Click'
---@field public IsFocusable boolean @Sometimes a button should only be mouse-clickable and never keyboard focusable.
---@field public OnClicked MulticastDelegate|fun() @Called when the button is clicked
---@field public OnPressed MulticastDelegate|fun() @Called when the button is pressed
---@field public OnReleased MulticastDelegate|fun() @Called when the button is released
---@field public OnHovered MulticastDelegate|fun()
---@field public OnUnhovered MulticastDelegate|fun()
UButton = {}

---Returns true if the user is actively pressing the button.  Do not use this for detecting 'Clicks', use the OnClicked event instead.
---@return boolean
function UButton:IsPressed() end

---Sets the color multiplier for the button background
---@param InBackgroundColor FLinearColor
function UButton:SetBackgroundColor(InBackgroundColor) end

---@param InClickMethod EButtonClickMethod
function UButton:SetClickMethod(InClickMethod) end

---Sets the color multiplier for the button content
---@param InColorAndOpacity FLinearColor
function UButton:SetColorAndOpacity(InColorAndOpacity) end

---@param InPressMethod EButtonPressMethod
function UButton:SetPressMethod(InPressMethod) end

---Sets the color multiplier for the button background
---@param InStyle FButtonStyle
function UButton:SetStyle(InStyle) end

---@param InTouchMethod EButtonTouchMethod
function UButton:SetTouchMethod(InTouchMethod) end

