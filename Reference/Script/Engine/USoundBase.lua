---@meta
---The base class for a playable sound object
---@class USoundBase : UObject
---@field public bDebug boolean @When "au.3dVisualize.Attenuation" has been specified, draw this sound's attenuation shape when the sound is audible. For debugging purposes only.
---@field public bOverrideConcurrency boolean @Whether or not to override the sound concurrency object with local concurrency settings.
---@field public bEnableBusSends boolean @Whether or not to enable sending this audio's output to buses.
---@field public bEnableBaseSubmix boolean @If enabled, sound will route to the Master Submix by default or to the Base Submix if defined. If disabled, sound will route ONLY to the Submix Sends and/or Bus Sends
---@field public bEnableSubmixSends boolean @Whether or not to enable Submix Sends other than the Base Submix.
---@field public bHasDelayNode boolean @Whether or not this sound has a delay node
---@field public bHasConcatenatorNode boolean @Whether or not this sound has a concatenator node. If it does, we have to allow the sound to persist even though it may not have generate audible audio in a given audio thread frame.
---@field public bBypassVolumeScaleForPriority boolean @Bypass volume weighting priority upon evaluating whether sound should remain active when max channel count is met (See platform Audio Settings).
---@field public Duration number @Duration of sound in seconds.
---@field public MaxDistance number @The max distance of the asset, as determined by attenuation settings.
---@field public TotalSamples number @Total number of samples (in the thousands). Useful as a metric to analyze the relative size of a given sound asset in content browser.
---@field public Priority number @Used to determine whether sound can play or remain active if channel limit is met, where higher value is higher priority (see platform's Audio Settings 'Max Channels' property). Unless bypassed, value is weighted with the final volume of the sound to produce final runtime priority value.
---@field public AssetUserData TArray<UAssetUserData> @Array of user data stored with the asset
USoundBase = {}

---Only used as an edit condition for AttenuationSettings member, as base classes may choose to provide an attenuation override implementation
---@return boolean
function USoundBase:IsAttenuationSettingsEditable() end

