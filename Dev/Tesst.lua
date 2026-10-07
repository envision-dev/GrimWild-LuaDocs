local This = {}

function This:OnDestruct()
        local Pawn = GetPlayerPawn()
    if not Pawn then return end
    Pawn.OnEscapeAction:RemoveLuaListeners()
end

return This