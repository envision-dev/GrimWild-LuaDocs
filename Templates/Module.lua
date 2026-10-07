-- Module.lua, a complete Module template.
-- Everything below is optional except "local This = BeginModule { ... }", which comes first, and "return This".
-- Basics.md explains what the game does with each part.

local This = BeginModule {
    ---Set to 'true' to enable OnTick() execution from the start of the script lifecycle.
    ---We can also switch tick execution by calling This:SetTickEnabled() during lifecycle, once OnConstruct() has returned.
    StartWithTickEnabled = false,
}

---Executes once, after the whole file has loaded. require() of this Module returns only after it has finished.
function This:OnConstruct()
end

---Executes every game frame.
---Ticking starts on load only if This.StartWithTickEnabled is true; This:SetTickEnabled() turns it on and off afterwards.
---This:SetTickEnabled() has no effect in the top-level code or in OnConstruct(), because ticking is set up only after OnConstruct() returns.
---@param DeltaTime number: time elapsed between the previous frame and the current frame, in seconds.
function This:OnTick(DeltaTime)
end

---Call This:Unload() function to unload this script, e.g. from a button callback.
---This removes it from the module list, runs OnDestruct() at once, and then cleans up any delegate bindings, timers and routines created by this script.
---After that, any use of This raises an error until the Module is loaded again; This:IsLoaded() is the one safe check.
---Example:
---function This:OnButtonPressed()
---    This:Unload()
---end

---Called once, when this script is unloaded (via the This:Unload() function, or externally by the engine, including when the game session ends).
---Use this to undo anything OnConstruct() set up, e.g. releasing resources or state not already covered by automatic delegate cleanup.
---At the end of the session the world may already be gone, so a world getter called here can return nil.
function This:OnDestruct()
end

--A Module must return the 'This' table that BeginModule returned.
return This
