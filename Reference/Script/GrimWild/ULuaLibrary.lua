---@meta
---Blueprint function library exposing utility functions for Lua scripting.
---@class ULuaLibrary : UBlueprintFunctionLibrary
ULuaLibrary = {}

---Call a function exposed by a loaded script's module table, with no arguments; no return value is read.
---@param RequirePath string
---@param FunctionName string
---@return boolean
function ULuaLibrary.CallModuleFunction(RequirePath, FunctionName) end

---Returns true if a script with this require path is currently loaded.
---@param RequirePath string
---@return boolean
function ULuaLibrary.IsModuleLoaded(RequirePath) end

---Reload of a loaded module; see ULuaSubsystem::ReloadModule for what a failure leaves behind.
---@param RequirePath string
---@return boolean
function ULuaLibrary.ReloadModule(RequirePath) end

---Universal entry: loads a module or runs a Plain Script.
---@param RequirePath string
---@return boolean
function ULuaLibrary.RequireScript(RequirePath) end

---Toggle OnTick for a module, including while it is loading.
---@param RequirePath string
---@param bEnabled boolean
function ULuaLibrary.SetTickEnabled(RequirePath, bEnabled) end

---Unload a module. No-op if not loaded.
---@param RequirePath string
function ULuaLibrary.UnloadModule(RequirePath) end

