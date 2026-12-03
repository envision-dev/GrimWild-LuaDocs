---@meta
---What a script file declares itself to be, read from its text without running it.
---@class ELuaScriptKind
---@field public Module ELuaScriptKind [0] Declared with Module.
---@field public MainModule ELuaScriptKind [1] Declared with MainModule: the main.lua of a mod.
---@field public PlainScript ELuaScriptKind [2] Declares nothing, so every require runs it again.
---@field public WorldObjectScript ELuaScriptKind [3] Declared with WorldObjectScript.
---@field public AssetScript ELuaScriptKind [4] Declared with AssetScript.
---@field public WidgetScript ELuaScriptKind [5] Declared with WidgetScript.
ELuaScriptKind = {}
