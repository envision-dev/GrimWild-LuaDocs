-- Module.lua, a complete Module template.
-- Everything below is optional except "local This = Module {}", which comes first, and "return This".
-- Basics.md explains what the game does with each function.

local This = Module {}

---Called by the game once, when the Module loads.
function This.OnLoad()
    This.SetTickEnabled(true) -- Ticking is off by default; this line turns OnTick() on
end

---Called by the game once per frame, while ticking is enabled.
---@param DeltaTime number seconds since the previous frame
function This.OnTick(DeltaTime)
end

---Called by the game each time the player enters a world, once its HUD exists.
---@param WorldType EGameWorldType the Gameplay map or the Main Menu
function This.OnEnterWorld(WorldType)
end

---Called by the game each time the player is about to leave the world.
---@param WorldType EGameWorldType the Gameplay map or the Main Menu
function This.OnPreLeaveWorld(WorldType)
end

---Called by the game once, when this Module is being unloaded.
function This.OnUnload()
end

-- Your own fields and functions go here

return This
