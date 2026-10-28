---@meta
---Pins the rules that follow from a mod's Owner being named exactly like its mod id: which ids are refused
---and for what reason, that a manifest with a reserved id never becomes a discovered mod, and which
---explanation a require path gets when its first segment names no registered Owner.
---Every expectation here is the designed behaviour, not a description of whatever an implementation
---happens to do, so a failing test means the implementation is wrong rather than the test.
---@class UTempTest_ModIdRules : UTestSuiteBase
UTempTest_ModIdRules = {}

---@param WorldContext UObject
function UTempTest_ModIdRules:Start(WorldContext) end

