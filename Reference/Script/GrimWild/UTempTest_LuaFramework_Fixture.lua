---@meta
---Channel between the Lua under test and UTempTest_LuaFramework: the widgets a chunk works on, the object
---it hands back, and the text it answers with.
---@class UTempTest_LuaFramework_Fixture : UObject
---@field public ObservedObject UObject
---@field public Panel UVerticalBox
---@field public ChildA UTextBlock
---@field public ChildB UTextBlock
---@field public ChildC UTextBlock
---@field public ChildD UTextBlock @Never added to Panel by the fixture, so a test can insert it or put it in place of a child.
---@field public Wrapper UHorizontalBox @A fresh panel without a parent for every ResetPanel, to wrap a child of Panel with.
UTempTest_LuaFramework_Fixture = {}

---A C++ function whose world context Lua must not pass. Answers the path of the object it received
---and doubles Value into an out parameter, so a shifted argument shows up as a wrong number.
---@param Value integer
---@return string
---@return integer Doubled
function UTempTest_LuaFramework_Fixture.DescribeWorldContext(Value) end

---@return UTempTest_LuaFramework_Fixture
function UTempTest_LuaFramework_Fixture.GetCurrent() end

---@param InResult string
function UTempTest_LuaFramework_Fixture:SetResult(InResult) end

