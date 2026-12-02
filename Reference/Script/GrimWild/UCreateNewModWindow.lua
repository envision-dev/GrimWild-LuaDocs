---@meta
---Dialog for creating a new mod project. Created on demand by its owner and destroyed on close.
---@class UCreateNewModWindow : UGUserWidget
---@field protected ETB_Id UGEditableTextBox @BindWidget
---@field protected ETB_Name UGEditableTextBox @BindWidget
---@field protected B_Create UGButton @BindWidget
---@field protected B_Cancel UGButton @BindWidget
---@field protected I_CreateBlocker UGImage @BindWidget Visible when Create is blocked; eats the click, and its tooltip lists every reason the input is refused.
---@field protected Creator UModCreator @Held while a create operation is in progress; non-null doubles as the busy guard on B_Create.
---@field public OnCloseRequested MulticastDelegate|fun()
UCreateNewModWindow = {}

---@return UWidget
function UCreateNewModWindow:GetCreateBlockerTooltip() end

---@return boolean
function UCreateNewModWindow:IsIdValid() end

---@return boolean
function UCreateNewModWindow:IsNameValid() end

function UCreateNewModWindow:OnCancelPressed() end

function UCreateNewModWindow:OnCreatePressed() end

---@param bSuccess boolean
---@param ResultPath string
function UCreateNewModWindow:OnCreatorCompleted(bSuccess, ResultPath) end

---@param NewText string
function UCreateNewModWindow:OnIdTextChanged(NewText) end

---@param NewText string
function UCreateNewModWindow:OnNameTextChanged(NewText) end

---Fired on every validity re-evaluation so UMG can color the id/name fields.
---Overridable from Object Scripts: function This.OnValidityChanged() end
function UCreateNewModWindow:OnValidityChanged() end

function UCreateNewModWindow:Open() end

---The functions of UCreateNewModWindow that an object script can override; its Super holds them.
---@class UCreateNewModWindow__Hooks : UGUserWidget__Hooks
local UCreateNewModWindow__Hooks = {}

---Fired on every validity re-evaluation so UMG can color the id/name fields.
---Overridable from Object Scripts: function This.OnValidityChanged() end
function UCreateNewModWindow__Hooks.OnValidityChanged() end

