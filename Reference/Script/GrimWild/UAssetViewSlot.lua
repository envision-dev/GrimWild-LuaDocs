---@meta
---Widget that displays a single asset entry in the Asset View window.
---@class UAssetViewSlot : UGUserWidget
---@field protected AssetId FPrimaryAssetId
---@field protected Format EGAssetFormat
---@field protected LoadStatus EGLoadStatus
---@field protected VAssetMainFilePath string
UAssetViewSlot = {}

---@param InAssetId FPrimaryAssetId
---@param InFormat EGAssetFormat
---@param InLoadStatus EGLoadStatus
---@param InVAssetMainFilePath? string @[default: ""]
function UAssetViewSlot:Init(InAssetId, InFormat, InLoadStatus, InVAssetMainFilePath) end

---Overridable from Object Scripts: function This.PostInit() end
function UAssetViewSlot:PostInit() end

---The functions of UAssetViewSlot that an object script can override; its Super holds them.
---@class UAssetViewSlot__Hooks : UGUserWidget__Hooks
local UAssetViewSlot__Hooks = {}

---Overridable from Object Scripts: function This.PostInit() end
function UAssetViewSlot__Hooks.PostInit() end

