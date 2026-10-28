---@meta
---Packages a mod project into a mod under Mods/: only the shippable contents are copied, so the result is what
---gets shared and uploaded.
---Created via NewObject, configured via its UPROPERTY fields, then TryPackage() is called once.
---@class UModPackager : UObject
---@field public ProjectDiskPath string @Required: absolute path to a project folder (under ModProjects/).
---@field public OwningHUD UHUDBase @Required: the HUD that owns confirmation windows shown by this operation.
---@field public OnCompleted MulticastDelegate|fun(bSuccess: boolean, ResultPath: string)
UModPackager = {}

function UModPackager:OnConfirmationCancelled() end

function UModPackager:OnOverwriteConfirmed() end

function UModPackager:TryPackage() end

