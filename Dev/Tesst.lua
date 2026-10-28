local This = {}

function This.OnUnload()
        local Pawn = GetPlayerPawn()
    if not Pawn then return end
    Pawn.OnEscapeAction:RemoveLuaListeners()
end

return This