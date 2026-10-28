-- Module.lua, a complete Module template.
-- Everything below is optional except "local This = BeginModule { ... }", which comes first, and "return This".
-- Basics.md explains what the game does with each part.

local This = BeginModule {}

---Executes once, after the whole file has loaded. require() of this Module returns only after it has finished.
function This.OnLoad()
end

---Executes every game frame while ticking is enabled.
---Ticking is off by default; call This.SetTickEnabled(true) to turn it on.
---@param DeltaTime number: time elapsed between the previous frame and the current frame, in seconds.
function This.OnTick(DeltaTime)
end

---Call This.Unload() function to unload this script, e.g. from a button callback.
---This removes it from the module list, runs OnUnload() at once, and then cleans up any delegate bindings, timers and routines created by this script.
---After that, any use of This raises an error until the Module is loaded again; IsModuleLoaded(This) is the one safe check.
---Example:
---function This.OnButtonPressed()
---    This.Unload()
---end

---Called once, when this script is unloaded (via the This.Unload() function, or externally by the engine, including when the game session ends).
---Use this to undo anything OnLoad() set up, e.g. releasing resources or state not already covered by automatic delegate cleanup.
---At the end of the session the world may already be gone, so a world getter called here can return nil.
function This.OnUnload()
end

--A Module must return the 'This' table that BeginModule returned.
return This