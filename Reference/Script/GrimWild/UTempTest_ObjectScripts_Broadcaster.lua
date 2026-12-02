---@meta
---Channel the fixture scripts report to and subscribe on, outside any world object.
---@class UTempTest_ObjectScripts_Broadcaster : UObject
---@field public OnSignal MulticastDelegate|fun()
UTempTest_ObjectScripts_Broadcaster = {}

---@param Entry string
function UTempTest_ObjectScripts_Broadcaster:Record(Entry) end

---@param AssetId FPrimaryAssetId
---@param MutableObject UObject
function UTempTest_ObjectScripts_Broadcaster:RecordEditAllowed(AssetId, MutableObject) end

