---@meta
---@class EModBuildState
---@field public NotBuilt EModBuildState [0] No mod has been built from the project.
---@field public OtherMod EModBuildState [1] The folder the project builds into holds a mod with another id, or one whose manifest cannot be read.
---@field public Outdated EModBuildState [2] The project has changed since the mod was built, or the mod does not record what it was built from.
---@field public UpToDate EModBuildState [3] The mod matches the project.
EModBuildState = {}
