---@meta
---@class ULuaSubsystem : UGameInstanceSubsystem, UDebugInterface
---@field public ScriptBudgetLoadSeconds number @Wall-clock budget for chunk execution and OnLoad.
---@field public ScriptBudgetTickSeconds number @Wall-clock budget for OnTick.
---@field public ScriptBudgetCallbackSeconds number @Wall-clock budget for delegate dispatch, OnUnload, and CallModuleFunction.
---@field private BaseGameEnv UBaseGameScriptEnv
ULuaSubsystem = {}

---Every script file of every registered env, Game and the enabled mods, in registration order. Emits normalized
---(lowercase) require paths.
---@param OutInfos TArray<FLuaScriptFileInfo> @[out, modified in place]
function ULuaSubsystem:DiscoverScripts(OutInfos) end

---The env registered under Name ("Game" or a mod id), or null. Reflected so scripts can reach an env,
---for instance to print it with DebugObject().
---@param Name string
---@return UScriptEnv
function ULuaSubsystem:FindEnvByName(Name) end

---@return ULuaSubsystem
function ULuaSubsystem.Get() end

---Register an env and create its env table.
---@param Owner UScriptEnv
function ULuaSubsystem:RegisterEnv(Owner) end

---Unload all modules owned by Owner, in reverse load order.
---@param Owner UScriptEnv
function ULuaSubsystem:UnloadEnv(Owner) end

---Unregister an env and release its env table and module tables. Always unloads first, so it can
---never leave module refs, tick entries, or delegate handles alive.
---@param Owner UScriptEnv
function ULuaSubsystem:UnregisterEnv(Owner) end

---Called from UScriptEnv::BeginDestroy to handle stale envs. Runs no Lua: GC is not a safe
---place to execute script code (OnUnload could call NewObject, which GC forbids). Only
---registry refs and bookkeeping are released; this path logs LOG_ERROR because it indicates the
---env was garbage collected without an explicit UnloadEnv.
---@param Owner UScriptEnv
function ULuaSubsystem:UnregisterEnvIfStale(Owner) end

