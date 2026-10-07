---@meta
---Channel between the generated Lua files and the suite.
---One ordered list of tags rather than a counter per case: several assertions are about which version
---of a module answered and in what order two things happened, and a set of counters could not answer
---either.
---@class UTempTest_LuaModuleLifecycle_Fixture : UObject
---@field public OnEvent MulticastDelegate|fun(Value: integer)
---@field public NativeCallCount integer
---@field public LastError string @Written by scripts that catch an error, so the suite can read the message the script received rather than whatever the error reporter chose to log.
---@field public bReloadRequested boolean @Read and cleared by a module's own OnTick, so the suite can ask for one reload from inside the tick without the module reloading itself on every frame.
UTempTest_LuaModuleLifecycle_Fixture = {}

---@param Value integer
function UTempTest_LuaModuleLifecycle_Fixture:BroadcastNative(Value) end

---Drops the recorded tags and leaves everything else alone, for a test that has to observe a second
---window without the first window's reports in it.
function UTempTest_LuaModuleLifecycle_Fixture:ClearRecords() end

---@param Tag string
---@return integer
function UTempTest_LuaModuleLifecycle_Fixture:Count(Tag) end

---@return integer
function UTempTest_LuaModuleLifecycle_Fixture:CountSubscribers() end

---@param Prefix string
---@return integer
function UTempTest_LuaModuleLifecycle_Fixture:CountWithPrefix(Prefix) end

---One line naming every recorded tag in order, for the log that accompanies a failure.
---@return string
function UTempTest_LuaModuleLifecycle_Fixture:Describe() end

---@return UTempTest_LuaModuleLifecycle_Fixture
function UTempTest_LuaModuleLifecycle_Fixture.GetCurrent() end

---Subscribed natively so every test keeps a listener no Lua-side cleanup may ever touch. A test
---that ends with this one missing has found cleanup reaching past the Lua layer.
---@param Value integer
function UTempTest_LuaModuleLifecycle_Fixture:NativeHandler(Value) end

function UTempTest_LuaModuleLifecycle_Fixture:RebindNativeHandler() end

---@param Tag string
function UTempTest_LuaModuleLifecycle_Fixture:Record(Tag) end

function UTempTest_LuaModuleLifecycle_Fixture:ResetAll() end

---Every tag starting with Prefix, in the order they were reported.
---@param Prefix string
---@return TArray<string>
function UTempTest_LuaModuleLifecycle_Fixture:TagsWithPrefix(Prefix) end

