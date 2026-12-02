-- Manual check of entering and leaving the world. Require it once from the in-game console:
-- lua.do require("Game.Dev.ManualChecks.WorldHooks")
-- then change maps, apply a mod list, stop PIE and quit, and read the [ManualCheck] lines in the log.
local This = Module {}

-- Each getter is checked on its own, so a line names the one that returned nil instead of the script raising an error.
local function Describe(WorldType)
    local Parts = { "type " .. tostring(WorldType) }

    local World = GetWorld()
    table.insert(Parts, "world " .. tostring(World ~= nil))

    local GameWorld = UGameWorld.Get()
    table.insert(Parts, "game world " .. tostring(GameWorld ~= nil))
    if GameWorld then
        table.insert(Parts, "type asked from the world " .. tostring(GameWorld:GetGameWorldType()))
    end

    local HUD
    if WorldType == UE.EGameWorldType.Gameplay then
        local Controller = GetPlayerController()
        table.insert(Parts, "controller " .. tostring(Controller ~= nil))
        HUD = Controller and Controller:GetGameHUD()
    else
        local Controller = GetMenuPlayerController()
        table.insert(Parts, "controller " .. tostring(Controller ~= nil))
        HUD = Controller and Controller.MenuWindow
    end
    table.insert(Parts, "HUD " .. tostring(HUD ~= nil))

    return table.concat(Parts, ", ")
end

function This.OnEnterWorld(WorldType)
    LogInfo("[ManualCheck] enter: " .. Describe(WorldType))
end

function This.OnPreLeaveWorld(WorldType)
    LogInfo("[ManualCheck] leave: " .. Describe(WorldType))
end

function This.OnUnload()
    LogInfo("[ManualCheck] WorldHooks unloaded")
end

return This
