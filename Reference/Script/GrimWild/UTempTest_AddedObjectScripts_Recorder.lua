---@meta
---@class UTempTest_AddedObjectScripts_Recorder : UObject
---@field public EarlyWidget UTempTest_AddedObjectScripts_Widget
UTempTest_AddedObjectScripts_Recorder = {}

---@param Entry string
function UTempTest_AddedObjectScripts_Recorder:Record(Entry) end

---@param Script string
---@param Asset UObject
function UTempTest_AddedObjectScripts_Recorder:RecordAsset(Script, Asset) end

