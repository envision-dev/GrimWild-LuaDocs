---@meta
---Player task object. Used as template object in UPlayerTaskData. Instantiated for in-game use.
---@class UPlayerTask : UWorldObject
---@field public CurrentStatus boolean
---@field public MyWidget UUserWidget
---@field public WidgetClass TSubclassOf<UUserWidget>
UPlayerTask = {}

---NOTE: runs only when CurrentStatus == true.
---@param DeltaTime number
function UPlayerTask:DispatchTick(DeltaTime) end

---Made for playtest only. BPs are stupid enough to forbid us from calling WorldContext functions from UObjects (even though they have valid GetWorld()...)
---@return AGPlayerPawn
function UPlayerTask:GetPlayerPawn_Test() end

---Overridable from Object Scripts: function This.OnStatusChanged(bNowCurrentTask) end
---@param bNowCurrentTask boolean
function UPlayerTask:OnStatusChanged(bNowCurrentTask) end

---Overridable from Object Scripts: function This.PostSetup() end
function UPlayerTask:PostSetup() end

function UPlayerTask:Setup() end

---Overridable from Object Scripts: function This.Tick(DeltaTime) end
---@param DeltaTime number
function UPlayerTask:Tick(DeltaTime) end

---The functions of UPlayerTask that an object script can override; its Super holds them.
---@class UPlayerTask__Hooks : UWorldObject__Hooks
local UPlayerTask__Hooks = {}

---Overridable from Object Scripts: function This.OnStatusChanged(bNowCurrentTask) end
---@param bNowCurrentTask boolean
function UPlayerTask__Hooks.OnStatusChanged(bNowCurrentTask) end

---Overridable from Object Scripts: function This.PostSetup() end
function UPlayerTask__Hooks.PostSetup() end

---Overridable from Object Scripts: function This.Tick(DeltaTime) end
---@param DeltaTime number
function UPlayerTask__Hooks.Tick(DeltaTime) end

