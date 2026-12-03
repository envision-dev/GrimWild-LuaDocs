---@meta
---@class UAssetRegistryHelpers : UObject
UAssetRegistryHelpers = {}

---Creates asset data from a UObject.
---@param InAsset UObject @The asset to create asset data for
---@param bAllowBlueprintClass? boolean @[default: false] By default trying to create asset data for a blueprint class will create one for the UBlueprint instead
---@return FAssetData
function UAssetRegistryHelpers.CreateAssetData(InAsset, bAllowBlueprintClass) end

---Returns the first native class of the asset type that can be found.  Normally this is just the FAssetData::GetClass(),
---however if the class is a blueprint generated class it may not be loaded.  In which case GetAncestorClassNames will
---be used to find the first native super class.  This can be slow if temporary caching mode is not on.
---@param AssetData FAssetData
---@return TSubclassOf<UObject>
function UAssetRegistryHelpers.FindAssetNativeClass(AssetData) end

---Returns the asset UObject if it is loaded or loads the asset if it is unloaded then returns the result
---@param InAssetData FAssetData
---@return UObject
function UAssetRegistryHelpers.GetAsset(InAssetData) end

---@return UAssetRegistry
function UAssetRegistryHelpers.GetAssetRegistry() end

---Gets asset data for all blueprint assets that match the filter. ClassPaths in the filter specify the blueprint's parent class.
---@param InFilter FARFilter
---@param OutAssetData TArray<FAssetData> @[out, modified in place]
function UAssetRegistryHelpers.GetBlueprintAssets(InFilter, OutAssetData) end

---@param InAssetData FAssetData
---@return TSubclassOf<UObject>
function UAssetRegistryHelpers.GetClass(InAssetData) end

---Returns the name for the asset in the form: Class'ObjectPath'
---@param InAssetData FAssetData
---@return string
function UAssetRegistryHelpers.GetExportTextName(InAssetData) end

---Returns the full name for the asset in the form: Class ObjectPath
---@param InAssetData FAssetData
---@return string
function UAssetRegistryHelpers.GetFullName(InAssetData) end

---Gets the value associated with the given tag as a string
---@param InAssetData FAssetData
---@param InTagName string
---@return boolean
---@return string OutTagValue
function UAssetRegistryHelpers.GetTagValue(InAssetData, InTagName) end

---Returns true if the asset is loaded
---@param InAssetData FAssetData
---@return boolean
function UAssetRegistryHelpers.IsAssetLoaded(InAssetData) end

---Returns true if the this asset is a redirector.
---@param InAssetData FAssetData
---@return boolean
function UAssetRegistryHelpers.IsRedirector(InAssetData) end

---Returns true if this is the primary asset in a package, true for maps and assets but false for secondary objects like class redirectors
---@param InAssetData FAssetData
---@return boolean
function UAssetRegistryHelpers.IsUAsset(InAssetData) end

---Checks to see if this AssetData refers to an asset or is NULL
---@param InAssetData FAssetData
---@return boolean
function UAssetRegistryHelpers.IsValid(InAssetData) end

---Populates the FARFilters tags and values map with the passed in tags and values
---@param InFilter FARFilter
---@param InTagsAndValues TArray<FTagAndValue>
---@return FARFilter
function UAssetRegistryHelpers.SetFilterTagsAndValues(InFilter, InTagsAndValues) end

---Convert to a SoftObjectPath for loading
---@param InAssetData FAssetData
---@return FSoftObjectPath
function UAssetRegistryHelpers.ToSoftObjectPath(InAssetData) end

