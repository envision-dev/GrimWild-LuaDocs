-- TickProbe.lua, a module, in Content/Lua/Dev/

local This = BeginModule { StartWithTickEnabled = false }

function This:OnConstruct()
    This:SetTickEnabled(true)
end

function This:OnTick(DeltaTime)
    LogInfo("TickProbe ticked")
    This:SetTickEnabled(false)
end

return This