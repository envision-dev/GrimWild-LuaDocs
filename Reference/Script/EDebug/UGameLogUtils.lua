---@meta
---@class UGameLogUtils : UBlueprintFunctionLibrary
UGameLogUtils = {}

---@param Timer FDebugTimer
---@return number
function UGameLogUtils.GetDebugTimerDuration(Timer) end

---@param Timer FDebugTimer
---@return string
function UGameLogUtils.GetDebugTimerDurationFormatted(Timer) end

---Log a message that only exists in !UE_BUILD_SHIPPING builds (EDebug log verbosity)
---@param InMessage string
---@param InCategory EGameLogCategory
function UGameLogUtils.LogDebugMessage(InMessage, InCategory) end

---@param InMessage string
---@param InCategory EGameLogCategory
function UGameLogUtils.LogMessage(InMessage, InCategory) end

---@param Timer FDebugTimer @[out, modified in place]
function UGameLogUtils.ResetDebugTimer(Timer) end

---@param Timer FDebugTimer @[out, modified in place]
function UGameLogUtils.StartDebugTimer(Timer) end

---@param Timer FDebugTimer @[out, modified in place]
function UGameLogUtils.StopDebugTimer(Timer) end

