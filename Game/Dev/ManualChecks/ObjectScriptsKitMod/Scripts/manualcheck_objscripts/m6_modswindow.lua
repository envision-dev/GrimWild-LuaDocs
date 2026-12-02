-- M6: added to the Mods window by main.lua.
local This, Super = WidgetScript(UModsWindow) {}

local Id = math.random(100000, 999999)
local ClassName = This.GetObject():GetClass():GetName()

LogInfo(string.format("[ManualCheck M6] script instance %d created on %s, class %s, Blueprint: %s (expected: yes)",
    Id, This.GetObject():GetName(), ClassName, string.sub(ClassName, -2) == "_C" and "yes" or "no"))

function This.BuildWidgetTree()
    Super.BuildWidgetTree()
    LogInfo(string.format("[ManualCheck M6] BuildWidgetTree ran in instance %d; the designer's root widget is there: %s (expected: yes)",
        Id, This.GetObject().WidgetTree.RootWidget ~= nil and "yes" or "no"))
end

function This.OnInitialized()
    Super.OnInitialized()
    local Ticks = 0
    SetTimer(2, function()
        Ticks = Ticks + 1
        LogInfo(string.format("[ManualCheck M6] instance %d is alive, tick %d", Id, Ticks))
    end, true)
end
