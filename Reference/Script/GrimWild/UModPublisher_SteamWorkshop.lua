---@meta
---Publishes the mod built from a project to the Steam Workshop. Never builds: what is uploaded is the built mod as
---it is on disk. Shows UModPublishWindow_SteamWorkshop, checks the target item, asks before anything a player could
---regret, then uploads through UModUploader_SteamWorkshop.
---Created via NewObject in the transient package, configured via its UPROPERTY fields, then TryPublish() is called once.
---Stays rooted while Steam works on one of its calls, since Steam's callback would otherwise reach a destroyed object.
---@class UModPublisher_SteamWorkshop : UObject
---@field public ProjectDiskPath string @Required: absolute path to a project folder (under ModProjects/).
---@field public OwningHUD TWeakObjectPtr<UHUDBase> @Required: the HUD that owns the publish window and the confirmation windows.
---@field public DialogOwner TWeakObjectPtr<UWidget> @Required: the publish window opens directly above the window this widget belongs to.
---@field public OnCompleted MulticastDelegate|fun(bSuccess: boolean) @Fired once, when the publish window closes.
---@field private ProjectMod UMod
---@field private BuiltMod UMod
---@field private Window TWeakObjectPtr<UModPublishWindow_SteamWorkshop> @The HUD keeps it alive while it is shown.
---@field private Uploader UModUploader_SteamWorkshop
UModPublisher_SteamWorkshop = {}

function UModPublisher_SteamWorkshop:OnConfirmationCancelled() end

---@param Url string
---@param FileId string
function UModPublisher_SteamWorkshop:OnLegalAgreementRequired(Url, FileId) end

function UModPublisher_SteamWorkshop:OnModIdChangeConfirmed() end

function UModPublisher_SteamWorkshop:OnNotOwnedConfirmed() end

function UModPublisher_SteamWorkshop:OnOutdatedConfirmed() end

---@param bSuccess boolean
---@param ResultCode integer
---@param FileId string
function UModPublisher_SteamWorkshop:OnUploadCompleted(bSuccess, ResultCode, FileId) end

---@param Status EWorkshopUploadStatus
---@param BytesProcessed integer
---@param BytesTotal integer
function UModPublisher_SteamWorkshop:OnUploadProgress(Status, BytesProcessed, BytesTotal) end

function UModPublisher_SteamWorkshop:TryPublish() end

