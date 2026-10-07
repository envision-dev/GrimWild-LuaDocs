---@meta
---Static class with useful gameplay utility functions that can be called from both Blueprint and C++
---@class UGameplayStatics : UBlueprintFunctionLibrary
UGameplayStatics = {}

---If accessibility is enabled, have the platform announce a string to the player.
---These announcements can be interrupted by system accessibiliity announcements or other accessibility announcement requests.
---This should be used judiciously as flooding a player with announcements can be overrwhelming and confusing.
---Try to make announcements concise and clear.
---NOTE: Currently only supported on Win10, Mac, iOS
---@param AnnouncementString string
function UGameplayStatics.AnnounceAccessibleString(AnnouncementString) end

---Determines if any audio listeners are within range of the specified location
---@param WorldContextObject UObject
---@param Location FVector @The location from which test if a listener is in range
---@param MaximumRange number @The distance away from Location to test if any listener is within
---@return boolean
function UGameplayStatics.AreAnyListenersWithinRange(WorldContextObject, Location, MaximumRange) end

---Returns whether or not subtitles are currently enabled.
---@return boolean
function UGameplayStatics.AreSubtitlesEnabled() end

---Spawns an instance of an actor class, but does not automatically run its construction script.
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor>
---@param SpawnTransform FTransform
---@param CollisionHandlingOverride? ESpawnActorCollisionHandlingMethod @[default: Undefined]
---@param Owner? AActor @[default: None]
---@param TransformScaleMethod? ESpawnActorScaleMethod @[default: MultiplyWithRoot]
---@return AActor
function UGameplayStatics.BeginDeferredActorSpawnFromClass(WorldContextObject, ActorClass, SpawnTransform, CollisionHandlingOverride, Owner, TransformScaleMethod) end

---Cancels all currently queued streaming packages
function UGameplayStatics.CancelAsyncLoading() end

---Clear all sound mix modifiers from the audio system
---@param WorldContextObject UObject
function UGameplayStatics.ClearSoundMixModifiers(WorldContextObject) end

---Create a new local player for this game, for cases like local multiplayer.
---@param WorldContextObject UObject
---@param ControllerId? integer @[default: -1] The ID of the physical controller that the should control the newly created player. A value of -1 specifies to use the next available ID
---@param bSpawnPlayerController? boolean @[default: true] Whether a player controller should be spawned immediately for this player. If false a player controller will not be created automatically until transition to the next map.
---@return APlayerController
function UGameplayStatics.CreatePlayer(WorldContextObject, ControllerId, bSpawnPlayerController) end

---Create a new, empty SaveGame object to set data on and then pass to SaveGameToSlot.
---@param SaveGameClass TSubclassOf<USaveGame> @Class of SaveGame to create
---@return USaveGame
function UGameplayStatics.CreateSaveGameObject(SaveGameClass) end

---Deactivates a Reverb Effect that was applied outside of an Audio Volume
---@param WorldContextObject UObject
---@param TagName string @Tag associated with Reverb Effect to remove
function UGameplayStatics.DeactivateReverbEffect(WorldContextObject, TagName) end

---Delete a save game in a particular slot.
---@param SlotName string @Name of save game slot to delete.
---@param UserIndex integer @The platform user index that identifies the user doing the saving, ignored on some platforms.
---@return boolean
function UGameplayStatics.DeleteGameInSlot(SlotName, UserIndex) end

---Transforms the given 2D screen space coordinate into a 3D world-space point and direction.
---@param Player APlayerController @Deproject using this player's view.
---@param ScreenPosition FVector2D @2D screen space to deproject.
---@param WorldPosition FVector @[out, modified in place] (out) Corresponding 3D position in world space.
---@param WorldDirection FVector @[out, modified in place] (out) World space direction vector away from the camera at the given 2d point.
---@return boolean
function UGameplayStatics.DeprojectScreenToWorld(Player, ScreenPosition, WorldPosition, WorldDirection) end

---See if a save game exists with the specified name.
---@param SlotName string @Name of save game slot.
---@param UserIndex integer @The platform user index that identifies the user doing the saving, ignored on some platforms.
---@return boolean
function UGameplayStatics.DoesSaveGameExist(SlotName, UserIndex) end

---Toggle live DVR streaming.
---@param Enable boolean @If true enable streaming, otherwise disable.
function UGameplayStatics.EnableLiveStreaming(Enable) end

---Try and find the UV for a collision impact. Note this ONLY works if 'Support UV From Hit Results' is enabled in Physics Settings.
---@param Hit FHitResult
---@param UVChannel integer
---@param UV FVector2D @[out, modified in place]
---@return boolean
function UGameplayStatics.FindCollisionUV(Hit, UVChannel, UV) end

---Returns an Actor nearest to Origin from ActorsToCheck array.
---@param Origin FVector @World Location from which the distance is measured.
---@param ActorsToCheck TArray<AActor> @Array of Actors to examine and return Actor nearest to Origin.
---@return AActor
---@return number Distance @Distance from Origin to the returned Actor.
function UGameplayStatics.FindNearestActor(Origin, ActorsToCheck) end

---'Finish' spawning an actor.  This will run the construction script.
---@param Actor AActor
---@param SpawnTransform FTransform
---@param TransformScaleMethod? ESpawnActorScaleMethod @[default: MultiplyWithRoot]
---@return AActor
function UGameplayStatics.FinishSpawningActor(Actor, SpawnTransform, TransformScaleMethod) end

---Flushes level streaming in blocking fashion and returns when all sub-levels are loaded / visible / hidden
---@param WorldContextObject UObject
function UGameplayStatics.FlushLevelStreaming(WorldContextObject) end

---Returns time in seconds since the application was started. Unlike the other time functions this is accurate to the exact time this function is called instead of set once per frame.
---@return integer Seconds
---@return number PartialSeconds
function UGameplayStatics.GetAccurateRealTime() end

---Get currently active Audio Spatialization Plugin name
---@param WorldContextObject UObject
---@return string
function UGameplayStatics.GetActiveSpatialPluginName(WorldContextObject) end

---Find the average location (centroid) of an array of Actors
---@param Actors TArray<AActor>
---@return FVector
function UGameplayStatics.GetActorArrayAverageLocation(Actors) end

---Bind the bounds of an array of Actors
---@param Actors TArray<AActor>
---@param bOnlyCollidingComponents boolean
---@param Center FVector @[out, modified in place]
---@param BoxExtent FVector @[out, modified in place]
function UGameplayStatics.GetActorArrayBounds(Actors, bOnlyCollidingComponents, Center, BoxExtent) end

---Find the first Actor in the world of the specified class.
---This is a slow operation, use with caution e.g. do not use every frame.
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor> @Class of Actor to find. Must be specified or result will be empty.
---@return AActor
function UGameplayStatics.GetActorOfClass(WorldContextObject, ActorClass) end

---Find all Actors in the world of the specified class.
---This is a slow operation, use with caution e.g. do not use every frame.
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor> @Class of Actor to find. Must be specified or result array will be empty.
---@param OutActors TArray<AActor> @[out, modified in place] Output array of Actors of the specified class.
function UGameplayStatics.GetAllActorsOfClass(WorldContextObject, ActorClass, OutActors) end

---Find all Actors in the world of the specified class with the specified tag.
---This is a slow operation, use with caution e.g. do not use every frame.
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor> @Class of Actor to find. Must be specified or result array will be empty.
---@param Tag string @Tag to find. Must be specified or result array will be empty.
---@param OutActors TArray<AActor> @[out, modified in place] Output array of Actors of the specified tag.
function UGameplayStatics.GetAllActorsOfClassWithTag(WorldContextObject, ActorClass, Tag, OutActors) end

---Find all Actors in the world with the specified interface.
---This is a slow operation, use with caution e.g. do not use every frame.
---@param WorldContextObject UObject
---@param Interface TSubclassOf<UInterface> @Interface to find. Must be specified or result array will be empty.
---@param OutActors TArray<AActor> @[out, modified in place] Output array of Actors of the specified interface.
function UGameplayStatics.GetAllActorsWithInterface(WorldContextObject, Interface, OutActors) end

---Find all Actors in the world with the specified tag.
---This is a slow operation, use with caution e.g. do not use every frame.
---@param WorldContextObject UObject
---@param Tag string @Tag to find. Must be specified or result array will be empty.
---@param OutActors TArray<AActor> @[out, modified in place] Output array of Actors of the specified tag.
function UGameplayStatics.GetAllActorsWithTag(WorldContextObject, Tag, OutActors) end

---Returns time in seconds since world was brought up for play, IS stopped when game pauses, NOT dilated/clamped.
---@param WorldContextObject UObject
---@return number
function UGameplayStatics.GetAudioTimeSeconds(WorldContextObject) end

---Get list of available Audio Spatialization Plugin names
---@param WorldContextObject UObject
---@return TArray<string>
function UGameplayStatics.GetAvailableSpatialPluginNames(WorldContextObject) end

---Finds and returns the position of the closest listener to the specified location
---@param WorldContextObject UObject
---@param Location FVector @The location from which we'd like to find the closest listener, in world space.
---@param MaximumRange number @The maximum distance away from Location that a listener can be.
---@param bAllowAttenuationOverride boolean @True for the adjusted listener position (if attenuation override is set), false for the raw listener position (for panning)
---@param ListenerPosition FVector @[out, modified in place] [Out] The position of the closest listener in world space, if found.
---@return boolean
function UGameplayStatics.GetClosestListenerLocation(WorldContextObject, Location, MaximumRange, bAllowAttenuationOverride, ListenerPosition) end

---Get the name of the currently-open level.
---@param WorldContextObject UObject
---@param bRemovePrefixString? boolean @[default: true] remove any streaming- or editor- added prefixes from the level name.
---@return string
function UGameplayStatics.GetCurrentLevelName(WorldContextObject, bRemovePrefixString) end

---Returns the world rendering state
---@param WorldContextObject UObject
---@return boolean
function UGameplayStatics.GetEnableWorldRendering(WorldContextObject) end

---Returns the game instance object
---@param WorldContextObject UObject
---@return UGameInstance
function UGameplayStatics.GetGameInstance(WorldContextObject) end

---Returns the current GameModeBase or Null if it can't be retrieved, such as on the client
---@param WorldContextObject UObject
---@return AGameModeBase
function UGameplayStatics.GetGameMode(WorldContextObject) end

---Returns the current GameStateBase or Null if it can't be retrieved
---@param WorldContextObject UObject
---@return AGameStateBase
function UGameplayStatics.GetGameState(WorldContextObject) end

---Gets the current global time dilation.
---@param WorldContextObject UObject
---@return number
function UGameplayStatics.GetGlobalTimeDilation(WorldContextObject) end

---Find an option in the options string and return it as an integer.
---@param Options string @The string containing the options.
---@param Key string @The key to find the value of in Options.
---@param DefaultValue integer
---@return integer
function UGameplayStatics.GetIntOption(Options, Key, DefaultValue) end

---Break up a key=value pair into its key and value.
---@param Pair string @The string containing a pair to split apart.
---@return string Key @(out) Key portion of Pair. If no = in string will be the same as Pair.
---@return string Value @(out) Value portion of Pair. If no = in string will be empty.
function UGameplayStatics.GetKeyValue(Pair) end

---Retrieves the max voice count currently used by the audio engine.
---@param WorldContextObject UObject
---@return integer
function UGameplayStatics.GetMaxAudioChannelCount(WorldContextObject) end

---Returns the number of fully initialized local players, this will be 0 on dedicated servers.
---Indexes up to this can be used as PlayerIndex parameters for the following functions, and you are guaranteed to get a local player controller.
---@param WorldContextObject UObject
---@return integer
function UGameplayStatics.GetNumLocalPlayerControllers(WorldContextObject) end

---Returns the total number of available player controllers, including remote players when called on a server.
---Indexes up to this can be used as PlayerIndex parameters for the following functions.
---@param WorldContextObject UObject
---@return integer
function UGameplayStatics.GetNumPlayerControllers(WorldContextObject) end

---Returns the number of active player states, there is one player state for every connected player even if they are a remote client.
---Indexes up to this can be use as PlayerStateIndex parameters for other functions.
---@param WorldContextObject UObject
---@return integer
function UGameplayStatics.GetNumPlayerStates(WorldContextObject) end

---Returns the class of a passed in Object, will always be valid if Object is not NULL
---@param Object UObject
---@return TSubclassOf<UObject>
function UGameplayStatics.GetObjectClass(Object) end

---Returns the string name of the current platform, to perform different behavior based on platform.
---(Platform names include Windows, Mac, Linux, IOS, Android, consoles, etc.).
---@return string
function UGameplayStatics.GetPlatformName() end

---Returns the pawn for the player controller at the specified player index, will return null if the pawn is not a character.
---This will not include characters of remote clients with no available player controller, you can iterate the PlayerStates list for that.
---@param WorldContextObject UObject
---@param PlayerIndex integer @Index in the player controller list, starting first with local players and then available remote ones
---@return ACharacter
function UGameplayStatics.GetPlayerCharacter(WorldContextObject, PlayerIndex) end

---Returns the player controller found while iterating through the local and available remote player controllers.
---On a network client, this will only include local players as remote player controllers are not available.
---The index will be consistent as long as no new players join or leave, but it will not be the same across different clients and servers.
---@param WorldContextObject UObject
---@param PlayerIndex integer @Index in the player controller list, starting first with local players and then available remote ones
---@return APlayerController
function UGameplayStatics.GetPlayerController(WorldContextObject, PlayerIndex) end

---Returns the player controller with the specified physical controller ID. This only works for local players.
---@param WorldContextObject UObject
---@param ControllerID integer @Physical controller ID, the same value returned from Get Player Controller ID
---@return APlayerController
function UGameplayStatics.GetPlayerControllerFromID(WorldContextObject, ControllerID) end

---Gets what physical controller ID a player is using. This only works for local player controllers.
---@param Player APlayerController @The player controller of the player to get the ID of
---@return integer
function UGameplayStatics.GetPlayerControllerID(Player) end

---Returns the pawn for the player controller at the specified player index.
---This will not include pawns of remote clients with no available player controller, you can use the player states list for that.
---@param WorldContextObject UObject
---@param PlayerIndex integer @Index in the player controller list, starting first with local players and then available remote ones
---@return APawn
function UGameplayStatics.GetPlayerPawn(WorldContextObject, PlayerIndex) end

---Returns the player state at the given index in the game state's PlayerArray.
---This will work on both the client and server and the index will be consistent.
---After initial replication, all clients and the server will have access to PlayerStates for all connected players.
---@param WorldContextObject UObject
---@param PlayerStateIndex integer @Index into the game state's PlayerArray
---@return APlayerState
function UGameplayStatics.GetPlayerState(WorldContextObject, PlayerStateIndex) end

---Returns time in seconds since world was brought up for play, does NOT stop when game pauses, NOT dilated/clamped
---@param WorldContextObject UObject
---@return number
function UGameplayStatics.GetRealTimeSeconds(WorldContextObject) end

---Returns time in seconds since world was brought up for play, adjusted by time dilation and IS stopped when game pauses
---@param WorldContextObject UObject
---@return number
function UGameplayStatics.GetTimeSeconds(WorldContextObject) end

---Returns time in seconds since world was brought up for play, adjusted by time dilation and IS NOT stopped when game pauses
---@param WorldContextObject UObject
---@return number
function UGameplayStatics.GetUnpausedTimeSeconds(WorldContextObject) end

---Returns the current viewport mouse capture mode
---@param WorldContextObject UObject
---@return EMouseCaptureMode
function UGameplayStatics.GetViewportMouseCaptureMode(WorldContextObject) end

---Returns the View Matrix, Projection Matrix and the View x Projection Matrix for a given view
---@param DesiredView FMinimalViewInfo @FMinimalViewInfo struct for a camera.
---@param ViewMatrix FMatrix @[out, modified in place] (out) Corresponding View Matrix
---@param ProjectionMatrix FMatrix @[out, modified in place] (out) Corresponding Projection Matrix
---@param ViewProjectionMatrix FMatrix @[out, modified in place] (out) Corresponding View x Projection Matrix
function UGameplayStatics.GetViewProjectionMatrix(DesiredView, ViewMatrix, ProjectionMatrix, ViewProjectionMatrix) end

---Returns the frame delta time in seconds, adjusted by time dilation.
---@param WorldContextObject UObject
---@return number
function UGameplayStatics.GetWorldDeltaSeconds(WorldContextObject) end

---Returns world origin current location.
---@param WorldContextObject UObject
---@return FIntVector
function UGameplayStatics.GetWorldOriginLocation(WorldContextObject) end

---Counts how many grass foliage instances overlap a given sphere.
---@param WorldContextObject UObject
---@param StaticMesh UStaticMesh
---@param CenterPosition FVector @The center position of the sphere.
---@param Radius number @The radius of the sphere.
---@return integer
function UGameplayStatics.GrassOverlappingSphereCount(WorldContextObject, StaticMesh, CenterPosition, Radius) end

---Checks the commandline to see if the desired option was specified on the commandline (e.g. -demobuild)
---@param OptionToCheck string
---@return boolean
function UGameplayStatics.HasLaunchOption(OptionToCheck) end

---Returns whether a key exists in an options string.
---@param Options string @The string containing the options.
---@param InKey string
---@return boolean
function UGameplayStatics.HasOption(Options, InKey) end

---Determines if any local player controller's camera is within range of the specified location.
---@param WorldContextObject UObject
---@param Location FVector @The location from which test range
---@param MaximumRange number @The distance away from Location to test range
---@return boolean
function UGameplayStatics.IsAnyLocalPlayerCameraWithinRange(WorldContextObject, Location, MaximumRange) end

---Returns the game's paused state
---@param WorldContextObject UObject
---@return boolean
function UGameplayStatics.IsGamePaused(WorldContextObject) end

---Returns the split screen state
---@param WorldContextObject UObject
---@return boolean
function UGameplayStatics.IsSplitscreenForceDisabled(WorldContextObject) end

---Load the contents from a given slot.
---@param SlotName string @Name of the save game slot to load from.
---@param UserIndex integer @The platform user index that identifies the user doing the saving, ignored on some platforms.
---@return USaveGame
function UGameplayStatics.LoadGameFromSlot(SlotName, UserIndex) end

---Stream the level (by Name); Calling again before it finishes has no effect
---@param WorldContextObject UObject
---@param LevelName string
---@param bMakeVisibleAfterLoad boolean
---@param bShouldBlockOnLoad boolean
function UGameplayStatics.LoadStreamLevel(WorldContextObject, LevelName, bMakeVisibleAfterLoad, bShouldBlockOnLoad) end

---Stream the level (by Object Reference); Calling again before it finishes has no effect
---@param WorldContextObject UObject
---@param Level TSoftObjectPtr<UWorld>
---@param bMakeVisibleAfterLoad boolean
---@param bShouldBlockOnLoad boolean
function UGameplayStatics.LoadStreamLevelBySoftObjectPtr(WorldContextObject, Level, bMakeVisibleAfterLoad, bShouldBlockOnLoad) end

---Returns whether or not the object passed in is of (or inherits from) the class type.
---@param Object UObject
---@param ObjectClass TSubclassOf<UObject>
---@return boolean
function UGameplayStatics.ObjectIsA(Object, ObjectClass) end

---Travel to another level
---@param WorldContextObject UObject
---@param LevelName string @the level to open
---@param bAbsolute? boolean @[default: true] if true options are reset, if false options are carried over from current level
---@param Options? string @[default: ""] a string of options to use for the travel URL
function UGameplayStatics.OpenLevel(WorldContextObject, LevelName, bAbsolute, Options) end

---Travel to another level
---@param WorldContextObject UObject
---@param Level TSoftObjectPtr<UWorld> @the level to open
---@param bAbsolute? boolean @[default: true] if true options are reset, if false options are carried over from current level
---@param Options? string @[default: ""] a string of options to use for the travel URL
function UGameplayStatics.OpenLevelBySoftObjectPtr(WorldContextObject, Level, bAbsolute, Options) end

---Find an option in the options string and return it.
---@param Options string @The string containing the options.
---@param Key string @The key to find the value of in Options.
---@return string
function UGameplayStatics.ParseOption(Options, Key) end

---Primes the sound, caching the first chunk of streamed audio.
---@param InSound USoundBase
function UGameplayStatics.PrimeSound(InSound) end

---Transforms the given 3D world-space point into a its 2D screen space coordinate.
---@param Player APlayerController @Project using this player's view.
---@param WorldPosition FVector @World position to project.
---@param ScreenPosition FVector2D @[out, modified in place] (out) Corresponding 2D position in screen space
---@param bPlayerViewportRelative? boolean @[default: false] Should this be relative to the player viewport subregion (useful when using player attached widgets in split screen)
---@return boolean
function UGameplayStatics.ProjectWorldToScreen(Player, WorldPosition, ScreenPosition, bPlayerViewportRelative) end

---Returns origin based position for local world location.
---@param WorldContextObject UObject
---@param WorldLocation FVector
---@return FVector
function UGameplayStatics.RebaseLocalOriginOntoZero(WorldContextObject, WorldLocation) end

---Returns local location for origin based position.
---@param WorldContextObject UObject
---@param WorldLocation FVector
---@return FVector
function UGameplayStatics.RebaseZeroOriginOntoLocal(WorldContextObject, WorldLocation) end

---Removes a local player from this game.
---@param Player APlayerController @The player controller of the player to be removed
---@param bDestroyPawn boolean @Whether the controlled pawn should be deleted as well
function UGameplayStatics.RemovePlayer(Player, bDestroyPawn) end

---Save the contents of the SaveGameObject to a platform-specific save slot/file.
---@param SaveGameObject USaveGame @Object that contains data about the save game that we want to write out
---@param SlotName string @Name of save game slot to save to.
---@param UserIndex integer @The platform user index that identifies the user doing the saving, ignored on some platforms.
---@return boolean
function UGameplayStatics.SaveGameToSlot(SaveGameObject, SlotName, UserIndex) end

---Get list of available Audio Spatialization Plugins
---@param WorldContextObject UObject
---@param InPluginName string
---@return boolean
function UGameplayStatics.SetActiveSpatialPluginByName(WorldContextObject, InPluginName) end

---Enabled rendering of the world
---@param WorldContextObject UObject
---@param bEnable boolean @Whether the world should be rendered or not
function UGameplayStatics.SetEnableWorldRendering(WorldContextObject, bEnable) end

---Enables split screen
---@param WorldContextObject UObject
---@param bDisable boolean @Whether the viewport should split screen between local players or not
function UGameplayStatics.SetForceDisableSplitscreen(WorldContextObject, bDisable) end

---Sets the game's paused state
---@param WorldContextObject UObject
---@param bPaused boolean @Whether the game should be paused or not
---@return boolean
function UGameplayStatics.SetGamePaused(WorldContextObject, bPaused) end

---Sets the global listener focus parameters, which will scale focus behavior of sounds based on their focus azimuth
---settings in their attenuation settings.
---Fire and Forget.
---Not Replicated.
---distance to sounds, values > 1.0 will increase perceived distance to in-focus sounds.
---perceived distance to sounds, values > 1.0 will increase perceived distance to in-focus sounds.
---the priority of in-focus sounds, values > 1.0 will increase the priority of in-focus sounds.
---reduce the priority of sounds out-of-focus sounds, values > 1.0 will increase the priority of
---out-of-focus sounds.
---@param WorldContextObject UObject
---@param FocusAzimuthScale? number @[default: 1.000000] - An angle scale value used to scale the azimuth angle that defines where sounds are in-focus.
---@param NonFocusAzimuthScale? number @[default: 1.000000] An angle scale value used to scale the azimuth angle that defines where sounds are out-of-focus.
---@param FocusDistanceScale? number @[default: 1.000000] - A distance scale value to use for sounds which are in-focus. Values < 1.0 will reduce perceived
---@param NonFocusDistanceScale? number @[default: 1.000000] - A distance scale value to use for sounds which are out-of-focus. Values < 1.0 will reduce
---@param FocusVolumeScale? number @[default: 1.000000] A volume attenuation value to use for sounds which are in-focus.
---@param NonFocusVolumeScale? number @[default: 1.000000] A volume attenuation value to use for sounds which are out-of-focus.
---@param FocusPriorityScale? number @[default: 1.000000] - A priority scale value (> 0.0) to use for sounds which are in-focus. Values < 1.0 will reduce
---@param NonFocusPriorityScale? number @[default: 1.000000] - A priority scale value (> 0.0) to use for sounds which are out-of-focus. Values < 1.0 will
function UGameplayStatics.SetGlobalListenerFocusParameters(WorldContextObject, FocusAzimuthScale, NonFocusAzimuthScale, FocusDistanceScale, NonFocusDistanceScale, FocusVolumeScale, NonFocusVolumeScale, FocusPriorityScale, NonFocusPriorityScale) end

---Sets a global pitch modulation scalar that will apply to all non-UI sounds
---Fire and Forget.
---Not Replicated.
---@param WorldContextObject UObject
---@param PitchModulation number @- A pitch modulation value to globally set.
---@param TimeSec number @- A time value to linearly interpolate the global modulation pitch over from it's current value.
function UGameplayStatics.SetGlobalPitchModulation(WorldContextObject, PitchModulation, TimeSec) end

---Sets the global time dilation.
---@param WorldContextObject UObject
---@param TimeDilation number @value to set the global time dilation to
function UGameplayStatics.SetGlobalTimeDilation(WorldContextObject, TimeDilation) end

---Sets the max number of voices (also known as "channels") dynamically by percentage. E.g. if you want to temporarily
---reduce voice count by 50%, use 0.50. Later, you can return to the original max voice count by using 1.0.
---@param WorldContextObject UObject
---@param MaxChannelCountScale number @The percentage of the original voice count to set the max number of voices to
function UGameplayStatics.SetMaxAudioChannelsScaled(WorldContextObject, MaxChannelCountScale) end

---Sets what physical controller ID a player should be using. This only works for local player controllers.
---@param Player APlayerController @The player controller of the player to change the controller ID of
---@param ControllerId integer @The controller ID to assign to this player
function UGameplayStatics.SetPlayerControllerID(Player, ControllerId) end

---Will set subtitles to be enabled or disabled.
---@param bEnabled boolean @will enable subtitle drawing if true, disable if false.
function UGameplayStatics.SetSubtitlesEnabled(bEnabled) end

---Sets the current viewport mouse capture mode
---@param WorldContextObject UObject
---@param MouseCaptureMode EMouseCaptureMode
function UGameplayStatics.SetViewportMouseCaptureMode(WorldContextObject, MouseCaptureMode) end

---Requests a new location for a world origin.
---@param WorldContextObject UObject
---@param NewLocation FIntVector
function UGameplayStatics.SetWorldOriginLocation(WorldContextObject, NewLocation) end

------ Create Object
---@param ObjectClass TSubclassOf<UObject>
---@param Outer UObject
---@return UObject
function UGameplayStatics.SpawnObject(ObjectClass, Outer) end

---Returns the launch velocity needed for a projectile at rest at StartPos to land on EndPos.
---Assumes a medium arc (e.g. 45 deg on level ground). Projectile velocity is variable and unconstrained.
---Does no tracing.
---@param WorldContextObject UObject
---@param OutLaunchVelocity FVector @[out, modified in place] Returns the launch velocity required to reach the EndPos
---@param StartPos FVector @Start position of the simulation
---@param EndPos FVector @Desired end location for the simulation
---@param OverrideGravityZ? number @[default: 0.000000] Optional override of WorldGravityZ
---@param ArcParam? number @[default: 0.500000] Change height of arc between 0.0-1.0 where 0.5 is the default medium arc, 0 is up, and 1 is directly toward EndPos.
---@return boolean
function UGameplayStatics.SuggestProjectileVelocity_CustomArc(WorldContextObject, OutLaunchVelocity, StartPos, EndPos, OverrideGravityZ, ArcParam) end

---Unload a streamed in level (by Name)
---@param WorldContextObject UObject
---@param LevelName string
---@param bShouldBlockOnUnload boolean
function UGameplayStatics.UnloadStreamLevel(WorldContextObject, LevelName, bShouldBlockOnUnload) end

---Unload a streamed in level (by Object Reference)
---@param WorldContextObject UObject
---@param Level TSoftObjectPtr<UWorld>
---@param bShouldBlockOnUnload boolean
function UGameplayStatics.UnloadStreamLevelBySoftObjectPtr(WorldContextObject, Level, bShouldBlockOnUnload) end

