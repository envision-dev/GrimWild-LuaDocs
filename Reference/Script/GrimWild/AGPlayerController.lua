---@meta
---Player controller used in the Gameplay map
---@class AGPlayerController : AGPlayerControllerBase
---@field protected GameHUDClass TSoftClassPtr<UGameHUD>
---@field protected GameHUD UGameHUD
---@field public LuaSingleCastDelegateTest Delegate|fun(bSuccess: boolean)
AGPlayerController = {}

function AGPlayerController:CustomFunction() end

---@return UGameHUD
function AGPlayerController:GetGameHUD() end

---TODO TEMP TESTS
---@param AssetId FPrimaryAssetId
---@param ModificationFilename string
---@return boolean
function AGPlayerController:Test_AddModification(AssetId, ModificationFilename) end

---@param Key string
---@param Value string
function AGPlayerController:Test_AddTranslation(Key, Value) end

---@param InObject UWorldObject
---@param NewArchetype UWorldObject
function AGPlayerController:Test_ChangeObjectArchetype(InObject, NewArchetype) end

function AGPlayerController:Test_DestroyAllSprites() end

---@param InStyle FColorStyle
---@param Filename string
function AGPlayerController:Test_ExportColorPalette(InStyle, Filename) end

---@param Asset UGAssetBase
---@param Filename string
function AGPlayerController:Test_ExportVAsset(Asset, Filename) end

---@param AssetId FPrimaryAssetId
---@param MainFilePath string
---@return UWorldObject
function AGPlayerController:Test_GetTemplate(AssetId, MainFilePath) end

---@param Filename string
function AGPlayerController:Test_ImportColorPalette(Filename) end

function AGPlayerController:TryExecuteLuaSingleCastDelegateTest() end

