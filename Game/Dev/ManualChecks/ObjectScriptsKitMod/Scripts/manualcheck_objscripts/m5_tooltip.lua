-- M5: given by ManualCheck.ObjectScripts.Tooltip.
local This, Super = WidgetScript(UTempTest_ObjectScripts_Widget) {}

function This.BuildWidgetTree()
    Super.BuildWidgetTree()
    local Canvas = UWidgetLib.CreateCanvasPanel(This.GetObject())
    local Label = UWidgetLib.CreateTextBlock(This.GetObject())
    Label:SetText("ManualCheck M5: rest the mouse anywhere over the game for two seconds")
    Canvas:AddChildToCanvas(Label):SetPosition(UE.FVector2D(200, 200))
    This.GetObject().WidgetTree.RootWidget = Canvas

    This.Tip = UWidgetLib.CreateTextBlock(This.GetObject())
    This.Tip:SetText("ManualCheck M5 tooltip")
    This.Asked = 0
    This.GetObject().ToolTipWidgetDelegate:Bind(function()
        This.Asked = This.Asked + 1
        if This.Asked <= 3 then
            LogInfo(string.format("[ManualCheck M5] the engine asked the script for the tooltip (call %d)", This.Asked))
        end
        return This.Tip
    end)
    This.GetObject():SetVisibility(UE.ESlateVisibility.Visible)
end
