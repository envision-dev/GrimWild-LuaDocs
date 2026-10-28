---@meta
---GameInstance: high-level manager object for an instance of the running game.
---Spawned at game creation and not destroyed until game instance is shut down.
---Running as a standalone game, there will be one of these.
---Running in PIE (play-in-editor) will generate one of these per PIE instance.
---@class UGameInstance : UObject
---@field protected LocalPlayers TArray<ULocalPlayer> @List of locally participating players in this game instance
---@field protected OnlineSession UOnlineSession @Class to manage online services
---@field protected ReferencedObjects TArray<UObject> @List of objects that are being kept alive by this game instance. Stored as array for fast iteration, should not be modified every frame
---@field protected OnPawnControllerChangedDelegates MulticastDelegate|fun(Pawn: APawn, Controller: AController) @gets triggered shortly after a pawn's controller is set. Most of the time it signals that the Controller has changed but in edge cases (like during replication) it might end up broadcasting the same pawn-controller pair more than once
---@field public OnInputDeviceConnectionChange MulticastDelegate|fun(NewConnectionState: EInputDeviceConnectionState|integer, PlatformUserId: FPlatformUserId, InputDeviceId: FInputDeviceId) @Callback for when an input device connection state has changed (a new gamepad was connected or disconnected)
---@field public OnUserInputDevicePairingChange MulticastDelegate|fun(InputDeviceId: FInputDeviceId, NewUserPlatformId: FPlatformUserId, OldUserPlatformId: FPlatformUserId) @Callback when an input device has changed pairings (the owning platform user has changed for that device)
UGameInstance = {}

---Debug console command to create a player.
---@param ControllerId integer @- The controller ID the player should accept input from.
function UGameInstance:DebugCreatePlayer(ControllerId) end

---Debug console command to remove the player with a given controller ID.
---@param ControllerId integer @- The controller ID to search for.
function UGameInstance:DebugRemovePlayer(ControllerId) end

---Opportunity for blueprints to handle network errors.
---@param FailureType ENetworkFailure|integer
---@param bIsServer boolean
function UGameInstance:HandleNetworkError(FailureType, bIsServer) end

---Opportunity for blueprints to handle travel errors.
---@param FailureType ETravelFailure|integer
function UGameInstance:HandleTravelError(FailureType) end

---Opportunity for blueprints to handle the game instance being initialized.
function UGameInstance:ReceiveInit() end

---Opportunity for blueprints to handle the game instance being shutdown.
function UGameInstance:ReceiveShutdown() end

