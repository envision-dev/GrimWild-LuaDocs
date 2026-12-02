---@meta
---Stands in for the engine object a per-object script is bound to. One per benchmarked instance, so a
---hook that calls into C++ crosses into a distinct object every time, as it would in a populated world,
---rather than hitting one hot object over and over.
---@class UTempTest_LuaInstanceBench_Fixture : UObject
UTempTest_LuaInstanceBench_Fixture = {}

---@param Amount number
function UTempTest_LuaInstanceBench_Fixture:AddValue(Amount) end

