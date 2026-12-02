---@meta
---Measures what thousands of per-object script instances would cost, so the instance architecture is
---chosen from numbers taken on a real build rather than from estimates: creating an instance by running
---its file once per object, the memory each one keeps, the full Lua collection it adds, and dispatching
---a per-frame hook to every instance through each candidate path.
---Every test passes when its measurement completed and its sanity checks hold; the numbers themselves
---are reported as RESULT lines and repeated in one SUMMARY block at the end of the run.
---@class UTempTest_LuaInstanceBench : UTestSuiteBase
---@field private Fixtures TArray<UTempTest_LuaInstanceBench_Fixture>
---@field private ScriptedObjects TArray<UTempTest_LuaInstanceBench_HookObject>
---@field private ScriptedClassObjects TArray<UTempTest_LuaInstanceBench_HookObject>
---@field private PlainClassObjects TArray<UTempTest_LuaInstanceBench_HookObject>
UTempTest_LuaInstanceBench = {}

