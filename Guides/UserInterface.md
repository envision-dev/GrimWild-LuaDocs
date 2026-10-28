# User Interface

Scripts can add widgets to the interface of the player, style them, react to clicks and remove the widgets again.

## Two Kinds of Widget

A `UUserWidget` is a whole screen or panel. It owns a tree of smaller widgets and is usually built in the Unreal Editor.

A `UWidget` is everything inside that tree: buttons, text blocks, images, boxes.

Every widget a script creates belongs to the widget tree of a user widget, so creating one takes a parent user widget. The parent does not decide where the widget appears: the widget becomes visible only when it is added to a panel (see `Putting It on the Screen` below).

## Getting the HUD

```lua
local HUD = GetPlayerController():GetGameHUD()
```

`GetGameHUD()` returns the user widget that everything on the screen belongs to in a game level. In the main menu, the player controller is a different one, which `GetMenuPlayerController()` returns.

Panels already on the screen are fields of the HUD, or children that the usual widget methods return:

```lua
local HUD = GetPlayerController():GetGameHUD()

---@type UHorizontalBox
local HBox = HUD.SwitchablePanel:GetChildAt(0)
```

When the widget you want is deeper in the tree, `UWidgetLib.GetChildByName_Recursive(ParentWidget, RecursiveChildName)` finds a widget by its path of names, with dots between the names, such as `"Panel.Row.Label"`. The names come from the Widget Inspector window.

## Creating a Widget

`UWidgetLib` has one function per widget type, each taking the parent user widget and an optional name:

```lua
local HUD = GetPlayerController():GetGameHUD()

local Button = UWidgetLib.CreateButton(HUD)
local Label = UWidgetLib.CreateTextBlock(HUD)
local Row = UWidgetLib.CreateHorizontalBox(HUD)
```

The optional second argument sets the name of the widget instead of a generated one.

Tip: give it when you want the same name across game sessions, for instance so that another script can find the widget again:

```lua
local HUD = GetPlayerController():GetGameHUD()

local Button = UWidgetLib.CreateButton(HUD, "mymod_ReloadButton")
```

The API Reference lists every widget type that `UWidgetLib` can create.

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

`AddChild()` returns the slot the widget was put into, which holds layout settings such as padding. Different parents produce different slot types, and the API Reference lists what each one offers.

## Text

Text a player reads is an `FEText` rather than a string:

```lua
local Text = FEText()
Text.InlineText = "Reload scripts"
```

A text block takes one with `SetEText()`. `ObjectsAndValues.md` covers `FEText` and what `InlineText` means for translation.

## Style

Widgets of the game take their colors from a style rather than from color values, so that they follow the palette the player uses:

```lua
local Style = FWidgetColorStyle()
Style.Emphasis = EWidgetEmphasis.High
Style.Shade = EColorShade.DarkBase
```

`Emphasis` is how much the widget stands out, from `Low` to `Extreme`. `Shade` is how light or dark it is, from `DarkMinus` up to `LightPlus`.

A style can be passed in when the widget is created, or written onto a widget that already exists. In the second case, call `ApplyStyle()` to apply the change:

```lua
local HUD = GetPlayerController():GetGameHUD()
local Button = UWidgetLib.CreateButton(HUD)

Button.WidgetColorStyle.Emphasis = EWidgetEmphasis.High
Button:ApplyStyle()
```

`WidgetColorStyle` is a field, so writing into it changes the style of the button. A style returned by a function is a copy, and writing into it changes nothing (see `Copies and Originals` in `Basics.md`).

## Buttons With Text and Icons

These functions build the common cases in one call:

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

Button.OnClicked:Add(function()
    LogInfo("Button clicked")
end)
```

Callbacks defined inline are fine for listeners you never intend to remove by hand. To remove a listener later, keep the handle `Add()` returns, or use a named function. `Delegates.md` covers both.

Nothing about the button is special here: every delegate in the game works the same way.

## Ready-Made Windows

The HUD can create some standard windows, such as a confirmation window:

```lua
-- ConfirmExample.lua

local This = BeginModule {}

function This.OnConfirmed()
    LogInfo("Confirmed")
end

function This.OnLoad()
    local HUD = GetPlayerController():GetGameHUD()

    HUD:CreateConfirmationWindow("Confirm?", This.OnConfirmed)
end

return This
```

The HUD creates and shows the window, and calls `This.OnConfirmed()` when the player confirms. Draggable windows built from a user widget class work the same way, and the API Reference lists what the HUD offers and what each one takes.

## Removing Widgets

Unlike listeners, widgets a script created are not removed when its Module is unloaded, so scripts that add something to the interface remove it themselves in `OnUnload()`:

```lua
-- ReloadButton.lua

local This = BeginModule {}

function This.OnLoad()
    local HUD = GetPlayerController():GetGameHUD()
    local HBox = HUD.SwitchablePanel:GetChildAt(0)

    This.Button = UWidgetLib.CreateButton(HUD)
    HBox:AddChild(This.Button)
end

function This.OnUnload()
    if This.Button and This.Button:IsValid() then
        This.Button:RemoveFromParent()
    end
end

return This
```

Without that, reloading the Module during development leaves the old button in place and adds a new one next to it, and the player ends up with a row of them.

Plain Scripts have no `OnUnload()`, so running one twice creates two of everything it makes. Therefore, write a Module for any widget that has to be removed later.

## See Also

- `Delegates.md`: clicks and every other event in full.
- `ObjectsAndValues.md`: `FEText`, and why a struct read from a field behaves differently from one returned by a function.
- `UnrealConcepts.md`: Blueprints, the `_C` suffix, and worlds.
