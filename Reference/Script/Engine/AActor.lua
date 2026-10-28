---@meta
---Actor is the base class for an Object that can be placed or spawned in a level.
---Actors may contain a collection of ActorComponents, which can be used to control how actors move, how they are rendered, etc.
---The other main function of an Actor is the replication of properties and function calls across the network during play.
---Actor initialization has multiple steps, here's the order of important virtual functions that get called:
---- UObject::PostLoad: For actors statically placed in a level, the normal UObject PostLoad gets called both in the editor and during gameplay.
---This is not called for newly spawned actors.
---- UActorComponent::OnComponentCreated: When an actor is spawned in the editor or during gameplay, this gets called for any native components.
---For blueprint-created components, this gets called during construction for that component.
---This is not called for components loaded from a level.
---- AActor::PreRegisterAllComponents: For statically placed actors and spawned actors that have native root components, this gets called now.
---For blueprint actors without a native root component, these registration functions get called later during construction.
---- UActorComponent::RegisterComponent: All components are registered in editor and at runtime, this creates their physical/visual representation.
---These calls may be distributed over multiple frames, but are always after PreRegisterAllComponents.
---This may also get called later on after an UnregisterComponent call removes it from the world.
---- AActor::PostRegisterAllComponents: Called for all actors both in the editor and in gameplay, this is the last function that is called in all cases.
---- AActor::PostActorCreated: When an actor is created in the editor or during gameplay, this gets called right before construction.
---This is not called for components loaded from a level.
---- AActor::UserConstructionScript: Called for blueprints that implement a construction script.
---- AActor::OnConstruction: Called at the end of ExecuteConstruction, which calls the blueprint construction script.
---This is called after all blueprint-created components are fully created and registered.
---This is only called during gameplay for spawned actors, and may get rerun in the editor when changing blueprints.
---- AActor::PreInitializeComponents: Called before InitializeComponent is called on the actor's components.
---This is only called during gameplay and in certain editor preview windows.
---- UActorComponent::Activate: This will be called only if the component has bAutoActivate set.
---It will also got called later on if a component is manually activated.
---- UActorComponent::InitializeComponent: This will be called only if the component has bWantsInitializeComponentSet.
---This only happens once per gameplay session.
---- AActor::PostInitializeComponents: Called after the actor's components have been initialized, only during gameplay and some editor previews.
---- AActor::BeginPlay: Called when the level starts ticking, only during actual gameplay.
---This normally happens right after PostInitializeComponents but can be delayed for networked or child actors.
---@class AActor : UObject
---@field public PrimaryActorTick FActorTickFunction @Primary Actor tick function, which calls TickActor(). Tick functions can be configured to control whether ticking is enabled, at what time during a frame the update occurs, and to set up tick dependencies.
---@field public bNetTemporary boolean @If true, when the actor is spawned it will be sent to the client but receive no further replication updates from the server afterwards.
---@field public bOnlyRelevantToOwner boolean @If true, this actor is only relevant to its owner. If this flag is changed during play, all non-owner channels would need to be explicitly closed.
---@field public bAlwaysRelevant boolean @Always relevant for network (overrides bOnlyRelevantToOwner).
---@field private bReplicateMovement boolean @If true, replicate movement/location related properties. Actor must also be set to replicate.
---@field private bCallPreReplication boolean
---@field private bCallPreReplicationForReplay boolean
---@field private bHidden boolean @Allows us to only see this Actor in the Editor, and not in the actual game.
---@field private bTearOff boolean
---@field private bForceNetAddressable boolean @When set, indicates that external guarantees ensure that this actor's name is deterministic between server and client, and as such can be addressed by its full path
---@field public bExchangedRoles boolean @Whether we have already exchanged Role/RemoteRole on the client, as when removing then re-adding a streaming level. Causes all initialization to be performed again even though the actor may not have actually been reloaded.
---@field public bNetLoadOnClient boolean @This actor will be loaded on network clients during map load
---@field public bNetUseOwnerRelevancy boolean @If actor has valid Owner, call Owner's IsNetRelevantFor and GetNetPriority
---@field public bRelevantForNetworkReplays boolean @If true, this actor will be replicated to network replays (default is true)
---@field public bRelevantForLevelBounds boolean @If true, this actor's component's bounds will be included in the level's bounding box unless the Actor's class has overridden IsLevelBoundsRelevant
---@field public bReplayRewindable boolean @If true, this actor will only be destroyed during scrubbing if the replay is set to a time before the actor existed. Otherwise, RewindForReplay will be called if we detect the actor needs to be reset. Note, this Actor must not be destroyed by gamecode, and RollbackViaDeletion may not be used.
---@field public bAllowTickBeforeBeginPlay boolean @Whether we allow this Actor to tick before it receives the BeginPlay event. Normally we don't tick actors until after BeginPlay; this setting allows this behavior to be overridden. This Actor must be able to tick for this setting to be relevant.
---@field private bAutoDestroyWhenFinished boolean @If true then destroy self when "finished", meaning all relevant components report that they are done and no timelines or timers are in flight.
---@field private bCanBeDamaged boolean @Whether this actor can take damage. Must be true for damage events (e.g. ReceiveDamage()) to be called.
---@field public bBlockInput boolean @If true, all input on the stack below this actor will not be considered
---@field public bCollideWhenPlacing boolean @This actor collides with the world when placing in the editor, even if RootComponent collision is disabled. Does not affect spawning, @@see SpawnCollisionHandlingMethod
---@field public bFindCameraComponentWhenViewTarget boolean @If true, this actor should search for an owned camera component to view through when used as a view target.
---@field public bGenerateOverlapEventsDuringLevelStreaming boolean @If true, this actor will generate overlap Begin/End events when spawned as part of level streaming, which includes initial level load. You might enable this is in the case where a streaming level loads around an actor and you want Begin/End overlap events to trigger.
---@field public bIgnoresOriginShifting boolean @Whether this actor should not be affected by world origin shifting.
---@field public bEnableAutoLODGeneration boolean @Whether this actor should be considered or not during HLOD generation.
---@field public bIsEditorOnlyActor boolean @Whether this actor is editor-only. Use with care, as if this actor is referenced by anything else that reference will be NULL in cooked builds
---@field public bActorSeamlessTraveled boolean @Indicates the actor was pulled through a seamless travel.
---@field protected bReplicates boolean @If true, this actor will replicate to remote machines
---@field protected bCanBeInCluster boolean @If true, this actor can be put inside of a GC Cluster to improve Garbage Collection performance
---@field protected bAllowReceiveTickEventOnDedicatedServer boolean @If false, the Blueprint ReceiveTick() event will be disabled on dedicated servers.
---@field protected bReplicateUsingRegisteredSubObjectList boolean @When true the replication system will only replicate the registered subobjects and the replicated actor components list When false the replication system will instead call the virtual ReplicateSubobjects() function where the subobjects and actor components need to be manually replicated.
---@field private bActorEnableCollision boolean @Enables any collision on this actor.
---@field private bActorIsBeingDestroyed boolean @Set when actor is about to be deleted. Needs to be a FProperty so it is included in transactions.
---@field protected bAsyncPhysicsTickEnabled boolean @Whether to use use the async physics tick with this actor.
---@field protected UpdateOverlapsMethodDuringLevelStreaming EActorUpdateOverlapsMethod|integer @Condition for calling UpdateOverlaps() to initialize overlap state when loaded in during level streaming. If set to 'UseConfigDefault', the default specified in ini (displayed in 'DefaultUpdateOverlapsMethodDuringLevelStreaming') will be used. If overlaps are not initialized, this actor and attached components will not have an initial state of what objects are touching it, and overlap events may only come in once one of those objects update overlaps themselves (for example when moving). However if an object touching it *does* initialize state, both objects will know about their touching state with each other. This can be a potentially large performance savings during level loading and streaming, and is safe if the object and others initially overlapping it do not need the overlap state because they will not trigger overlap notifications. Note that if 'bGenerateOverlapEventsDuringLevelStreaming' is true, overlaps are always updated in this case, but that flag determines whether the Begin/End overlap events are triggered.
---@field private DefaultUpdateOverlapsMethodDuringLevelStreaming EActorUpdateOverlapsMethod|integer @Default value taken from config file for this class when 'UseConfigDefault' is chosen for 'UpdateOverlapsMethodDuringLevelStreaming'. This allows a default to be chosen per class in the matching config. For example, for Actor it could be specified in DefaultEngine.ini as: [/Script/Engine.Actor] DefaultUpdateOverlapsMethodDuringLevelStreaming = OnlyUpdateMovable Another subclass could set their default to something different, such as: [/Script/Engine.BlockingVolume] DefaultUpdateOverlapsMethodDuringLevelStreaming = NeverUpdate
---@field public InitialLifeSpan number @How long this Actor lives before dying, 0=forever. Note this is the INITIAL value and should not be modified once play has begun.
---@field public CustomTimeDilation number @Allow each actor to run at a different time speed. The DeltaTime for a frame is multiplied by the global TimeDilation (in WorldSettings) and this CustomTimeDilation for this actor's tick.
---@field private RemoteRole ENetRole|integer @Describes how much control the remote machine has over the actor.
---@field private RayTracingGroupId integer @The RayTracingGroupId this actor and its components belong to. (For components that did not specify any)
---@field protected AttachmentReplication FRepAttachment @Used for replicating attachment of this actor's RootComponent to another actor. This is filled in via GatherCurrentMovement() when the RootComponent has an AttachParent.
---@field private ReplicatedMovement FRepMovement @Used for replication of our RootComponent's position and velocity
---@field public Owner AActor @Owner of this Actor, used primarily for replication (bNetUseOwnerRelevancy & bOnlyRelevantToOwner) and visibility (PrimitiveComponent bOwnerNoSee and bOnlyOwnerSee)
---@field protected NetDriverName string @Used to specify the net driver to replicate on (NAME_None || NAME_GameNetDriver is the default net driver)
---@field private Role ENetRole|integer @Describes how much control the local machine has over the actor.
---@field public NetDormancy ENetDormancy|integer @Dormancy setting for actor to take itself off of the replication list without being destroyed on clients.
---@field public SpawnCollisionHandlingMethod ESpawnActorCollisionHandlingMethod @Controls how to handle spawning this actor in a situation where it's colliding with something else. "Default" means AlwaysSpawn here.
---@field public AutoReceiveInput EAutoReceiveInput|integer @Automatically registers this actor to receive input from a player.
---@field public InputPriority integer @The priority of this input component when pushed in to the stack.
---@field public InputComponent UInputComponent @Component that handles input for this actor, if input is enabled.
---@field public NetCullDistanceSquared number @Square of the max distance from the client's viewpoint that this actor is relevant and will be replicated.
---@field public NetTag integer @Internal - used by UNetDriver
---@field public NetUpdateFrequency number @How often (per second) this actor will be considered for replication, used to determine NetUpdateTime
---@field public MinNetUpdateFrequency number @Used to determine what rate to throttle down to when replicated properties are changing infrequently
---@field public NetPriority number @Priority for this actor when checking for replication in a low bandwidth or saturated situation, higher priority means it is more likely to replicate
---@field private PhysicsReplicationMode EPhysicsReplicationMode|integer @Which mode to replicate physics through for this actor. Only relevant if the actor replicates movement and has a component that simulate physics.
---@field private Instigator APawn @Pawn responsible for damage and other gameplay events caused by this actor.
---@field public Children TArray<AActor> @Array of all Actors whose Owner is this actor, these are not necessarily spawned by UChildActorComponent
---@field protected RootComponent USceneComponent @The component that defines the transform (location, rotation, scale) of this Actor in the world, all other components must be attached to this one somehow
---@field public Layers TArray<string> @Layers the actor belongs to.  This is outside of the editoronly data to allow hiding of LD-specified layers at runtime for profiling.
---@field private ParentComponent TWeakObjectPtr<UChildActorComponent> @The UChildActorComponent that owns this Actor.
---@field public Tags TArray<string> @Array of tags that can be used for grouping and categorizing.
---@field public OnTakeAnyDamage MulticastDelegate|fun(DamagedActor: AActor, Damage: number, DamageType: UDamageType, InstigatedBy: AController, DamageCauser: AActor) @Called when the actor is damaged in any way.
---@field public OnTakePointDamage MulticastDelegate|fun(DamagedActor: AActor, Damage: number, InstigatedBy: AController, HitLocation: FVector, FHitComponent: UPrimitiveComponent, BoneName: string, ShotFromDirection: FVector, DamageType: UDamageType, DamageCauser: AActor) @Called when the actor is damaged by point damage.
---@field public OnTakeRadialDamage MulticastDelegate|fun(DamagedActor: AActor, Damage: number, DamageType: UDamageType, Origin: FVector, HitInfo: FHitResult, InstigatedBy: AController, DamageCauser: AActor) @Called when the actor is damaged by radial damage.
---@field public OnActorBeginOverlap MulticastDelegate|fun(OverlappedActor: AActor, OtherActor: AActor) @Called when another actor begins to overlap this actor, for example a player walking into a trigger. For events when objects have a blocking collision, for example a player hitting a wall, see 'Hit' events.
---@field public OnActorEndOverlap MulticastDelegate|fun(OverlappedActor: AActor, OtherActor: AActor) @Called when another actor stops overlapping this actor.
---@field public OnBeginCursorOver MulticastDelegate|fun(TouchedActor: AActor) @Called when the mouse cursor is moved over this actor if mouse over events are enabled in the player controller.
---@field public OnEndCursorOver MulticastDelegate|fun(TouchedActor: AActor) @Called when the mouse cursor is moved off this actor if mouse over events are enabled in the player controller.
---@field public OnClicked MulticastDelegate|fun(TouchedActor: AActor, ButtonPressed: FKey) @Called when the left mouse button is clicked while the mouse is over this actor and click events are enabled in the player controller.
---@field public OnReleased MulticastDelegate|fun(TouchedActor: AActor, ButtonReleased: FKey) @Called when the left mouse button is released while the mouse is over this actor and click events are enabled in the player controller.
---@field public OnInputTouchBegin MulticastDelegate|fun(FingerIndex: ETouchIndex|integer, TouchedActor: AActor) @Called when a touch input is received over this actor when touch events are enabled in the player controller.
---@field public OnInputTouchEnd MulticastDelegate|fun(FingerIndex: ETouchIndex|integer, TouchedActor: AActor) @Called when a touch input is received over this component when touch events are enabled in the player controller.
---@field public OnInputTouchEnter MulticastDelegate|fun(FingerIndex: ETouchIndex|integer, TouchedActor: AActor) @Called when a finger is moved over this actor when touch over events are enabled in the player controller.
---@field public OnInputTouchLeave MulticastDelegate|fun(FingerIndex: ETouchIndex|integer, TouchedActor: AActor) @Called when a finger is moved off this actor when touch over events are enabled in the player controller.
---@field public OnActorHit MulticastDelegate|fun(SelfActor: AActor, OtherActor: AActor, NormalImpulse: FVector, Hit: FHitResult) @Called when this Actor hits (or is hit by) something solid. This could happen due to things like Character movement, using Set Location with 'sweep' enabled, or physics simulation. For events when objects overlap (e.g. walking into a trigger) see the 'Overlap' event.
---@field public OnDestroyed MulticastDelegate|fun(DestroyedActor: AActor) @Event triggered when the actor has been explicitly destroyed.
---@field public OnEndPlay MulticastDelegate|fun(Actor: AActor, EndPlayReason: EEndPlayReason) @Event triggered when the actor is being deleted or removed from a level.
---@field private InstanceComponents TArray<UActorComponent> @Array of ActorComponents that have been added by the user on a per-instance basis.
---@field public BlueprintCreatedComponents TArray<UActorComponent> @Array of ActorComponents that are created by blueprints and serialized per-instance.
AActor = {}

---See if this actor's Tags array contains the supplied name tag
---@param Tag string
---@return boolean
function AActor:ActorHasTag(Tag) end

---Creates a new component and assigns ownership to the Actor this is
---called for. Automatic attachment causes the first component created to
---become the root, and all subsequent components to be attached under that
---root. When bManualAttachment is set, automatic attachment is
---skipped and it is up to the user to attach the resulting component (or
---set it up as the root) themselves.
---@param TemplateName string @The name of the Component Template to use.
---@param bManualAttachment boolean @Whether manual or automatic attachment is to be used
---@param RelativeTransform FTransform @The relative transform between the new component and its attach parent (automatic only)
---@param ComponentTemplateContext UObject @Optional UBlueprintGeneratedClass reference to use to find the template in. If null (or not a BPGC), component is sought in this Actor's class
---@param bDeferredFinish? boolean @[default: false] Whether or not to immediately complete the creation and registration process for this component. Will be false if there are expose on spawn properties being set
---@return UActorComponent
function AActor:AddComponent(TemplateName, bManualAttachment, RelativeTransform, ComponentTemplateContext, bDeferredFinish) end

---Creates a new component and assigns ownership to the Actor this is
---called for. Automatic attachment causes the first component created to
---become the root, and all subsequent components to be attached under that
---root. When bManualAttachment is set, automatic attachment is
---skipped and it is up to the user to attach the resulting component (or
---set it up as the root) themselves.
---@param Class TSubclassOf<UActorComponent> @The class of component to create
---@param bManualAttachment boolean @Whether manual or automatic attachment is to be used
---@param RelativeTransform FTransform @The relative transform between the new component and its attach parent (automatic only)
---@param bDeferredFinish boolean @Whether or not to immediately complete the creation and registration process for this component. Will be false if there are expose on spawn properties being set
---@return UActorComponent
function AActor:AddComponentByClass(Class, bManualAttachment, RelativeTransform, bDeferredFinish) end

---Make this actor tick after PrerequisiteActor. This only applies to this actor's tick function; dependencies for owned components must be set up separately if desired.
---@param PrerequisiteActor AActor
function AActor:AddTickPrerequisiteActor(PrerequisiteActor) end

---Make this actor tick after PrerequisiteComponent. This only applies to this actor's tick function; dependencies for owned components must be set up separately if desired.
---@param PrerequisiteComponent UActorComponent
function AActor:AddTickPrerequisiteComponent(PrerequisiteComponent) end

---Can this body trigger a resimulation when Physics Prediction is enabled
---@return boolean
function AActor:CanTriggerResimulation() end

---Creates an input component from the input component passed in
---@param InputComponentToCreate TSubclassOf<UInputComponent> @The UInputComponent to create.
function AActor:CreateInputComponent(InputComponentToCreate) end

---@param bMaintainWorldPosition? boolean @[default: true]
function AActor:DetachRootComponentFromParent(bMaintainWorldPosition) end

---Removes this actor from the stack of input being handled by a PlayerController.
---@param PlayerController APlayerController @The PlayerController whose input events we no longer want to receive. If null, this actor will stop receiving input from all PlayerControllers.
function AActor:DisableInput(PlayerController) end

---Pushes this actor on to the stack of input being handled by a PlayerController.
---@param PlayerController APlayerController @The PlayerController whose input events we want to receive.
function AActor:EnableInput(PlayerController) end

---Searches components array and returns first encountered component with a given tag.
---@param ComponentClass TSubclassOf<UActorComponent>
---@param Tag string
---@return UActorComponent
function AActor:FindComponentByTag(ComponentClass, Tag) end

---Completes the creation of a new actor component. Called either from blueprint after
---expose on spawn properties are set, or directly from AddComponent
---@param Component UActorComponent @The component created in AddComponent to finish creation of
---@param bManualAttachment boolean @Whether manual or automatic attachment is to be used
---@param RelativeTransform FTransform @The relative transform between the new component and its attach parent (automatic only)
function AActor:FinishAddComponent(Component, bManualAttachment, RelativeTransform) end

---Forces dormant actor to replicate but doesn't change NetDormancy state (i.e., they will go dormant again if left dormant)
function AActor:FlushNetDormancy() end

---Force actor to be updated to clients/demo net drivers
function AActor:ForceNetUpdate() end

---Returns the bounding box of all components that make up this Actor (excluding ChildActorComponents).
---@param bOnlyCollidingComponents boolean @If true, will only return the bounding box for components with collision enabled.
---@param Origin FVector @[out, modified in place] Set to the center of the actor in world space
---@param BoxExtent FVector @[out, modified in place] Set to half the actor's size in 3d space
---@param bIncludeFromChildActors? boolean @[default: false] If true then recurse in to ChildActor components
function AActor:GetActorBounds(bOnlyCollidingComponents, Origin, BoxExtent, bIncludeFromChildActors) end

---Get current state of collision for the whole actor
---@return boolean
function AActor:GetActorEnableCollision() end

---Returns the point of view of the actor.
---Note that this doesn't mean the camera, but the 'eyes' of the actor.
---For example, for a Pawn, this would define the eye height location,
---and view rotation (which is different from the pawn rotation which has a zeroed pitch component).
---A camera first person view will typically use this view point. Most traces (weapon, AI) will be done from this view point.
---@param OutLocation FVector @[out, modified in place] - location of view point
---@param OutRotation FRotator @[out, modified in place] - view rotation of actor.
function AActor:GetActorEyesViewPoint(OutLocation, OutRotation) end

---Get the forward (X) vector (length 1.0) from this Actor, in world space.
---@return FVector
function AActor:GetActorForwardVector() end

---Return the actor's relative scale 3d
---@return FVector
function AActor:GetActorRelativeScale3D() end

---Get the right (Y) vector (length 1.0) from this Actor, in world space.
---@return FVector
function AActor:GetActorRightVector() end

---Returns the Actor's world-space scale.
---@return FVector
function AActor:GetActorScale3D() end

---Returns the tick interval of this actor's primary tick function
---@return number
function AActor:GetActorTickInterval() end

---Get ActorTimeDilation - this can be used for input control or speed control for slomo.
---We don't want to scale input globally because input can be used for UI, which do not care for TimeDilation.
---@return number
function AActor:GetActorTimeDilation() end

---Get the up (Z) vector (length 1.0) from this Actor, in world space.
---@return FVector
function AActor:GetActorUpVector() end

---Returns a list of all actors spawned by our Child Actor Components, including children of children.
---This does not return the contents of the Children array
---@param ChildActors TArray<AActor> @[out, modified in place]
---@param bIncludeDescendants? boolean @[default: true]
function AActor:GetAllChildActors(ChildActors, bIncludeDescendants) end

---Find all Actors which are attached directly to a component in this actor
---@param OutActors TArray<AActor> @[out, modified in place]
---@param bResetArray? boolean @[default: true]
---@param bRecursivelyIncludeAttachedActors? boolean @[default: false]
function AActor:GetAttachedActors(OutActors, bResetArray, bRecursivelyIncludeAttachedActors) end

---Walk up the attachment chain from RootComponent until we encounter a different actor, and return it. If we are not attached to a component in a different actor, returns nullptr
---@return AActor
function AActor:GetAttachParentActor() end

---Walk up the attachment chain from RootComponent until we encounter a different actor, and return the socket name in the component. If we are not attached to a component in a different actor, returns NAME_None
---@return string
function AActor:GetAttachParentSocketName() end

---Searches components array and returns first encountered component of the specified class
---@param ComponentClass TSubclassOf<UActorComponent>
---@return UActorComponent
function AActor:GetComponentByClass(ComponentClass) end

---Gets all the components that implements the given interface.
---@param Interface TSubclassOf<UInterface>
---@return TArray<UActorComponent>
function AActor:GetComponentsByInterface(Interface) end

---Gets all the components that inherit from the given class with a given tag.
---@param ComponentClass TSubclassOf<UActorComponent>
---@param Tag string
---@return TArray<UActorComponent>
function AActor:GetComponentsByTag(ComponentClass, Tag) end

---Returns the distance from this Actor to OtherActor.
---@param OtherActor AActor
---@return number
function AActor:GetDistanceTo(OtherActor) end

---Returns the dot product from this Actor to OtherActor. Returns -2.0 on failure. Returns 0.0 for coincidental actors.
---@param OtherActor AActor
---@return number
function AActor:GetDotProductTo(OtherActor) end

---The number of seconds (in game time) since this Actor was created, relative to Get Game Time In Seconds.
---@return number
function AActor:GetGameTimeSinceCreation() end

---Returns the distance from this Actor to OtherActor, ignoring Z.
---@param OtherActor AActor
---@return number
function AActor:GetHorizontalDistanceTo(OtherActor) end

---Returns the dot product from this Actor to OtherActor, ignoring Z. Returns -2.0 on failure. Returns 0.0 for coincidental actors.
---@param OtherActor AActor
---@return number
function AActor:GetHorizontalDotProductTo(OtherActor) end

---Gets the value of the input axis key if input is enabled for this actor.
---@param InputAxisKey FKey
---@return number
function AActor:GetInputAxisKeyValue(InputAxisKey) end

---Gets the value of the input axis if input is enabled for this actor.
---@param InputAxisName string
---@return number
function AActor:GetInputAxisValue(InputAxisName) end

---Gets the value of the input axis key if input is enabled for this actor.
---@param InputAxisKey FKey
---@return FVector
function AActor:GetInputVectorAxisValue(InputAxisKey) end

---Returns the instigator for this actor, or nullptr if there is none.
---@return APawn
function AActor:GetInstigator() end

---Returns the instigator's controller for this actor, or nullptr if there is none.
---@return AController
function AActor:GetInstigatorController() end

---Return the ULevel that this Actor is part of.
---@return ULevel
function AActor:GetLevel() end

---Return the FTransform of the level this actor is a part of.
---@return FTransform
function AActor:GetLevelTransform() end

---Get the remaining lifespan of this actor. If zero is returned the actor lives forever.
---@return number
function AActor:GetLifeSpan() end

---Returns how much control the local machine has over this actor.
---@return ENetRole|integer
function AActor:GetLocalRole() end

---Returns list of actors this actor is overlapping (any component overlapping any component). Does not return itself.
---@param OverlappingActors TArray<AActor> @[out, modified in place] [out] Returned list of overlapping actors
---@param ClassFilter? TSubclassOf<AActor> @[default: None] [optional] If set, only returns actors of this class or subclasses
function AActor:GetOverlappingActors(OverlappingActors, ClassFilter) end

---Returns list of components this actor is overlapping.
---@param OverlappingComponents TArray<UPrimitiveComponent> @[out, modified in place]
function AActor:GetOverlappingComponents(OverlappingComponents) end

---Get the owner of this Actor, used primarily for network replication.
---@return AActor
function AActor:GetOwner() end

---If this Actor was created by a Child Actor Component returns the Actor that owns that Child Actor Component
---@return AActor
function AActor:GetParentActor() end

---If this Actor was created by a Child Actor Component returns that Child Actor Component
---@return UChildActorComponent
function AActor:GetParentComponent() end

---Get the physics replication mode of this body, via EPhysicsReplicationMode
---@return EPhysicsReplicationMode|integer
function AActor:GetPhysicsReplicationMode() end

---Return the RayTracingGroupId for this actor.
---@return integer
function AActor:GetRayTracingGroupId() end

---Returns how much control the remote machine has over this actor.
---@return ENetRole|integer
function AActor:GetRemoteRole() end

---Get the error threshold in centimeters before this object should enforce a resimulation to trigger.
---@return number
function AActor:GetResimulationThreshold() end

---Returns the squared distance from this Actor to OtherActor.
---@param OtherActor AActor
---@return number
function AActor:GetSquaredDistanceTo(OtherActor) end

---Returns the squared distance from this Actor to OtherActor, ignoring Z.
---@param OtherActor AActor
---@return number
function AActor:GetSquaredHorizontalDistanceTo(OtherActor) end

---Gets whether this actor can tick when paused.
---@return boolean
function AActor:GetTickableWhenPaused() end

---Get the actor-to-world transform.
---@return FTransform
function AActor:GetTransform() end

---Returns velocity (in cm/s (Unreal Units/second) of the rootcomponent if it is either using physics or has an associated MovementComponent
---@return FVector
function AActor:GetVelocity() end

---Returns the distance from this Actor to OtherActor, ignoring XY.
---@param OtherActor AActor
---@return number
function AActor:GetVerticalDistanceTo(OtherActor) end

---Returns whether this actor has network authority
---@return boolean
function AActor:HasAuthority() end

---Returns true if this actor is currently being destroyed, some gameplay events may be unsafe
---@return boolean
function AActor:IsActorBeingDestroyed() end

---Returns whether this actor has tick enabled or not
---@return boolean
function AActor:IsActorTickEnabled() end

---Returns whether this Actor was spawned by a child actor component
---@return boolean
function AActor:IsChildActor() end

---Check whether any component of this Actor is overlapping any component of another Actor.
---@param Other AActor @The other Actor to test against
---@return boolean
function AActor:IsOverlappingActor(Other) end

---Adds a delta to the location of this component in its local reference frame.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param DeltaLocation FVector
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_AddActorLocalOffset(DeltaLocation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the rotation of this component in its local reference frame
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param DeltaRotation FRotator @The change in rotation in local space.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_AddActorLocalRotation(DeltaRotation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the transform of this component in its local reference frame
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param NewTransform FTransform @The change in transform in local space.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_AddActorLocalTransform(NewTransform, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the location of this actor in world space.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param DeltaLocation FVector @The change in location.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] The hit result from the move if swept.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_AddActorWorldOffset(DeltaLocation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the rotation of this actor in world space.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param DeltaRotation FRotator @The change in rotation.
---@param bSweep boolean @Whether to sweep to the target rotation (not currently supported for rotation).
---@param SweepHitResult FHitResult @[out, modified in place] The hit result from the move if swept.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_AddActorWorldRotation(DeltaRotation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the transform of this actor in world space. Ignores scale and sets it to (1,1,1).
---@param DeltaTransform FTransform
---@param bSweep boolean
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean
function AActor:K2_AddActorWorldTransform(DeltaTransform, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the transform of this actor in world space. Scale is unchanged.
---@param DeltaTransform FTransform
---@param bSweep boolean
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean
function AActor:K2_AddActorWorldTransformKeepScale(DeltaTransform, bSweep, SweepHitResult, bTeleport) end

---@param InParent USceneComponent
---@param InSocketName? string @[default: None]
---@param AttachLocationType? EAttachLocation @[default: KeepRelativeOffset]
---@param bWeldSimulatedBodies? boolean @[default: true]
function AActor:K2_AttachRootComponentTo(InParent, InSocketName, AttachLocationType, bWeldSimulatedBodies) end

---@param InParentActor AActor
---@param InSocketName? string @[default: None]
---@param AttachLocationType? EAttachLocation @[default: KeepRelativeOffset]
---@param bWeldSimulatedBodies? boolean @[default: true]
function AActor:K2_AttachRootComponentToActor(InParentActor, InSocketName, AttachLocationType, bWeldSimulatedBodies) end

---Attaches the RootComponent of this Actor to the supplied actor, optionally at a named socket.
---@param ParentActor AActor @Actor to attach this actor's RootComponent to
---@param SocketName string @Socket name to attach to, if any
---@param LocationRule EAttachmentRule @How to handle translation when attaching.
---@param RotationRule EAttachmentRule @How to handle rotation when attaching.
---@param ScaleRule EAttachmentRule @How to handle scale when attaching.
---@param bWeldSimulatedBodies boolean @Whether to weld together simulated physics bodies.
---@return boolean
function AActor:K2_AttachToActor(ParentActor, SocketName, LocationRule, RotationRule, ScaleRule, bWeldSimulatedBodies) end

---Attaches the RootComponent of this Actor to the supplied component, optionally at a named socket. It is not valid to call this on components that are not Registered.
---@param Parent USceneComponent @Parent to attach to.
---@param SocketName string @Optional socket to attach to on the parent.
---@param LocationRule EAttachmentRule @How to handle translation when attaching.
---@param RotationRule EAttachmentRule @How to handle rotation when attaching.
---@param ScaleRule EAttachmentRule @How to handle scale when attaching.
---@param bWeldSimulatedBodies boolean @Whether to weld together simulated physics bodies.
---@return boolean
function AActor:K2_AttachToComponent(Parent, SocketName, LocationRule, RotationRule, ScaleRule, bWeldSimulatedBodies) end

---Destroy the actor
function AActor:K2_DestroyActor() end

---Detaches the RootComponent of this Actor from any SceneComponent it is currently attached to.
---@param LocationRule? EDetachmentRule @[default: KeepRelative] How to handle translation when detaching.
---@param RotationRule? EDetachmentRule @[default: KeepRelative] How to handle rotation when detaching.
---@param ScaleRule? EDetachmentRule @[default: KeepRelative] How to handle scale when detaching.
function AActor:K2_DetachFromActor(LocationRule, RotationRule, ScaleRule) end

---Returns the location of the RootComponent of this Actor
---@return FVector
function AActor:K2_GetActorLocation() end

---Returns rotation of the RootComponent of this Actor.
---@return FRotator
function AActor:K2_GetActorRotation() end

---Gets all the components that inherit from the given class.
---Currently returns an array of UActorComponent which must be cast to the correct type.
---This intended to only be used by blueprints. Use GetComponents() in C++.
---@param ComponentClass TSubclassOf<UActorComponent>
---@return TArray<UActorComponent>
function AActor:K2_GetComponentsByClass(ComponentClass) end

---Returns the RootComponent of this Actor
---@return USceneComponent
function AActor:K2_GetRootComponent() end

---Event called when this Actor becomes the view target for the given PlayerController.
---@param PC APlayerController
function AActor:K2_OnBecomeViewTarget(PC) end

---Event called when this Actor is no longer the view target for the given PlayerController.
---@param PC APlayerController
function AActor:K2_OnEndViewTarget(PC) end

---Event called when this Actor is reset to its initial state - used when restarting level without reloading.
function AActor:K2_OnReset() end

---Move the Actor to the specified location.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param NewLocation FVector @The new location to move the Actor to.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] The hit result from the move if swept.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
---@return boolean
function AActor:K2_SetActorLocation(NewLocation, bSweep, SweepHitResult, bTeleport) end

---Move the actor instantly to the specified location and rotation.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param NewLocation FVector @The new location to teleport the Actor to.
---@param NewRotation FRotator @The new rotation for the Actor.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] The hit result from the move if swept.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
---@return boolean
function AActor:K2_SetActorLocationAndRotation(NewLocation, NewRotation, bSweep, SweepHitResult, bTeleport) end

---Set the actor's RootComponent to the specified relative location.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param NewRelativeLocation FVector @New relative location of the actor's root component
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_SetActorRelativeLocation(NewRelativeLocation, bSweep, SweepHitResult, bTeleport) end

---Set the actor's RootComponent to the specified relative rotation
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param NewRelativeRotation FRotator @New relative rotation of the actor's root component
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_SetActorRelativeRotation(NewRelativeRotation, bSweep, SweepHitResult, bTeleport) end

---Set the actor's RootComponent to the specified relative transform
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param NewRelativeTransform FTransform @New relative transform of the actor's root component
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function AActor:K2_SetActorRelativeTransform(NewRelativeTransform, bSweep, SweepHitResult, bTeleport) end

---Set the Actor's rotation instantly to the specified rotation.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---@param NewRotation FRotator @The new rotation for the Actor.
---@param bTeleportPhysics boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
---@return boolean
function AActor:K2_SetActorRotation(NewRotation, bTeleportPhysics) end

---Set the Actors transform to the specified one.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire swept volume.
---@param NewTransform FTransform @The new transform.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place]
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
---@return boolean
function AActor:K2_SetActorTransform(NewTransform, bSweep, SweepHitResult, bTeleport) end

---Teleport this actor to a new location. If the actor doesn't fit exactly at the location specified, tries to slightly move it out of walls and such.
---@param DestLocation FVector @The target destination point
---@param DestRotation FRotator @The target rotation at the destination
---@return boolean
function AActor:K2_TeleportTo(DestLocation, DestRotation) end

---Trigger a noise caused by a given Pawn, at a given location.
---Note that the NoiseInstigator Pawn MUST have a PawnNoiseEmitterComponent for the noise to be detected by a PawnSensingComponent.
---Senders of MakeNoise should have an Instigator if they are not pawns, or pass a NoiseInstigator.
---@param Loudness? number @[default: 1.000000] The relative loudness of this noise. Usual range is 0 (no noise) to 1 (full volume). If MaxRange is used, this scales the max range, otherwise it affects the hearing range specified by the sensor.
---@param NoiseInstigator? APawn @[default: None] Pawn responsible for this noise.  Uses the actor's Instigator if NoiseInstigator is null
---@param NoiseLocation? FVector @[default: ""] Position of noise source.  If zero vector, use the actor's location.
---@param MaxRange? number @[default: 0.000000] Max range at which the sound may be heard. A value of 0 indicates no max range (though perception may have its own range). Loudness scales the range. (Note: not supported for legacy PawnSensingComponent, only for AIPerception)
---@param Tag? string @[default: None] Identifier for the noise.
function AActor:MakeNoise(Loudness, NoiseInstigator, NoiseLocation, MaxRange, Tag) end

---Called on client when updated AttachmentReplication value is received for this actor.
function AActor:OnRep_AttachmentReplication() end

---Called on clients when Instigator is replicated.
function AActor:OnRep_Instigator() end

---Called when owner changes, does nothing by default but can be overridden
function AActor:OnRep_Owner() end

---ReplicatedMovement struct replication event
function AActor:OnRep_ReplicatedMovement() end

---Called on client when updated bReplicateMovement value is received for this actor.
function AActor:OnRep_ReplicateMovement() end

---Calls PrestreamTextures() for all the actor's meshcomponents.
---@param Seconds number @- Number of seconds to force all mip-levels to be resident
---@param bEnableStreaming boolean @- Whether to start (true) or stop (false) streaming
---@param CinematicTextureGroups? integer @[default: 0] - Bitfield indicating which texture groups that use extra high-resolution mips
function AActor:PrestreamTextures(Seconds, bEnableStreaming, CinematicTextureGroups) end

---Event when this actor has the mouse moved over it with the clickable interface.
function AActor:ReceiveActorBeginCursorOver() end

---Event when this actor overlaps another actor, for example a player walking into a trigger.
---For events when objects have a blocking collision, for example a player hitting a wall, see 'Hit' events.
---@param OtherActor AActor
function AActor:ReceiveActorBeginOverlap(OtherActor) end

---Event when this actor has the mouse moved off of it with the clickable interface.
function AActor:ReceiveActorEndCursorOver() end

---Event when an actor no longer overlaps another actor, and they have separated.
---@param OtherActor AActor
function AActor:ReceiveActorEndOverlap(OtherActor) end

---Event when this actor is clicked by the mouse when using the clickable interface.
---@param ButtonPressed FKey
function AActor:ReceiveActorOnClicked(ButtonPressed) end

---Event when this actor is touched when click events are enabled.
---@param FingerIndex ETouchIndex|integer
function AActor:ReceiveActorOnInputTouchBegin(FingerIndex) end

---Event when this actor is under the finger when untouched when click events are enabled.
---@param FingerIndex ETouchIndex|integer
function AActor:ReceiveActorOnInputTouchEnd(FingerIndex) end

---Event when this actor has a finger moved over it with the clickable interface.
---@param FingerIndex ETouchIndex|integer
function AActor:ReceiveActorOnInputTouchEnter(FingerIndex) end

---Event when this actor has a finger moved off of it with the clickable interface.
---@param FingerIndex ETouchIndex|integer
function AActor:ReceiveActorOnInputTouchLeave(FingerIndex) end

---Event when this actor is under the mouse when left mouse button is released while using the clickable interface.
---@param ButtonReleased FKey
function AActor:ReceiveActorOnReleased(ButtonReleased) end

---Event called every physics tick if bAsyncPhysicsTickEnabled is true
---@param DeltaSeconds number
---@param SimSeconds number
function AActor:ReceiveAsyncPhysicsTick(DeltaSeconds, SimSeconds) end

---Event when play begins for this actor.
function AActor:ReceiveBeginPlay() end

---Called when the actor has been explicitly destroyed.
function AActor:ReceiveDestroyed() end

---Event to notify blueprints this actor is being deleted or removed from a level.
---@param EndPlayReason EEndPlayReason
function AActor:ReceiveEndPlay(EndPlayReason) end

---Event when this actor bumps into a blocking object, or blocks another actor that bumps into it.
---This could happen due to things like Character movement, using Set Location with 'sweep' enabled, or physics simulation.
---For events when objects overlap (e.g. walking into a trigger) see the 'Overlap' event.
---will be adjusted to indicate force from the other object against this object.
---@param MyComp UPrimitiveComponent
---@param Other AActor
---@param OtherComp UPrimitiveComponent
---@param bSelfMoved boolean
---@param HitLocation FVector
---@param HitNormal FVector
---@param NormalImpulse FVector
---@param Hit FHitResult
function AActor:ReceiveHit(MyComp, Other, OtherComp, bSelfMoved, HitLocation, HitNormal, NormalImpulse, Hit) end

---Event when this actor takes POINT damage
---@param Damage number
---@param DamageType UDamageType
---@param HitLocation FVector
---@param HitNormal FVector
---@param HitComponent UPrimitiveComponent
---@param BoneName string
---@param ShotFromDirection FVector
---@param InstigatedBy AController
---@param DamageCauser AActor
---@param HitInfo FHitResult
function AActor:ReceivePointDamage(Damage, DamageType, HitLocation, HitNormal, HitComponent, BoneName, ShotFromDirection, InstigatedBy, DamageCauser, HitInfo) end

---Event when this actor takes RADIAL damage
---@param DamageReceived number
---@param DamageType UDamageType
---@param Origin FVector
---@param HitInfo FHitResult
---@param InstigatedBy AController
---@param DamageCauser AActor
function AActor:ReceiveRadialDamage(DamageReceived, DamageType, Origin, HitInfo, InstigatedBy, DamageCauser) end

---Event called every frame, if ticking is enabled
---@param DeltaSeconds number
function AActor:ReceiveTick(DeltaSeconds) end

---Remove tick dependency on PrerequisiteActor.
---@param PrerequisiteActor AActor
function AActor:RemoveTickPrerequisiteActor(PrerequisiteActor) end

---Remove tick dependency on PrerequisiteComponent.
---@param PrerequisiteComponent UActorComponent
function AActor:RemoveTickPrerequisiteComponent(PrerequisiteComponent) end

---Allows enabling/disabling collision for the whole actor
---@param bNewActorEnableCollision boolean
function AActor:SetActorEnableCollision(bNewActorEnableCollision) end

---Sets the actor to be hidden in the game
---@param bNewHidden boolean @Whether or not to hide the actor and all its components
function AActor:SetActorHiddenInGame(bNewHidden) end

---Set the actor's RootComponent to the specified relative scale 3d
---@param NewRelativeScale FVector @New scale to set the actor's RootComponent to
function AActor:SetActorRelativeScale3D(NewRelativeScale) end

---Set the Actor's world-space scale.
---@param NewScale3D FVector
function AActor:SetActorScale3D(NewScale3D) end

---Set this actor's tick functions to be enabled or disabled. Only has an effect if the function is registered
---This only modifies the tick function on actor itself
---@param bEnabled boolean @Whether it should be enabled or not
function AActor:SetActorTickEnabled(bEnabled) end

---Sets the tick interval of this actor's primary tick function. Will not enable a disabled tick function. Takes effect on next tick.
---@param TickInterval number @The rate at which this actor should be ticking
function AActor:SetActorTickInterval(TickInterval) end

---@param bVal boolean
function AActor:SetAutoDestroyWhenFinished(bVal) end

---Set the lifespan of this actor. When it expires the object will be destroyed. If requested lifespan is 0, the timer is cleared and the actor will not be destroyed.
---@param InLifespan number
function AActor:SetLifeSpan(InLifespan) end

---Puts actor in dormant networking state
---@param NewDormancy ENetDormancy|integer
function AActor:SetNetDormancy(NewDormancy) end

---Set the owner of this Actor, used primarily for network replication.
---@param NewOwner AActor @The Actor who takes over ownership of this Actor
function AActor:SetOwner(NewOwner) end

---Set the physics replication mode of this body, via EPhysicsReplicationMode
---@param ReplicationMode EPhysicsReplicationMode|integer
function AActor:SetPhysicsReplicationMode(ReplicationMode) end

---Specify a RayTracingGroupId for this actors. Components with invalid RayTracingGroupId will inherit the actors.
---@param InRaytracingGroupId integer
function AActor:SetRayTracingGroupId(InRaytracingGroupId) end

---Set whether this actor's movement replicates to network clients.
---@param bInReplicateMovement boolean @Whether this Actor's movement replicates to clients.
function AActor:SetReplicateMovement(bInReplicateMovement) end

---Set whether this actor replicates to network clients. When this actor is spawned on the server it will be sent to clients as well.
---Properties flagged for replication will update on clients if they change on the server.
---Internally changes the RemoteRole property and handles the cases where the actor needs to be added to the network actor list.
---@param bInReplicates boolean @Whether this Actor replicates to network clients.
function AActor:SetReplicates(bInReplicates) end

---Sets whether this actor can tick when paused.
---@param bTickableWhenPaused boolean
function AActor:SetTickableWhenPaused(bTickableWhenPaused) end

---Sets the ticking group for this actor.
---@param NewTickGroup ETickingGroup @the new value to assign
function AActor:SetTickGroup(NewTickGroup) end

---Networking - Server - TearOff this actor to stop replication to clients. Will set bTearOff to true.
function AActor:TearOff() end

---Construction script, the place to spawn components and do other setup.
function AActor:UserConstructionScript() end

---Returns true if this actor has been rendered "recently", with a tolerance in seconds to define what "recent" means.
---e.g.: If a tolerance of 0.1 is used, this function will return true only if the actor was rendered in the last 0.1 seconds of game time.
---@param Tolerance? number @[default: 0.200000] How many seconds ago the actor last render time can be and still count as having been "recently" rendered.
---@return boolean
function AActor:WasRecentlyRendered(Tolerance) end

