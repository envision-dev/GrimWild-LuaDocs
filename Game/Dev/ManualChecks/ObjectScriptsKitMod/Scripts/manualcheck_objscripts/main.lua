-- The kit mod of Docs/ObjectScriptsManualChecks.md. ManualCheck.ObjectScripts.Install copies it into the mod
-- project folder and enables it; ManualCheck.ObjectScripts.Uninstall disables and deletes that copy.
local This = MainModule {}

LogInfo("[ManualCheck] kit mod main.lua loaded")

function This.SetupContent()
    AddAssetScript(UOptionData, "manualcheck_objscripts.m3_option")
    AddWidgetScript(UModsWindow, "manualcheck_objscripts.m6_modswindow")
    AddWidgetScript(UTempTest_ObjectScripts_NeverTickWidget, "manualcheck_objscripts.m2_added")
    LogInfo("[ManualCheck] kit mod SetupContent added 3 scripts")
end

return This
