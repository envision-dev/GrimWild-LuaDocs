# User Interface

How a Script puts something on the screen: reaching the player's interface, creating widgets, styling them, and removing them again.

## Two Kinds of Widget

A `UUserWidget` is a whole screen or panel. It owns a tree of smaller widgets and is usually built in the Unreal Editor.

A `UWidget` is everything inside such a tree: buttons, text blocks, images, boxes.

Every widget a Script creates has to belong to some user widget's tree, which is why creating one asks for a parent user widget. That parent is not where the widget appears; it is what the widget belongs to. Making it visible is a separate step.

## Reaching the Player's Interface

```lua
local HUD = GetPlayerController():GetGameHUD()
```

That is the user widget everything else on screen belongs to while the player is in a game level. In the main menu the controller is a different one, reached with `GetMenuPlayerController()`.

Panels already on the screen are reached through the HUD's own fields and the usual widget methods:

```lua
local HUD = GetPlayerController():GetGameHUD()

---@type UHorizontalBox
local HBox = HUD.SwitchablePanel:GetChildAt(0)
```

When the widget you want is deeper in the tree, `UWidgetLib.GetChildByName_Recursive(ParentWidget, RecursiveChildName)` walks down by name, with dots between the steps, such as `"Panel.Row.Label"`. The names come from the Widget Inspector window.

## Creating a Widget

`UWidgetLib` has one function per widget type, each taking the parent user widget and an optional name:

```lua
local HUD = GetPlayerController():GetGameHUD()

local Button = UWidgetLib.CreateButton(HUD)
local Label = UWidgetLib.CreateTextBlock(HUD)
local Row = UWidgetLib.CreateHorizontalBox(HUD)
```

The optional second argument fixes the widget's name instead of letting one be generated. Give it when you want the same name across game sessions, for instance so that another Script can find the widget again:

```lua
local HUD = GetPlayerController():GetGameHUD()

local Button = UWidgetLib.CreateButton(HUD, "mymod_ReloadButton")
```

The API Reference lists the full set: boxes, panels, overlays and scale boxes for layout; text blocks, images, progress bars, check boxes, combo boxes, editable text boxes and list views for content.

For a whole screen built in the Unreal Editor, load the class and create the user widget from it:

```lua
local WindowClass = UClass.Load("/Game/UserInterface/Dev/WBP_UPropertyViewer.WBP_UPropertyViewer_C")

local Window = UWidgetLib.CreateUserWidget(WindowClass)
```

The path ends in `_C` because what you want is the class, not the asset. `UnrealConcepts.md` explains why.

## Putting It on the Screen

A newly created widget exists and is not visible. Add it to something that already is:

```lua
local HUD = GetPlayerController():GetGameHUD()
local HBox = HUD.SwitchablePanel:GetChildAt(0)
local Button = UWidgetLib.CreateButton(HUD)

HBox:AddChild(Button)
```

`AddChild()` returns the slot the widget was put into, which is where layout settings such as padding live. Different parents produce different slot types, and the API Reference lists what each one offers.

## Text

Text a player reads is an `FEText` rather than a string:

```lua
local Text = FEText()
Text.InlineText = "Reload scripts"
```

A text block takes one with `SetEText()`. `ObjectsAndValues.md` covers `FEText` and what `InlineText` means for translation.

## Style

The game's widgets take their colors from a style rather than from raw color values, so that they follow whatever palette the player is using:

```lua
local Style = FWidgetColorStyle()
Style.Emphasis = EWidgetEmphasis.High
Style.Shade = EColorShade.DarkBase
```

`Emphasis` is how much the widget stands out, from `Low` to `Extreme`. `Shade` is how light or dark it sits, from `DarkMinus` up to `LightPlus`.

A style can be passed in when the widget is created, or written onto a widget that already exists. In the second case the widget has to be told to apply the change:

```lua
local HUD = GetPlayerController():GetGameHUD()
local Button = UWidgetLib.CreateButton(HUD)

Button.WidgetColorStyle.Emphasis = EWidgetEmphasis.High
Button:ApplyStyle()
```

That works because `WidgetColorStyle` is a field, so writing into it changes the button's own style. A style returned by a function is a copy, and writing into that changes nothing. `Basics.md` covers the rule.

## Buttons With Text and Icons

Three functions build the common cases in one call:

| Call | Creates |
| --- | --- |
| `UWidgetLib.CreateButtonWithText(Parent, Text, Style?)` | a button with a text block |
| `UWidgetLib.CreateButtonWithIcon(Parent, IconId, Style?)` | a button with an icon |
| `UWidgetLib.CreateButtonWithTextAndIcon(Parent, Text, IconId, Style?)` | a button with both |

For example:

```lua
local HUD = GetPlayerController():GetGameHUD()
local HBox = HUD.SwitchablePanel:GetChildAt(0)

local Text = FEText()
Text.InlineText = "Reload scripts"

local Style = FWidgetColorStyle()
Style.Emphasis = EWidgetEmphasis.High

local Button = UWidgetLib.CreateButtonWithText(HUD, Text, Style)
HBox:AddChild(Button)

local IconButton = UWidgetLib.CreateButtonWithIcon(HUD, "Icon_Fire", Style)
HBox:AddChild(IconButton)
```

An icon is named by its asset name, which the Asset View window shows.

## Reacting to a Click

A button broadcasts clicks through a delegate:

```lua
local HUD = GetPlayerController():GetGameHUD()
local Button = UWidgetLib.CreateButton(HUD)

Button.OnClicked:Add(function() LogWarn("Clicked the button!") end)
```

A callback written inline is fine for a listener you never intend to remove by hand. To be able to remove it later, keep the handle `Add()` returns, or use a named function. `Delegates.md` covers both.

Nothing about the button is special here. Every delegate in the game works the same way, and every rule about callbacks applies.

## Ready-Made Windows

The HUD builds some standard pieces for you rather than making every Script assemble them:

```lua
-- ConfirmExample.lua, a complete Module, in Content/Lua/Dev/

local This = BeginModule {}

function This.OnConfirmed()
    LogWarn("Nice!")
end

function This:OnConstruct()
    local HUD = GetPlayerController():GetGameHUD()

    HUD:CreateConfirmationWindow("Confirm?", This.OnConfirmed)
end

return This
```

The window is built, shown, and calls back when the player confirms. Draggable windows built from a user widget class work the same way, and the API Reference lists what the HUD offers and what each one takes.

## Removing Widgets

Widgets a Script created are not removed when its Module is unloaded. Listeners are; widgets are not. A Script that adds something to the interface removes it itself, in `OnDestruct()`:

```lua
-- ReloadButton.lua, a complete Module, in Content/Lua/Dev/

local This = BeginModule {}

function This:OnConstruct()
    local HUD = GetPlayerController():GetGameHUD()
    local HBox = HUD.SwitchablePanel:GetChildAt(0)

    This.Button = UWidgetLib.CreateButton(HUD)
    HBox:AddChild(This.Button)
end

function This:OnDestruct()
    if This.Button and This.Button:IsValid() then
        This.Button:RemoveFromParent()
    end
end

return This
```

Without that, reloading the Script during development leaves the old button in place and adds a new one next to it, and the player ends up with a row of them.

A Plain Script has no `OnDestruct()`, so running it twice creates two of everything it makes. Therefore, write a Module for anything that stays on the screen.

## See Also

- `Delegates.md`: clicks and every other event in full.
- `ObjectsAndValues.md`: `FEText`, and why a struct read from a field behaves differently from one returned by a function.
- `UnrealConcepts.md`: Blueprints, the `_C` suffix, and worlds.
