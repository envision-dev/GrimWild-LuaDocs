---@meta
---@class UGGameInstance : UGameInstance
---@field public OnEnterWorld MulticastDelegate|fun(WorldType: EGameWorldType) @When the player enters the Gameplay map or the Main Menu, once its HUD exists, after OnEnterWorld of every loaded module. The counterpart of the module hook for code that is not a module, such as a Plain Script.
---@field public OnPreLeaveWorld MulticastDelegate|fun(WorldType: EGameWorldType) @When the player is about to leave the world, while its objects and its HUD still exist, before OnPreLeaveWorld of every loaded module. Not broadcast once the session is shutting down, as the module hooks are not.
UGGameInstance = {}

---@return UHUDBase
function UGGameInstance:GetHUDBase() end

