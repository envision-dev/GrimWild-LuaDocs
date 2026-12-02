---@meta
---A world object with one hook, for measuring what a call into a hooked function costs with and without a script.
---The hook is declared on this common base, so the override installed for the scripted subclass is added to that
---class alone and the plain subclass stays a class without an override.
---@class UTempTest_LuaInstanceBench_HookObject : UWorldObject
UTempTest_LuaInstanceBench_HookObject = {}

---Overridable from Object Scripts: function This.BenchHook(DeltaTime) end
---@param DeltaTime number
function UTempTest_LuaInstanceBench_HookObject:BenchHook(DeltaTime) end

---The functions of UTempTest_LuaInstanceBench_HookObject that an object script can override; its Super holds them.
---@class UTempTest_LuaInstanceBench_HookObject__Hooks : UWorldObject__Hooks
local UTempTest_LuaInstanceBench_HookObject__Hooks = {}

---Overridable from Object Scripts: function This.BenchHook(DeltaTime) end
---@param DeltaTime number
function UTempTest_LuaInstanceBench_HookObject__Hooks.BenchHook(DeltaTime) end

