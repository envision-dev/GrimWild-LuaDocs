-- M3 and M7: added to every option by main.lua.
local This, Super = AssetScript(UOptionData) {}

local Name = This.GetObject():GetName()
local ClassName = This.GetObject():GetClass():GetName()
local IsBlueprint = string.sub(ClassName, -2) == "_C"

LogInfo(string.format("[ManualCheck M3] script attached to %s, class %s, Blueprint: %s", Name, ClassName, IsBlueprint and "yes" or "no"))

function This.GetAvailableOptions()
    local List = Super.GetAvailableOptions()
    if List:Num() > 0 then
        List:Add("ManualCheck M3 entry")
    end
    if not This.Reported then
        This.Reported = true
        LogInfo(string.format("[ManualCheck M3] GetAvailableOptions ran on %s (Blueprint: %s): %d entries after the addition; GetScript finds this script: %s (expected: yes)",
            Name, IsBlueprint and "yes" or "no", List:Num(), This.GetObject():GetScript("manualcheck_objscripts.m3_option") ~= nil and "yes" or "no"))
    end
    return List
end

function This.ApplyChanges()
    LogInfo(string.format("[ManualCheck M3] ApplyChanges ran on %s (Blueprint: %s)", Name, IsBlueprint and "yes" or "no"))
    Super.ApplyChanges()
end

function This.PreUnload()
    Super.PreUnload()
    LogInfo(string.format("[ManualCheck M7] PreUnload of the option script ran on %s", Name))
end
