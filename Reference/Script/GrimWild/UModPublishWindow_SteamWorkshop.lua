---@meta
---Fullscreen dialog of UModPublisher_SteamWorkshop. Collects what only the player knows; the publisher decides
---everything else, including what blocks the Publish button.
---@class UModPublishWindow_SteamWorkshop : UGUserWidget, UTranslatedWidget
---@field protected TB_ModName UGTextBlock @BindWidget
---@field protected TB_Version UGTextBlock @BindWidget
---@field protected TB_BuildState UGTextBlock @BindWidget
---@field protected TB_BuiltAt UGTextBlock @BindWidget
---@field protected ETB_FileId UGEditableTextBox @BindWidget Empty creates a new item.
---@field protected ETB_ChangeNote UGEditableTextBoxMultiLine @BindWidget
---@field protected VisibilityRow UWidget @BindWidget Shown only while ETB_FileId is empty: an update never changes the visibility the item has on Steam.
---@field protected CB_Visibility UGComboBoxKey @BindWidget
---@field protected PB_Upload UProgressBar @BindWidget Shown only while uploading.
---@field protected B_Publish UGButton @BindWidget
---@field protected I_PublishBlocker UGImage @BindWidget Visible when Publish is blocked; eats the click, and its tooltip lists every reason.
---@field protected B_Cancel UGButton @BindWidget
---@field protected Publisher UModPublisher_SteamWorkshop
UModPublishWindow_SteamWorkshop = {}

---@return UWidget
function UModPublishWindow_SteamWorkshop:GetPublishBlockerTooltip() end

function UModPublishWindow_SteamWorkshop:OnCancelPressed() end

---@param NewText string
function UModPublishWindow_SteamWorkshop:OnChangeNoteTextChanged(NewText) end

---@param NewText string
function UModPublishWindow_SteamWorkshop:OnFileIdTextChanged(NewText) end

function UModPublishWindow_SteamWorkshop:OnPublishPressed() end

---The functions of UModPublishWindow_SteamWorkshop that an object script can override; its Super holds them.
---@class UModPublishWindow_SteamWorkshop__Hooks : UGUserWidget__Hooks
local UModPublishWindow_SteamWorkshop__Hooks = {}

