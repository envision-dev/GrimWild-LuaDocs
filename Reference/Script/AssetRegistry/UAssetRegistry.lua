---@meta
---@class UAssetRegistry : UInterface
UAssetRegistry = {}

---Gets asset data for all assets in the registry.
---This method may be slow, use a filter if possible to avoid iterating over the entire registry.
---@param OutAssetData TArray<FAssetData> @[out, modified in place] the list of assets in this path
---@param bIncludeOnlyOnDiskAssets? boolean @[default: false]
---@return boolean
function UAssetRegistry:GetAllAssets(OutAssetData, bIncludeOnlyOnDiskAssets) end

---Gets a list of all paths that are currently cached
---@param OutPathList TArray<string> @[out, modified in place]
function UAssetRegistry:GetAllCachedPaths(OutPathList) end

---Returns true if the specified ClassName's ancestors could be found. If so, OutAncestorClassNames is a list of all its ancestors. This can be slow if temporary caching mode is not on
---@param ClassPathName FTopLevelAssetPath
---@param OutAncestorClassNames TArray<FTopLevelAssetPath> @[out, modified in place]
---@return boolean
function UAssetRegistry:GetAncestorClassNames(ClassPathName, OutAncestorClassNames) end

---@param ObjectPath string
---@param bIncludeOnlyOnDiskAssets? boolean @[default: false]
---@return FAssetData
function UAssetRegistry:GetAssetByObjectPath(ObjectPath, bIncludeOnlyOnDiskAssets) end

---Gets asset data for all assets that match the filter.
---Assets returned must satisfy every filter component if there is at least one element in the component's array.
---Assets will satisfy a component if they match any of the elements in it.
---@param Filter FARFilter @filter to apply to the assets in the AssetRegistry
---@param OutAssetData TArray<FAssetData> @[out, modified in place] the list of assets in this path
---@param bSkipARFilteredAssets? boolean @[default: true] If true, skips Objects that return true for IsAsset but are not assets in the current platform.
---@return boolean
function UAssetRegistry:GetAssets(Filter, OutAssetData, bSkipARFilteredAssets) end

---Gets asset data for all assets with the supplied class
---@param ClassPathName FTopLevelAssetPath @the full path of the class name of the assets requested, in a TopLevelAssetPath structure.
---@param OutAssetData TArray<FAssetData> @[out, modified in place] the list of assets in this path
---@param bSearchSubClasses? boolean @[default: false] if true, all subclasses of the passed in class will be searched as well
---@return boolean
function UAssetRegistry:GetAssetsByClass(ClassPathName, OutAssetData, bSearchSubClasses) end

---Gets asset data for the assets in the package with the specified package name
---@param PackageName string @the package name for the requested assets (eg, /Game/MyFolder/MyAsset)
---@param OutAssetData TArray<FAssetData> @[out, modified in place] the list of assets in this path
---@param bIncludeOnlyOnDiskAssets? boolean @[default: false]
---@param bSkipARFilteredAssets? boolean @[default: true] If true, skips Objects that return true for IsAsset but are not assets in the current platform.
---@return boolean
function UAssetRegistry:GetAssetsByPackageName(PackageName, OutAssetData, bIncludeOnlyOnDiskAssets, bSkipARFilteredAssets) end

---Gets asset data for all assets in the supplied folder path
---@param PackagePath string @the path to query asset data in (eg, /Game/MyFolder)
---@param OutAssetData TArray<FAssetData> @[out, modified in place] the list of assets in this path
---@param bRecursive? boolean @[default: false] if true, all supplied paths will be searched recursively
---@param bIncludeOnlyOnDiskAssets? boolean @[default: false]
---@return boolean
function UAssetRegistry:GetAssetsByPath(PackagePath, OutAssetData, bRecursive, bIncludeOnlyOnDiskAssets) end

---Gets asset data for all assets in any of the supplied folder paths
---@param PackagePaths TArray<string> @the paths to query asset data in (eg, /Game/MyFolder)
---@param OutAssetData TArray<FAssetData> @[out, modified in place] the list of assets in this path
---@param bRecursive? boolean @[default: false] if true, all supplied paths will be searched recursively
---@param bIncludeOnlyOnDiskAssets? boolean @[default: false]
---@return boolean
function UAssetRegistry:GetAssetsByPaths(PackagePaths, OutAssetData, bRecursive, bIncludeOnlyOnDiskAssets) end

---Returns the names of all classes derived by the supplied class names, excluding any classes matching the excluded class names. This can be slow if temporary caching mode is not on
---@param ClassNames TArray<FTopLevelAssetPath>
---@param ExcludedClassNames TSet<FTopLevelAssetPath>
---@param OutDerivedClassNames TSet<FTopLevelAssetPath> @[out, modified in place]
function UAssetRegistry:GetDerivedClassNames(ClassNames, ExcludedClassNames, OutDerivedClassNames) end

---Gets a list of all paths that are currently cached below the passed-in base path
---@param InBasePath string
---@param OutPathList TArray<string> @[out, modified in place]
---@param bInRecurse boolean
function UAssetRegistry:GetSubPaths(InBasePath, OutPathList, bInRecurse) end

---Does the given path contain assets, optionally also testing sub-paths?
---@param PackagePath string @the path to query asset data in (eg, /Game/MyFolder)
---@param bRecursive? boolean @[default: false] if true, the supplied path will be tested recursively
---@return boolean
function UAssetRegistry:HasAssets(PackagePath, bRecursive) end

---Returns true if the asset registry is currently loading files and does not yet know about all assets
---@return boolean
function UAssetRegistry:IsLoadingAssets() end

---Whether SearchAllAssets has been called, or was auto-called at startup. When async (editor or cooking), if SearchAllAssets has ever been called,
---any newly-mounted directory will be automatically searched.
---@return boolean
function UAssetRegistry:IsSearchAllAssets() end

---Whether searching is done async (and was started at startup), or synchronously and on-demand, requiring ScanPathsSynchronous or SearchAllAssets.
---@return boolean
function UAssetRegistry:IsSearchAsync() end

---Gets the asset data for the specified object path
---@param ObjectPath FSoftObjectPath @the path of the object to be looked up
---@param bIncludeOnlyOnDiskAssets? boolean @[default: false] if true, in-memory objects will be ignored. The call will be faster.
---@param bSkipARFilteredAssets? boolean @[default: true] If true, skips Objects that return true for IsAsset but are not assets in the current platform.
---@return FAssetData
function UAssetRegistry:K2_GetAssetByObjectPath(ObjectPath, bIncludeOnlyOnDiskAssets, bSkipARFilteredAssets) end

---Gets a list of paths to objects that are referenced by the supplied package. (On disk references ONLY)
---@param PackageName string @the name of the package for which to gather dependencies (eg, /Game/MyFolder/MyAsset)
---@param DependencyOptions FAssetRegistryDependencyOptions @which kinds of dependencies to include in the output list
---@param OutDependencies TArray<string> @[out, modified in place] a list of packages that are referenced by the package whose path is PackageName
---@return boolean
function UAssetRegistry:K2_GetDependencies(PackageName, DependencyOptions, OutDependencies) end

---Gets a list of packages that reference the supplied package. (On disk references ONLY)
---@param PackageName string @the name of the package for which to gather dependencies (eg, /Game/MyFolder/MyAsset)
---@param ReferenceOptions FAssetRegistryDependencyOptions @which kinds of references to include in the output list
---@param OutReferencers TArray<string> @[out, modified in place] a list of packages that reference the package whose path is PackageName
---@return boolean
function UAssetRegistry:K2_GetReferencers(PackageName, ReferenceOptions, OutReferencers) end

---If assets are currently being asynchronously scanned in the specified path, this will cause them to be scanned before other assets.
---@param PathToPrioritize string
function UAssetRegistry:PrioritizeSearchPath(PathToPrioritize) end

---Trims items out of the asset data list that do not pass the supplied filter
---@param AssetDataList TArray<FAssetData> @[out, modified in place]
---@param Filter FARFilter
function UAssetRegistry:RunAssetsThroughFilter(AssetDataList, Filter) end

---Scan the specified individual files right now and populate the asset registry. If bForceRescan is true, the paths will be scanned again, even if they were previously scanned
---@param InFilePaths TArray<string>
---@param bForceRescan? boolean @[default: false]
function UAssetRegistry:ScanFilesSynchronous(InFilePaths, bForceRescan) end

---Forces a rescan of specific filenames, call this when you need to refresh from disk
---@param InFilePaths TArray<string>
function UAssetRegistry:ScanModifiedAssetFiles(InFilePaths) end

---Scan the supplied paths recursively right now and populate the asset registry. If bForceRescan is true, the paths will be scanned again, even if they were previously scanned
---@param InPaths TArray<string>
---@param bForceRescan? boolean @[default: false]
---@param bIgnoreDenyListScanFilters? boolean @[default: false]
function UAssetRegistry:ScanPathsSynchronous(InPaths, bForceRescan, bIgnoreDenyListScanFilters) end

---Look for all assets on disk (can be async or synchronous)
---@param bSynchronousSearch boolean
function UAssetRegistry:SearchAllAssets(bSynchronousSearch) end

---Trims items out of the asset data list that pass the supplied filter
---@param AssetDataList TArray<FAssetData> @[out, modified in place]
---@param Filter FARFilter
function UAssetRegistry:UseFilterToExcludeAssets(AssetDataList, Filter) end

---Wait for scan to be complete. If called during editor startup before OnPostEngineInit, and there are any assets that use classes in
---not-yet-loaded plugin modules, WaitForCompletion will return silently with those assets still ungathered.
function UAssetRegistry:WaitForCompletion() end

---Wait for the scan of a specific package to be complete
---@param PackageName string
function UAssetRegistry:WaitForPackage(PackageName) end

