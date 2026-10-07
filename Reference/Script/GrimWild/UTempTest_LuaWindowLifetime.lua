---@meta
---A struct a Lua listener receives by reference is the broadcaster's own memory for exactly as long as the
---call lasts. Both halves are pinned here, because a fix for either one alone breaks the other silently.
---@class UTempTest_LuaWindowLifetime : UTestSuiteBase
---@field private Fixture UTempTest_LuaWindowLifetime_Fixture
UTempTest_LuaWindowLifetime = {}

---@param WorldContext UObject
function UTempTest_LuaWindowLifetime:Start(WorldContext) end

