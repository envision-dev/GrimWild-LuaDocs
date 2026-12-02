---@meta
---@class EEnabledModsPhase
---@field public Startup EEnabledModsPhase [0] Before the enabled mods first load.
---@field public LoadingMods EEnabledModsPhase [1] Mods register what they add and their main modules run OnLoad; no content exists.
---@field public LoadingContent EEnabledModsPhase [2] Assets load.
---@field public Running EEnabledModsPhase [3] From OnEnabledModsLoaded until OnPreEnabledModsUnload; the only phase where scripts may create content.
---@field public UnloadingContent EEnabledModsPhase [4] Assets unload.
---@field public UnloadingMods EEnabledModsPhase [5] The scripts of the mods unload and what the mods registered is removed.
---@field public ShuttingDown EEnabledModsPhase [6] The session ends; scripts may skip their cleanup.
EEnabledModsPhase = {}
