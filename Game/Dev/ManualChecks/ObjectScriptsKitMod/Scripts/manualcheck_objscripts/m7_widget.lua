-- M7: given by ManualCheck.ObjectScripts.ArmSessionEnd.
local This, Super = WidgetScript(UTempTest_ObjectScripts_Widget) {}

function This.OnInitialized()
    Super.OnInitialized()
    LogInfo(string.format("[ManualCheck M7] widget script armed on %s", This.GetObject():GetName()))
end

function This.Destruct()
    Super.Destruct()
    LogInfo(string.format("[ManualCheck M7] Destruct of the widget script ran on %s", This.GetObject():GetName()))
end
