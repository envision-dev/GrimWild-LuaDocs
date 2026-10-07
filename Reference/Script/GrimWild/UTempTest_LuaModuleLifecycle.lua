---@meta
---Pins the module lifecycle built on one persistent table per module file: a file is a module only when
---it calls BeginModule, everything its top-level code subscribes or schedules belongs to it, Reload is
---Unload followed by Load on that same table, and the old version's OnDestruct always runs before any
---code of the new one.
---Every expectation here is the designed behaviour, not a description of whatever an implementation
---happens to do, so a failing test means the implementation is wrong rather than the test.
---@class UTempTest_LuaModuleLifecycle : UTestSuiteBase
---@field private Fixture UTempTest_LuaModuleLifecycle_Fixture
UTempTest_LuaModuleLifecycle = {}

---@param WorldContext UObject
function UTempTest_LuaModuleLifecycle:Start(WorldContext) end

