---@meta
---A SceneComponent has a transform and supports attachment, but has no rendering or collision capabilities.
---Useful as a 'dummy' component in the hierarchy to offset others.
---@class USceneComponent : UActorComponent
---@field private PhysicsVolume TWeakObjectPtr<APhysicsVolume> @Physics Volume in which this SceneComponent is located *
---@field private AttachParent USceneComponent @What we are currently attached to. If valid, RelativeLocation etc. are used relative to this object
---@field private AttachSocketName string @Optional socket name on AttachParent that we are attached to.
---@field private AttachChildren TArray<USceneComponent> @List of child SceneComponents that are attached to us.
---@field private ClientAttachedChildren TArray<USceneComponent> @Set of attached SceneComponents that were attached by the client so we can fix up AttachChildren when it is replicated to us.
---@field private RelativeLocation FVector @Location of the component relative to its parent
---@field private RelativeRotation FRotator @Rotation of the component relative to its parent
---@field private RelativeScale3D FVector @Non-uniform scaling of the component relative to its parent. Note that scaling is always applied in local space (no shearing etc)
---@field public ComponentVelocity FVector @Velocity of the component.
---@field private bComponentToWorldUpdated boolean @True if we have ever updated ComponentToWorld based on RelativeLocation/Rotation/Scale. Used at startup to make sure it is initialized.
---@field private bAbsoluteLocation boolean @If RelativeLocation should be considered relative to the world, rather than the parent
---@field private bAbsoluteRotation boolean @If RelativeRotation should be considered relative to the world, rather than the parent
---@field private bAbsoluteScale boolean @If RelativeScale3D should be considered relative to the world, rather than the parent
---@field private bVisible boolean @Whether to completely draw the primitive; if false, the primitive is not drawn, does not cast a shadow.
---@field private bShouldBeAttached boolean @Whether or not we should be attached.
---@field private bShouldSnapLocationWhenAttached boolean
---@field private bShouldSnapRotationWhenAttached boolean
---@field private bShouldSnapScaleWhenAttached boolean
---@field private bShouldUpdatePhysicsVolume boolean @Whether or not the cached PhysicsVolume this component overlaps should be updated when the component is moved.
---@field public bHiddenInGame boolean @Whether to hide the primitive in game, if the primitive is Visible.
---@field public bBoundsChangeTriggersStreamingDataRebuild boolean @If true, a change in the bounds of the component will call trigger a streaming data rebuild
---@field public bUseAttachParentBound boolean @If true, this component uses its parents bounds when attached. This can be a significant optimization with many components attached together.
---@field public bComputeFastLocalBounds boolean @If true, this component will use its current bounds transformed back into local space instead of calling CalcBounds with an identity transform.
---@field public bComputeBoundsOnceForGame boolean @If true, this component will cache its bounds during cooking or in PIE and never recompute it again. This is for components that are known to be static.
---@field public bComputedBoundsOnceForGame boolean @If true, this component has already cached its bounds during cooking or in PIE and will never recompute it again.
---@field public bIsNotRenderAttachmentRoot boolean @If true, this component stops the the walk up the attachment chain in GetActorPositionForRenderer(). Instead this component's child will be used as the attachment root.
---@field public Mobility EComponentMobility|integer @How often this component is allowed to move, used to make various optimizations. Only safe to set in constructor.
---@field public DetailMode EDetailMode|integer @If detail mode is >= system detail mode, primitive won't be rendered.
---@field public PhysicsVolumeChangedDelegate MulticastDelegate|fun(NewVolume: APhysicsVolume) @Delegate that will be called when PhysicsVolume has been changed *
USceneComponent = {}

---@param bMaintainWorldPosition? boolean @[default: false]
---@param bCallModify? boolean @[default: true]
function USceneComponent:DetachFromParent(bMaintainWorldPosition, bCallModify) end

---Return true if socket with the given name exists
---@param InSocketName string @Name of the socket or the bone to get the transform
---@return boolean
function USceneComponent:DoesSocketExist(InSocketName) end

---Gets the names of all the sockets on the component.
---@return TArray<string>
function USceneComponent:GetAllSocketNames() end

---Get the SceneComponent we are attached to.
---@return USceneComponent
function USceneComponent:GetAttachParent() end

---Get the socket we are attached to.
---@return string
function USceneComponent:GetAttachSocketName() end

---Gets the attached child component at the specified location
---@param ChildIndex integer
---@return USceneComponent
function USceneComponent:GetChildComponent(ChildIndex) end

---Gets all components that are attached to this component, possibly recursively
---@param bIncludeAllDescendants boolean @Whether to include all descendants in the list of children (i.e. grandchildren, great grandchildren, etc.)
---@param Children TArray<USceneComponent> @[out, modified in place] The list of attached child components
function USceneComponent:GetChildrenComponents(bIncludeAllDescendants, Children) end

---Get velocity of the component: either ComponentVelocity, or the velocity of the physics body if simulating physics.
---@return FVector
function USceneComponent:GetComponentVelocity() end

---Get the forward (X) unit direction vector from this component, in world space.
---@return FVector
function USceneComponent:GetForwardVector() end

---Gets the number of attached children components
---@return integer
function USceneComponent:GetNumChildrenComponents() end

---Gets all attachment parent components up to and including the root component
---@param Parents TArray<USceneComponent> @[out, modified in place]
function USceneComponent:GetParentComponents(Parents) end

---Returns the transform of the component relative to its parent
---@return FTransform
function USceneComponent:GetRelativeTransform() end

---Get the right (Y) unit direction vector from this component, in world space.
---@return FVector
function USceneComponent:GetRightVector() end

---Gets whether or not the cached PhysicsVolume this component overlaps should be updated when the component is moved.
---@return boolean
function USceneComponent:GetShouldUpdatePhysicsVolume() end

---Get world-space socket or bone location.
---@param InSocketName string @Name of the socket or the bone to get the transform
---@return FVector
function USceneComponent:GetSocketLocation(InSocketName) end

---Get world-space socket or bone FQuat rotation.
---@param InSocketName string @Name of the socket or the bone to get the transform
---@return FQuat
function USceneComponent:GetSocketQuaternion(InSocketName) end

---Get world-space socket or bone  FRotator rotation.
---@param InSocketName string @Name of the socket or the bone to get the transform
---@return FRotator
function USceneComponent:GetSocketRotation(InSocketName) end

---Get world-space socket transform.
---@param InSocketName string @Name of the socket or the bone to get the transform
---@param TransformSpace? ERelativeTransformSpace @[default: RTS_World]
---@return FTransform
function USceneComponent:GetSocketTransform(InSocketName, TransformSpace) end

---Get the up (Z) unit direction vector from this component, in world space.
---@return FVector
function USceneComponent:GetUpVector() end

---Returns whether the specified body is currently using physics simulation
---@return boolean
function USceneComponent:IsAnySimulatingPhysics() end

---Returns whether the specified body is currently using physics simulation
---@param BoneName? string @[default: None]
---@return boolean
function USceneComponent:IsSimulatingPhysics(BoneName) end

---Returns true if this component is visible in the current context
---@return boolean
function USceneComponent:IsVisible() end

---Adds a delta to the location of the component in its local reference frame
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param DeltaLocation FVector @Change in location of the component in its local reference frame.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddLocalOffset(DeltaLocation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the rotation of the component in its local reference frame
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---@param DeltaRotation FRotator @Change in rotation of the component in its local reference frame.
---@param bSweep boolean @Whether we sweep to the destination (currently not supported for rotation).
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddLocalRotation(DeltaRotation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the transform of the component in its local reference frame. Scale is unchanged.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param DeltaTransform FTransform @Change in transform of the component in its local reference frame. Scale is unchanged.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddLocalTransform(DeltaTransform, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the translation of the component relative to its parent
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param DeltaLocation FVector @Change in location of the component relative to its parent
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddRelativeLocation(DeltaLocation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta the rotation of the component relative to its parent
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---@param DeltaRotation FRotator @Change in rotation of the component relative to is parent.
---@param bSweep boolean @Whether we sweep to the destination (currently not supported for rotation).
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddRelativeRotation(DeltaRotation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the location of the component in world space.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param DeltaLocation FVector @Change in location in world space for the component.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddWorldOffset(DeltaLocation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the rotation of the component in world space.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param DeltaRotation FRotator @Change in rotation in world space for the component.
---@param bSweep boolean @Whether we sweep to the destination (currently not supported for rotation).
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddWorldRotation(DeltaRotation, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the transform of the component in world space. Ignores scale and sets it to (1,1,1).
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param DeltaTransform FTransform @Change in transform in world space for the component. Scale is ignored.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddWorldTransform(DeltaTransform, bSweep, SweepHitResult, bTeleport) end

---Adds a delta to the transform of the component in world space. Scale is unchanged.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param DeltaTransform FTransform @Change in transform in world space for the component. Scale is ignored since we preserve the original scale.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_AddWorldTransformKeepScale(DeltaTransform, bSweep, SweepHitResult, bTeleport) end

---@param InParent USceneComponent
---@param InSocketName? string @[default: None]
---@param AttachType? EAttachLocation @[default: KeepRelativeOffset]
---@param bWeldSimulatedBodies? boolean @[default: true]
---@return boolean
function USceneComponent:K2_AttachTo(InParent, InSocketName, AttachType, bWeldSimulatedBodies) end

---Attach this component to another scene component, optionally at a named socket. It is valid to call this on components whether or not they have been Registered.
---@param Parent USceneComponent @Parent to attach to.
---@param SocketName string @Optional socket to attach to on the parent.
---@param LocationRule EAttachmentRule @How to handle translation when attaching.
---@param RotationRule EAttachmentRule @How to handle rotation when attaching.
---@param ScaleRule EAttachmentRule @How to handle scale when attaching.
---@param bWeldSimulatedBodies boolean @Whether to weld together simulated physics bodies.
---@return boolean
function USceneComponent:K2_AttachToComponent(Parent, SocketName, LocationRule, RotationRule, ScaleRule, bWeldSimulatedBodies) end

---Detach this component from whatever it is attached to. Automatically unwelds components that are welded together (See WeldTo)
---@param LocationRule? EDetachmentRule @[default: KeepRelative] How to handle translations when detaching.
---@param RotationRule? EDetachmentRule @[default: KeepRelative] How to handle rotation when detaching.
---@param ScaleRule? EDetachmentRule @[default: KeepRelative] How to handle scales when detaching.
---@param bCallModify? boolean @[default: true] If true, call Modify() on the component and the current attach parent component
function USceneComponent:K2_DetachFromComponent(LocationRule, RotationRule, ScaleRule, bCallModify) end

---Return location of the component, in world space
---@return FVector
function USceneComponent:K2_GetComponentLocation() end

---Returns rotation of the component, in world space.
---@return FRotator
function USceneComponent:K2_GetComponentRotation() end

---Returns scale of the component, in world space.
---@return FVector
function USceneComponent:K2_GetComponentScale() end

---Get the current component-to-world transform for this component
---@return FTransform
function USceneComponent:K2_GetComponentToWorld() end

---Set the location of the component relative to its parent
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param NewLocation FVector @New location of the component relative to its parent.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetRelativeLocation(NewLocation, bSweep, SweepHitResult, bTeleport) end

---Set the location and rotation of the component relative to its parent
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param NewLocation FVector @New location of the component relative to its parent.
---@param NewRotation FRotator @New rotation of the component relative to its parent.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetRelativeLocationAndRotation(NewLocation, NewRotation, bSweep, SweepHitResult, bTeleport) end

---Set the rotation of the component relative to its parent
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---@param NewRotation FRotator @New rotation of the component relative to its parent
---@param bSweep boolean @Whether we sweep to the destination (currently not supported for rotation).
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetRelativeRotation(NewRotation, bSweep, SweepHitResult, bTeleport) end

---Set the transform of the component relative to its parent
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---@param NewTransform FTransform @New transform of the component relative to its parent.
---@param bSweep boolean @Whether we sweep to the destination (currently not supported for rotation).
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetRelativeTransform(NewTransform, bSweep, SweepHitResult, bTeleport) end

---Put this component at the specified location in world space. Updates relative location to achieve the final world location.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param NewLocation FVector @New location in world space for the component.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetWorldLocation(NewLocation, bSweep, SweepHitResult, bTeleport) end

---Set the relative location and rotation of the component to put it at the supplied pose in world space.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param NewLocation FVector @New location in world space for the component.
---@param NewRotation FRotator @New rotation in world space for the component.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetWorldLocationAndRotation(NewLocation, NewRotation, bSweep, SweepHitResult, bTeleport) end

---Put this component at the specified rotation in world space. Updates relative rotation to achieve the final world rotation.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param NewRotation FRotator @New rotation in world space for the component.
---@param bSweep boolean @Whether we sweep to the destination (currently not supported for rotation).
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetWorldRotation(NewRotation, bSweep, SweepHitResult, bTeleport) end

---Set the transform of the component in world space.
---Only the root component is swept and checked for blocking collision, child components move without sweeping. If collision is off, this has no effect.
---If true, physics velocity for this object is unchanged (so ragdoll parts are not affected by change in location).
---If false, physics velocity is updated based on the change in position (affecting ragdoll parts).
---If CCD is on and not teleporting, this will affect objects along the entire sweep volume.
---@param NewTransform FTransform @New transform in world space for the component.
---@param bSweep boolean @Whether we sweep to the destination location, triggering overlaps along the way and stopping short of the target if blocked by something.
---@param SweepHitResult FHitResult @[out, modified in place] Hit result from any impact if sweep is true.
---@param bTeleport boolean @Whether we teleport the physics state (if physics collision is enabled for this object).
function USceneComponent:K2_SetWorldTransform(NewTransform, bSweep, SweepHitResult, bTeleport) end

function USceneComponent:OnRep_AttachChildren() end

function USceneComponent:OnRep_AttachParent() end

function USceneComponent:OnRep_AttachSocketName() end

function USceneComponent:OnRep_Transform() end

---@param OldValue boolean
function USceneComponent:OnRep_Visibility(OldValue) end

---Reset the transform of the component relative to its parent. Sets relative location to zero, relative rotation to no rotation, and Scale to 1.
function USceneComponent:ResetRelativeTransform() end

---Set which parts of the relative transform should be relative to parent, and which should be relative to world
---@param bNewAbsoluteLocation? boolean @[default: false]
---@param bNewAbsoluteRotation? boolean @[default: false]
---@param bNewAbsoluteScale? boolean @[default: false]
function USceneComponent:SetAbsolute(bNewAbsoluteLocation, bNewAbsoluteRotation, bNewAbsoluteScale) end

---Changes the value of bHiddenInGame, if false this will disable Visibility during gameplay
---@param NewHidden boolean
---@param bPropagateToChildren? boolean @[default: false]
function USceneComponent:SetHiddenInGame(NewHidden, bPropagateToChildren) end

---Set how often this component is allowed to move during runtime. Causes a component re-register if the component is already registered
---@param NewMobility EComponentMobility|integer
function USceneComponent:SetMobility(NewMobility) end

---Set the non-uniform scale of the component relative to its parent
---@param NewScale3D FVector
function USceneComponent:SetRelativeScale3D(NewScale3D) end

---Sets whether or not the cached PhysicsVolume this component overlaps should be updated when the component is moved.
---@param bInShouldUpdatePhysicsVolume boolean
function USceneComponent:SetShouldUpdatePhysicsVolume(bInShouldUpdatePhysicsVolume) end

---Set visibility of the component, if during game use this to turn on/off
---@param bNewVisibility boolean
---@param bPropagateToChildren? boolean @[default: false]
function USceneComponent:SetVisibility(bNewVisibility, bPropagateToChildren) end

---Set the relative scale of the component to put it at the supplied scale in world space.
---@param NewScale FVector @New scale in world space for this component.
function USceneComponent:SetWorldScale3D(NewScale) end

---Toggle visibility of the component
---@param bPropagateToChildren? boolean @[default: false]
function USceneComponent:ToggleVisibility(bPropagateToChildren) end

