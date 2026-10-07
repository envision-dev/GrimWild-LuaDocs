---@meta
---Blueprint function library exposing utility functions for Lua scripting.
---@class ULuaLibrary : UBlueprintFunctionLibrary
ULuaLibrary = {}

---Call a function exposed by a loaded script's module table. The module table is passed as self
---(single argument); no return value is read.
---@param RequirePath string
---@param FunctionName string
---@return boolean
function ULuaLibrary.CallScriptFunction(RequirePath, FunctionName) end

---Returns true if a script with this require path is currently loaded.
---@param RequirePath string
---@return boolean
function ULuaLibrary.IsScriptLoaded(RequirePath) end

---Reload of a loaded module; see ULuaSubsystem::ReloadScript for what a failure leaves behind.
---@param RequirePath string
---@return boolean
function ULuaLibrary.ReloadScript(RequirePath) end

---Universal entry: loads a module or runs a Plain Script.
---@param RequirePath string
---@return boolean
function ULuaLibrary.RequireScript(RequirePath) end

---Toggle OnTick for a loaded module.
---@param RequirePath string
---@param bEnabled boolean
function ULuaLibrary.SetTickEnabled(RequirePath, bEnabled) end

---Unload a module. No-op if not loaded.
---@param RequirePath string
function ULuaLibrary.UnloadScript(RequirePath) end

