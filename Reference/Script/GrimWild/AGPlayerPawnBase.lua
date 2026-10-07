---@meta
---Lua side (bind custom lua code to it)
---@class AGPlayerPawnBase : APawn, UDebugInterface
---@field public OnLeftMouseAction MulticastDelegate|fun(Event: EInputEvent) @Note: handles Game input, not UI interaction (e.g. pressing a UI button won't fire it)
---@field public OnRightMouseAction MulticastDelegate|fun(Event: EInputEvent) @Note: handles Game input, not UI interaction (e.g. pressing a UI button won't fire it)
---@field public OnMiddleMouseAction MulticastDelegate|fun(Event: EInputEvent) @Note: handles Game input, not UI interaction (e.g. pressing a UI button won't fire it)
---@field public OnEscapeAction MulticastDelegate|fun(Event: EInputEvent)
---@field public OnShiftAction MulticastDelegate|fun(Event: EInputEvent)
---@field public OnCtrlAction MulticastDelegate|fun(Event: EInputEvent)
---@field public OnAltAction MulticastDelegate|fun(Event: EInputEvent)
AGPlayerPawnBase = {}

---@return boolean
function AGPlayerPawnBase:IsAltPressed() end

---@return boolean
function AGPlayerPawnBase:IsCtrlPressed() end

---Note: handles Game input, not UI interaction (e.g. pressing a UI button won't fire it)
---@return boolean
function AGPlayerPawnBase:IsLeftMousePressed() end

---@return boolean
function AGPlayerPawnBase:IsMiddleMousePressed() end

---Note: handles Game input, not UI interaction (e.g. pressing a UI button won't fire it)
---@return boolean
function AGPlayerPawnBase:IsRightMousePressed() end

---@return boolean
function AGPlayerPawnBase:IsShiftPressed() end

