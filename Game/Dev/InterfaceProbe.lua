-- InterfaceProbe.lua, a plain script, in Content/Lua/Game/Dev/

local function Try(Label, Body)
    local bOk, Result = pcall(Body)
    LogInfo(Label .. ": ok=" .. tostring(bOk) .. ", result=" .. tostring(Result))
end

local PlayerPawn = GetPlayerPawn()
Try("pawn IsA UDebugInterface", function() return PlayerPawn:IsA(UDebugInterface) end)
Try("IDebugInterface", function() return IDebugInterface end)
Try("class IsA interface", function() return AGPlayerPawnBase:IsA(UDebugInterface) end)
Try("class IsChildOf interface", function() return AGPlayerPawnBase:IsChildOf(UDebugInterface) end)
Try("object IsChildOf", function() return PlayerPawn:IsChildOf(UDebugInterface) end)

local Spawned = GetWorld():SpawnActor(AActor)
Spawned:K2_DestroyActor()
Try("IsValid after destroy", function() return Spawned:IsValid() end)
Try("IsA after destroy", function() return Spawned:IsA(AActor) end)