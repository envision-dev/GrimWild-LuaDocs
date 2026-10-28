-- Switches antialiasing to MSAA at Screen Percentage 100, with alpha to coverage on masked sprites.
-- Paired with AAMode_FXAA_SP200.lua for A/B comparison in packaged builds.

local World = GetWorld()

-- Set before the method switch: the engine coverage masks are 4-bit, and DefaultEngine.ini holds 8,
-- which would leave opaque pixels covering half their samples.
UKismetSystemLibrary.ExecuteConsoleCommand(World, "r.MSAACount 4", nil)
UKismetSystemLibrary.ExecuteConsoleCommand(World, "r.AntiAliasingMethod 3", nil)
UKismetSystemLibrary.ExecuteConsoleCommand(World, "r.ScreenPercentage 100", nil)

LogInfo("Antialiasing: MSAA 4x, Screen Percentage 100")