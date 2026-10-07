---@meta
---The delegate and the Lua-to-C++ result channel used by UTempTest_LuaWindowLifetime.
---Deliberately a plain UObject: the suite must create no actors, components or tick sources.
---@class UTempTest_LuaWindowLifetime_Fixture : UObject
---@field public OnRefPayload MulticastDelegate|fun(Value: FVector) @Takes its argument by non-const reference, so a listener receives a window into the broadcast's own parameter memory rather than a copy of it.
---@field public ListenerCallCount integer
---@field public RecordedXA number @Written by two different listeners, so one broadcast can show both of them saw the same argument.
---@field public RecordedXB number
---@field public ReadX number
---@field public ToStringResult string
---@field public bFirstRawEqual boolean @Two identity comparisons made in one Lua call, so one run can report both.
---@field public bSecondRawEqual boolean
---@field public bInnerCallFailed boolean @An error caught inside a Lua call that is expected to succeed as a whole.
---@field public InnerErrorMessage string
---@field public bLuaCallFailed boolean
---@field public LuaErrorMessage string
UTempTest_LuaWindowLifetime_Fixture = {}

---Resolution channel for the generated Lua module, which has no other way to reach this instance.
---@return UTempTest_LuaWindowLifetime_Fixture
function UTempTest_LuaWindowLifetime_Fixture.GetCurrent() end

