# User Interface

Scripts can add widgets to the interface of the player, style them, react to clicks, show messages to the player and remove the widgets again. Widget Scripts change how the widgets of the game behave (see `Widget Scripts` below).

## Two Kinds of Widget

A `UUserWidget` is a whole screen or panel. It owns a tree of smaller widgets and is usually built in the Unreal Editor.

A `UWidget` is everything inside that tree: buttons, text blocks, images, boxes.

Every widget a script creates belongs to the widget tree of a user widget, so creating one takes a parent user widget. The parent does not decide where the widget appears: the widget becomes visible only when it is added to a panel (see `Putting It on the Screen` below).

## Getting the HUD

The HUD is the user widget that everything on the screen belongs to. The game creates it when the player enters a world and destroys it when the player leaves, together with every widget in it. Use it only between `OnEnterWorld()` and `OnPreLeaveWorld()` (see `Entering and Leaving the World` in `ScriptLifecycle.md`).

| World | The HUD |
| --- | --- |
| the Gameplay map | `GetPlayerController():GetGameHUD()` |
| the Main Menu | `GetMenuPlayerController().MenuWindow` |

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

`CreateUserWidget(WidgetClass, Params?)` takes an optional `FUserWidgetCreationParams`:

| Field | Meaning |
| --- | --- |
| `IndividualScripts` | require paths of Widget Scripts for this widget only (see `Widget Scripts` below) |
| `Name` | a name for the widget that stays the same across game sessions; empty gives a generated name |

```lua
local Params = FUserWidgetCreationParams()
Params.Name = "mymod_Window"

local Window = UWidgetLib.CreateUserWidget(WindowClass, Params)
```

Scripts may create widgets only while the enabled mods are running (see `Enabled Mods Phases` in `ModLifecycle.md`). A widget created at another time gets no Widget Scripts.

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
Style.Shade = EColorShade.DarkMinus
```

`Emphasis` is how much the widget stands out:

| Emphasis | For a button that |
| --- | --- |
| `Low` | does a secondary action, such as Close or Cancel |
| `Medium` | does an ordinary action |
| `High` | does the main action of its window, such as Apply or Confirm |
| `Extreme` | does something that cannot be undone or is dangerous, such as Delete |

`Shade` is how light or dark the widget is, from `DarkMinus` up to `LightPlus`. Use a shade from the other end of the range than the background: `DarkMinus` on a light background such as `LightPlus`, and `LightPlus` on a dark background such as `DarkMinus`.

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
-- Content/Lua/Game/Examples/ConfirmExample.lua (example)

local This = Module {}

function This.OnConfirmed()
    LogInfo("Confirmed")
end

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    if WorldType ~= EGameWorldType.Gameplay then
        return
    end

    local HUD = GetPlayerController():GetGameHUD()
    HUD:CreateConfirmationWindow("Confirm?", This.OnConfirmed)
end

return This
```

The HUD creates and shows the window, and calls `This.OnConfirmed()` when the player confirms. Draggable windows built from a user widget class work the same way, and the API Reference lists what the HUD offers and what each one takes.

## Removing Widgets

Leaving the world destroys the HUD and every widget in it, and so does every change of the enabled mods, because it takes the player to the Main Menu again. A Module that adds a widget in `OnEnterWorld()` therefore removes it in `OnPreLeaveWorld()`, for the case where the Module unloads while the player stays in the world:

```lua
-- Content/Lua/Game/Examples/ReloadButton.lua (example)

local This = Module {}

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    if WorldType ~= EGameWorldType.Gameplay then
        return
    end

    local HUD = GetPlayerController():GetGameHUD()
    local HBox = HUD.SwitchablePanel:GetChildAt(0)

    This.Button = UWidgetLib.CreateButton(HUD)
    HBox:AddChild(This.Button)
end

---@param WorldType EGameWorldType
function This.OnPreLeaveWorld(WorldType)
    if This.Button and This.Button:IsValid() then
        This.Button:RemoveFromParent()
    end
    This.Button = nil
end

return This
```

Without `OnPreLeaveWorld()`, reloading the Module during development leaves the old button in place and adds a new one next to it, and the player ends up with a row of them.

Plain Scripts have nothing the game calls when they end, so running one twice creates two of everything it makes. Therefore, write a Module for any widget that has to be removed later.

## System Messages

`SystemMessage(Type, Text, bWriteToLog?)` shows a message to the player. It is how a script tells the player that something happened or failed.

| Parameter | Meaning |
| --- | --- |
| `Type` | an `ESystemMessageType`: `Note`, `Success`, `Warning`, `Fail` or `Error` |
| `Text` | the text of the message, as a string |
| `bWriteToLog?` | `false` shows the message without writing it to the log; by default the message is also written to the log once, with the file and line of the call |

`Fail` is for an action of the player that did not work out, which is expected in normal play. `Error` is for a technical error. In the log, `Note`, `Success` and `Fail` are notes, while `Warning` and `Error` are written as warnings and errors.

`Text` is a string, so an `FEText` is resolved first with `Get()`, which also fills its placeholders:

```lua
-- SavedText is an FEText with the placeholder {0}
SystemMessage(ESystemMessageType.Success, SavedText:Get(DisplayName))
```

Pass `false` when the message repeats something the script has already written to the log:

```lua
LogError("Could not save " .. DisplayName)
SystemMessage(ESystemMessageType.Error, ResolvedText, false)
```

## Widget Scripts

A Widget Script is an Object Script for widgets. `ObjectScripts.md` covers what all Object Scripts share: the declaration, overriding, `Super`, `GetScript()` and adding scripts from `SetupContent()`. This chapter covers what is particular to widgets.

```lua
local This, Super = WidgetScript(UGUserWidget) {}
```

### Which Widgets Get a Script

The scripts of a widget come in this order:

1. The Built-in scripts of its class: `WidgetScripts` in the class defaults.
2. Scripts added by class, from `UGUserWidget` down to the class of the widget. Scripts added to the same class keep the order of the mods.
3. Individual scripts, from `FUserWidgetCreationParams.IndividualScripts` of `CreateUserWidget()`.

Right after each script come the scripts added to its require path, and right after each of those, the scripts added to theirs. A widget built only by scripts may have no class of its own, so the require path of its script is the key for other mods:

```lua
-- <mod folder>/Scripts/thirdmod/main.lua (example)

local This = MainModule {}

function This.SetupContent()
    -- Runs right after othermod.InventoryWindow on every widget that runs it
    AddWidgetScript("othermod.InventoryWindow", "thirdmod.InventoryExtra")
end

return This
```

`RemoveWidgetScript()` with a require path as the key removes only the script added to that path, not the script itself from other places.

`WidgetScripts` is a field of the class default object. Changing it from a script is a debugging aid only: the change outlives the enabled mods that made it.

### Building the Widget Tree

When a widget initializes, the game does this, in this order:

1. creates the script instances of the widget;
2. calls `BuildWidgetTree()`, an overridable function;
3. checks that every required `BindWidget` field of the widget holds a widget;
4. goes on with the usual initialization, such as `OnInitialized()`.

`BuildWidgetTree()` is where a Widget Script builds widgets and fills `BindWidget` fields. A `BindWidget` field is a widget field that the widget cannot work without. The API Reference marks it with `@BindWidget: required` (`@BindWidgetOptional` for a field that may stay empty). When a required field is still empty after `BuildWidgetTree()`, the widget does not work as its class expects.

A widget made in a Blueprint already has its designer tree when `BuildWidgetTree()` runs. A script cannot stop that tree from being built, but it can remove or replace widgets in it.

A widget class written only in C++ has an empty tree, and its scripts build all of it:

```lua
-- Content/Lua/Game/Examples/DrawingWindow.lua (example)

local This, Super = WidgetScript(UGUserWidget) {}

function This.BuildWidgetTree()
    Super.BuildWidgetTree()
    This.GetObject().WidgetTree.RootWidget = UWidgetLib.CreateCanvasPanel(This.GetObject())
end
```

A widget initializes only when it is created for a player. A widget without a player does not initialize and runs no script.

### Tooltips

Bind a tooltip in `BuildWidgetTree()`, because the engine reads the binding when it first builds the widget for the screen. The callback returns the tooltip widget, or `nil` when it has nothing to show:

```lua
function This.BuildWidgetTree()
    Super.BuildWidgetTree()

    local Tip = UWidgetLib.CreateTextBlock(This.GetObject())
    Tip:SetText("Shown on hover")

    This.GetObject().ToolTipWidgetDelegate:Bind(function()
        if This.HasNothingToSay then
            return nil
        end
        return Tip
    end)
end
```

### Tick and OnPaint

`Tick()` runs every frame, and `OnPaint()` every time the widget is drawn, so both cost time on every frame. A widget gets them from its scripts only if one of its scripts overrides them: other widgets of the same class do not pay for them. `Tick()` also needs the tick frequency of the widget class to allow ticking: with a frequency of `Never`, `Tick()` is never called. Prefer delegates and timers to `Tick()`.

`OnPaint()` receives the drawing context of the call, and drawing into it draws on the screen:

```lua
function This.OnPaint(Context)
    Super.OnPaint(Context)
    UWidgetBlueprintLibrary.DrawLine(Context, FVector2D(0, 0), FVector2D(400, 400), FLinearColor(1, 1, 1, 1), true, 4)
end
```

A widget redraws when something on it changes, the same way as with a Blueprint `OnPaint()`, not every frame.

### How Long a Widget Script Lives

A widget has no explicit end. Its script instances end when the widget is garbage collected, and their delegate listeners and timers are removed then. When the enabled mods change, the game collects the widgets of the previous mods before their Envs unload. Do not rely on `Destruct()` of a Widget Script when the enabled mods change.

A widget has a Dynamic State, which `GetStateHandle()` returns (see `DynamicState.md`). It is never saved.

## See Also

- `ObjectScripts.md`: what Widget Scripts share with all Object Scripts.
- `Delegates.md`: clicks and every other event in full.
- `ObjectsAndValues.md`: `FEText`, and why a struct read from a field behaves differently from one returned by a function.
- `UnrealConcepts.md`: Blueprints, the `_C` suffix, and worlds.
