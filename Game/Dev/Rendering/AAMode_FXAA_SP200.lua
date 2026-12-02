-- Switches antialiasing to the reference mode: FXAA at Screen Percentage 200.
-- Paired with AAMode_MSAA_SP100.lua for A/B comparison in packaged builds.

local World = GetWorld()

UKismetSystemLibrary.ExecuteConsoleCommand(World, "r.AntiAliasingMethod 1", nil)
UKismetSystemLibrary.ExecuteConsoleCommand(World, "r.ScreenPercentage 200", nil)

LogInfo("Antialiasing: FXAA, Screen Percentage 200")