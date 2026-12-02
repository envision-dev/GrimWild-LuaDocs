---@meta
---An object that keeps a dynamic state. UDynamicStateLib reads and writes the state through the handle GetStateHandle returns.
---@class UDynamicStateHolder : UInterface
UDynamicStateHolder = {}

---Returns a handle to the dynamic state of this object. UDynamicStateLib reads and writes the state through it.
---@return FDynamicStateHandle
function UDynamicStateHolder:GetStateHandle() end

