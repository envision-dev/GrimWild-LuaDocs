---@meta
---Why we haven't exposed the loading screen to the standalone module, loading at early phase:
---TL;DR: It was just quick to develop and debug; Moving to another module now can break everything.
---Long story: in LS, we use UMG widget and DeveloperSettings to store its reference. This probably won't work at game init.
---The easiest solution (if you'll ever need an initial loading screen): make another implementation of "initial loading screen", from scratch.
---Use plain MoviePlayer + Slate, make no UObject and DeveloperSettings references.
---@class ULoadingScreenManager : UGameInstanceSubsystem
---@field protected CurrentLoadingScreen ULoadingScreen
---@field public OnLoadingScreenStarted MulticastDelegate|fun()
---@field public OnLoadingScreenDestroyed MulticastDelegate|fun()
ULoadingScreenManager = {}

function ULoadingScreenManager.DestroyLoadingScreen() end

---@return ULoadingScreenManager
function ULoadingScreenManager.Get() end

---@return boolean
function ULoadingScreenManager.IsLoadingScreenRunning() end

---@param Type? ELoadingScreenType @[default: Fullscreen]
function ULoadingScreenManager.StartLoadingScreen(Type) end

