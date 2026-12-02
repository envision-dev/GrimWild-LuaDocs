---@meta
---@class EModPublishStage
---@field public Idle EModPublishStage [0] The window waits for the player.
---@field public Confirming EModPublishStage [1] A confirmation window is open.
---@field public QueryingItem EModPublishStage [2] Steam is asked about the target item.
---@field public Uploading EModPublishStage [3]
EModPublishStage = {}
