---@meta
---Global singleton used to manage mods at runtime
---@class UModManager : UGameInstanceSubsystem, UDebugInterface
---@field protected DiscoveredMods TArray<UMod> @---- Data ----
---@field protected EnabledEntries TArray<FEnabledModEntry> @The enabled list and its order. Mirrors Saved/EnabledMods.json; rewritten there on every SetEnabledMods call.
---@field protected LoadedMods TArray<UMod> @Mods whose Lua env is actually registered right now, in load order. Independent of EnabledEntries so that Rescan() can freely re-resolve EnabledEntries without disturbing what is actually loaded.
---@field protected AppliedEnabledMods TArray<UMod> @The installed mods of the last applied list, in its order, each with its env created. Replaced when the next list starts loading, and only then: a mod whose scripts failed stays here, and Rescan() leaves it alone.
---@field protected PendingEnabledEntries TArray<FEnabledModEntry> @The list SetEnabledMods stored, applied when the next map initializes.
---@field public PreRebuildModdedContent MulticastDelegate|fun() @---- Delegates ----
---@field public OnModdedContentRebuilt MulticastDelegate|fun()
---@field public OnPostModsLoad MulticastDelegate|fun() @Broadcast after all enabled mods have loaded their Lua main modules.
---@field public OnDiscoveredModsChanged MulticastDelegate|fun() @Broadcast at the end of every discovery run (initial discovery and every Rescan). Carries nothing; subscribers re-read GetDiscoveredMods() themselves.
---@field public OnEnabledModsChanged MulticastDelegate|fun() @Broadcast after SetEnabledMods commits a new enabled list. Carries nothing; subscribers re-read GetEnabledEntries() themselves.
---@field public OnWorkshopDownloadProgressUpdated MulticastDelegate|fun(Progress: TArray<FWorkshopDownloadProgress>) @Broadcast roughly twice per second while any Workshop download is tracked, carrying every tracked id.
UModManager = {}

---Pure. Inserts installed-but-missing hard dependencies and reorders minimally to satisfy
---dependency-before-dependent.
---@param Proposed TArray<FEnabledModEntry>
---@return TArray<FEnabledModEntry>
function UModManager:BuildAutoFixedModList(Proposed) end

---Pure. Reorders minimally to satisfy dependency-before-dependent, enabling nothing.
---@param Proposed TArray<FEnabledModEntry>
---@return TArray<FEnabledModEntry>
function UModManager:BuildReorderedModList(Proposed) end

---Thin wrapper over QueryOwnPublishedItems: bOwned is true iff FileId is among the current user's published items.
---@param FileId string
---@param OnComplete fun(bOwned: boolean, FileId: string)
function UModManager:CheckWorkshopItemOwnership(FileId, OnComplete) end

---Refuses (ERROR) any path outside GetDefaultModPackFolder(): a mod-shipped pack is not the player's to delete.
---@param AbsolutePath string
---@return boolean
function UModManager:DeleteModPack(AbsolutePath) end

---The UI must resolve a reference the same way loading does, so a mod whose folder was renamed or whose pin
---came from another machine is not shown as missing while the game loads it. No log, because UI code
---resolves on every refresh.
---@param Reference FModReference
---@return UMod
function UModManager:FindDiscoveredMod(Reference) end

---@return UModManager
function UModManager.Get() end

---The player's own packs (re-enumerated on every call, since files can appear while the game runs)
---merged with the packs shipped by discovered mods, sorted alphabetically by DisplayName.
---@return TArray<FModPackFile>
function UModManager:GetAvailableModPacks() end

---@return TArray<FEnabledModEntry>
function UModManager:GetEnabledEntries() end

---@return EEnabledModsPhase
function UModManager:GetEnabledModsPhase() end

---Subscribed-but-not-yet-installed items, refreshed by the last Rescan()/discovery pass.
---@return TArray<FWorkshopPendingItem>
function UModManager:GetPendingWorkshopItems() end

---@return boolean
function UModManager:IsGameInitialized() end

---True when the mod is installed and in the applied enabled list, whether or not its scripts loaded.
---@param Id string
---@return boolean
function UModManager:IsModEnabled(Id) end

---True from the moment the main.lua of the mod has fully run (its top level, SetupContent and OnLoad) until
---its scripts are unloaded. A mod that is enabled but failed to load cannot be interoperated with, so
---reporting it as present would make dependent mods fail in a confusing way.
---@param Id string
---@return boolean
function UModManager:IsModLoaded(Id) end

------- Steam Workshop consumption ----
---@return boolean
function UModManager:IsSteamAvailable() end

---Every rule lives in GetModIdProblem, which makes it the single authority for mod id validity.
---@param Id string
---@return boolean
function UModManager.IsValidModId(Id) end

---Non-empty, no path separators, no '..', no character the file system rejects, no trailing dot or
---space, not a Windows reserved device name. Unbounded in length; Unicode is allowed.
---@param Name string
---@return boolean
function UModManager.IsValidModPackFileName(Name) end

---@param AbsolutePath string
---@param OutReferences TArray<FModReference> @[out, modified in place]
---@return boolean
function UModManager:LoadModPack(AbsolutePath, OutReferences) end

---Absolute path of the player mod pack file a display name maps to. Does not validate the name.
---@param DisplayName string
---@return string
function UModManager.MakePlayerModPackPath(DisplayName) end

---@param NewCulture string
function UModManager:OnCultureSet(NewCulture) end

---Live query of the current user's published items (fileId + title + modid KV tag), for the uploader UI
---to pick an update target from.
---@param OnComplete fun(bSuccess: boolean, Items: TArray<FOwnedWorkshopItem>)
function UModManager:QueryOwnPublishedItems(OnComplete) end

---Requests the applied enabled list again, the way SetEnabledMods requests a changed one, so every enabled mod
---unloads and loads again. Lets a mod author run edited scripts of a Main Module, which cannot reload on its own.
function UModManager:ReloadEnabledMods() end

---Re-runs mod discovery across all sources. Safe to call while mods are enabled; an enabled mod whose
---disk copy vanished stays enabled in memory (its LoadedMods entry is untouched) and becomes a missing
---placeholder in EnabledEntries; it is never auto-disabled.
function UModManager:Rescan() end

---@param AbsolutePath string
---@param References TArray<FModReference>
---@return boolean
function UModManager:SaveModPack(AbsolutePath, References) end

---Live server query for items tagged with modid == Id, ranked by unique subscriptions. Always returns a
---candidate list for the player to choose from; never auto-picks or auto-subscribes.
---@param Id string
---@param OnComplete fun(bSuccess: boolean, Candidates: TArray<FWorkshopModCandidate>)
function UModManager:SearchWorkshopForModId(Id, OnComplete) end

---Requests NewList as the enabled mods. It is applied in the main menu map, which this opens, before any actor of
---that map exists, and then persisted to Saved/EnabledMods.json. Refused while the mods are not running or a list
---is being applied. A list identical to the applied one cancels a request still waiting. A later request replaces
---one still waiting.
---@param NewList TArray<FEnabledModEntry>
function UModManager:SetEnabledMods(NewList) end

---@param FileId string
---@param OnComplete fun(bSuccess: boolean, FileId: string)
function UModManager:SubscribeToWorkshopItem(FileId, OnComplete) end

---Starts polling FileId's download state and broadcasting it on OnWorkshopDownloadProgressUpdated
---until Steam reports the item installed. Widgets read that delegate; they never query Steam themselves.
---@param FileId string
function UModManager:TrackWorkshopDownload(FileId) end

---@param FileId string
---@param OnComplete fun(bSuccess: boolean, FileId: string)
function UModManager:UnsubscribeFromWorkshopItem(FileId, OnComplete) end

---Pure. Returns issues found in Proposed (missing/circular/duplicate deps, version and game-version mismatches).
---@param Proposed TArray<FEnabledModEntry>
---@return TArray<FModOrderIssue>
function UModManager:ValidateModList(Proposed) end

