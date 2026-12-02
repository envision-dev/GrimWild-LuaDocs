---@meta
---Pins object scripts on world objects: the WorldObjectScript declaration, one instance per object with its own This,
---the chain built from the asset's scripts and the object's own, Super, the dispatch of hooks from C++ and Lua, the
---lifetime of instances and of what they subscribe or schedule, and GameTick in scripts.
---Every expectation here is the designed behaviour, so a failing test means the implementation is wrong rather than
---the test.
---@class UTempTest_ObjectScripts : UTestSuiteBase
---@field private Broadcaster UTempTest_ObjectScripts_Broadcaster
---@field private CreatedObjects TArray<UWorldObject> @World instances the suite created, destroyed by the teardown.
---@field private TemplateCopies TArray<UWorldObject> @Template copies are attached to nothing, so only this keeps them from a collection before their template unloads and releases their scripts.
---@field private CreatedWidgets TArray<UUserWidget>
UTempTest_ObjectScripts = {}

