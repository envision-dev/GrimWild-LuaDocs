---@meta
---Base class for creating game asset subclasses. GAssetManager operates on UGAssetBase.
---@class UGAssetBase : UPrimaryDataAsset, UObjectScriptRoot, UObjectMapHolder, UDebugInterface
---@field public VisibleName FEText
---@field public Description FEText
---@field public State FDynamicState
---@field public TemplateClass TSubclassOf<UWorldObject> @Inherited assets: leave null to use Parent Template as our Native Template; Define something, and instead of copying we'll create our own Native Template. TLDR: Inherited + TemplateClass == Parent.TemplateClass: copy template from Parent Template Inherited + TemplateClass != Parent.TemplateClass: create new template with our own class
---@field public TemplateScripts TArray<string> @Read once, when the native template is created, so a change made after the template has loaded has no effect.
---@field public AssetScripts TArray<string> @Read once, when the asset's script instances are created before PostDataLoad, so a change made later, OnEditAllowed included, has no effect.
---@field public OnPostDataLoad MulticastDelegate|fun() @Fires when the asset's data and every mod modification file are applied, before other code may edit the asset in OnEditAllowed.
---@field public OnLoadComplete MulticastDelegate|fun() @Fires when the basic asset info (not the Template object) has been loaded.
---@field public OnPreUnload MulticastDelegate|fun() @Fires before unloading the whole asset.
---@field public OnTemplatePreUnload MulticastDelegate|fun() @Fires before unloading the template object. Also fires when unloading the whole asset, since the template is unloaded too.
---@field protected TemplateObjects TMap<integer, TWeakObjectPtr<UWorldObject>>
---@field protected TopLevelObjects TMap<integer, UWorldObject>
---@field public TemplateDataPtr TSoftObjectPtr<UTemplateDataContainer> @Soft reference to the template byte container for this asset. For VAssets: stays empty (raw file path is used instead). For UAssets: populated by editor tooling during the save process.
UGAssetBase = {}

---Creates a copy of the given template and places it into this asset's world.
---To start copy object lifecycle you must attach it to another template object.
---@param TemplateToCopy UWorldObject
---@return UWorldObject
function UGAssetBase:CreateTemplateCopy(TemplateToCopy) end

---@return UWorldObject
function UGAssetBase:GetTemplate() end

---Gets the loaded Template object. Use IsTemplateLoaded()
---@return UWorldObject
function UGAssetBase:GetTemplate_Mutable() end

---@return boolean
function UGAssetBase:IsTemplateLoaded() end

---Authoritative source is FGInfoBase format; duplicating it on the asset risks the two going out of sync after format changes mid-session.
---@return boolean
function UGAssetBase:IsUAsset() end

---Overridable from Object Scripts: function This.LoadComplete() end
function UGAssetBase:LoadComplete() end

---The asset's data and every mod modification file are applied. The asset prepares itself here; other code may still edit it afterwards in OnEditAllowed, so data derived from the final state belongs in LoadComplete.
---Overridable from Object Scripts: function This.PostDataLoad() end
function UGAssetBase:PostDataLoad() end

---Overridable from Object Scripts: function This.PreUnload() end
function UGAssetBase:PreUnload() end

---The script instance of this object whose require path is Path, or nil when the object has no such script. A function read from it runs as that instance: what it subscribes or schedules ends with that instance. Fields read and written through it are the instance's own. Once the object is destroyed, any use of it raises an error. It does not keep the object alive.
---@param Path string @The require path of the script, in any letter case.
---@return table|nil
function UGAssetBase:GetScript(Path) end

---The functions of UGAssetBase that an object script can override; its Super holds them.
---@class UGAssetBase__Hooks
local UGAssetBase__Hooks = {}

---Executes some portion of the ubergraph.
---Overridable from Object Scripts: function This.ExecuteUbergraph(EntryPoint) end
---@param EntryPoint integer @The entry point to start code execution at.
function UGAssetBase__Hooks.ExecuteUbergraph(EntryPoint) end

---Overridable from Object Scripts: function This.LoadComplete() end
function UGAssetBase__Hooks.LoadComplete() end

---The asset's data and every mod modification file are applied. The asset prepares itself here; other code may still edit it afterwards in OnEditAllowed, so data derived from the final state belongs in LoadComplete.
---Overridable from Object Scripts: function This.PostDataLoad() end
function UGAssetBase__Hooks.PostDataLoad() end

---Overridable from Object Scripts: function This.PreUnload() end
function UGAssetBase__Hooks.PreUnload() end

