---@meta
---@class UScriptEnv : UObject, UDebugInterface
UScriptEnv = {}

---The name of this env: "Game" or a mod id. It is the first part of the require path of every script of the env.
---@return string
function UScriptEnv:GetEnvName() end

---The version of this env: the game version for Game and Dev, the version from the manifest for a mod. Empty for a mod whose version is not valid.
---@return string
function UScriptEnv:GetVersion() end

