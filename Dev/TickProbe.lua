-- TickProbe.lua, a module, in Content/Lua/Dev/

local This = BeginModule {}

function This.OnLoad()
    This.SetTickEnabled(true)
end

function This.OnTick(DeltaTime)
    LogInfo("TickProbe ticked")
    This.SetTickEnabled(false)
end

return This