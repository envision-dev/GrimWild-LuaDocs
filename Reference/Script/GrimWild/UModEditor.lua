---@meta
---Root widget for the Mod Editor. Manages mod editor windows and tabs.
---@class UModEditor : UUserWidget
---@field protected B_Close UGButton
---@field protected BasicInfo UModEditor_BasicInfo
---@field protected B_Package UGButton
---@field protected I_PackageBlocker UGImage
---@field protected Packager UModPackager @Non-null doubles as the busy guard on B_Package.
UModEditor = {}

---@return UWidget
function UModEditor:GetPackageBlockerTooltip() end

---@return UMod
function UModEditor:GetProjectMod() end

---@return FModReference
function UModEditor:GetProjectReference() end

---@return boolean
function UModEditor:IsDirty() end

function UModEditor:OnBasicInfoStateChanged() end

function UModEditor:OnCloseConfirmed() end

function UModEditor:OnClosePressed() end

function UModEditor:OnPackagePressed() end

---@param bSuccess boolean
---@param ResultPath string
function UModEditor:OnPackagerCompleted(bSuccess, ResultPath) end

