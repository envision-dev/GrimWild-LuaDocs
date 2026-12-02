-- M4: given by ManualCheck.ObjectScripts.Paint.
local This, Super = WidgetScript(UTempTest_ObjectScripts_Widget) {}

function This.BuildWidgetTree()
    Super.BuildWidgetTree()
    This.GetObject().WidgetTree.RootWidget = UWidgetLib.CreateCanvasPanel(This.GetObject())
end

function This.OnPaint(Context)
    Super.OnPaint(Context)
    UE.UWidgetBlueprintLibrary.DrawLine(Context, UE.FVector2D(0, 0), UE.FVector2D(400, 400), UE.FLinearColor(1, 1, 1, 1), true, 4)
    This.GetObject():Record("m4 OnPaint")
end
