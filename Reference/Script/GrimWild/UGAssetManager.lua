---@meta
---Notes:
---Works on every UGAssetBase subclass
---VAssets cannot add new Asset Types. So in order for VAssets to work properly, we should have at least one UAsset of the same type
---@class UGAssetManager : UAssetManager, UDebugInterface
UGAssetManager = {}

---@param InId FPrimaryAssetId
---@param InFilename string
---@param InParentId FPrimaryAssetId
function UGAssetManager.Test_AddVAsset(InId, InFilename, InParentId) end

