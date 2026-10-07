local C = GetPlayerPawn().Camera
local Saved = C.RelativeLocation
C:DestroyComponent()
-- force a full GC from C++ or a console exec between these lines
print(pcall(function() return Saved.X end))