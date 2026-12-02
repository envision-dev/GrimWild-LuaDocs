---@meta
---Single fullscreen fork dialog serving every fork entry point: the standalone fork button in
---UModProjectsWindow (no preselection) and the per-slot Fork action in UModsWindow and
---UModProjectsWindow (preselected source).
---@class UForkModOptionsWindow : UGUserWidget
---@field protected SearchBox USearchBox @BindWidget
---@field protected ML_Candidates UModList @BindWidget
---@field protected ETB_NewName UGEditableTextBox @BindWidget
---@field protected ETB_NewId UGEditableTextBox @BindWidget
---@field protected B_Fork UGButton @BindWidget
---@field protected B_Cancel UGButton @BindWidget
---@field protected I_ForkBlocker UGImage @BindWidget Visible when Fork is blocked; eats the click, and its tooltip lists every reason the input is refused.
---@field protected Forker UModForker @Held while a fork operation is in progress; non-null doubles as the busy guard on B_Fork.
---@field public OnCloseRequested MulticastDelegate|fun()
UForkModOptionsWindow = {}

---@return UWidget
function UForkModOptionsWindow:GetForkBlockerTooltip() end

---@return boolean
function UForkModOptionsWindow:IsIdValid() end

---@return boolean
function UForkModOptionsWindow:IsNameValid() end

function UForkModOptionsWindow:OnCancelPressed() end

---@param bSuccess boolean
---@param ResultPath string
function UForkModOptionsWindow:OnForkerCompleted(bSuccess, ResultPath) end

function UForkModOptionsWindow:OnForkPressed() end

---@param NewText string
function UForkModOptionsWindow:OnNewIdTextChanged(NewText) end

---@param NewText string
function UForkModOptionsWindow:OnNewNameTextChanged(NewText) end

---@param SearchText string
function UForkModOptionsWindow:OnSearchTextChanged(SearchText) end

---@param InSlot UModSlot
function UForkModOptionsWindow:OnSlotCreated(InSlot) end

---@param InSlot UModListSlotBase
function UForkModOptionsWindow:OnSlotSelected(InSlot) end

---Fired on every validity re-evaluation so UMG can color the id/name fields.
---Overridable from Object Scripts: function This.OnValidityChanged() end
function UForkModOptionsWindow:OnValidityChanged() end

---Clears the name field, the selection, and fills ML_Candidates with every discovered mod from every
---source (including LocalProject: forking a fork is legal by design).
function UForkModOptionsWindow:Open() end

---Opens, then preselects the candidate slot matching Source. An unresolvable Source is an ERROR:
---the caller just produced it from a live slot.
---@param Source FModReference
function UForkModOptionsWindow:OpenForSource(Source) end

---The functions of UForkModOptionsWindow that an object script can override; its Super holds them.
---@class UForkModOptionsWindow__Hooks : UGUserWidget__Hooks
local UForkModOptionsWindow__Hooks = {}

---Fired on every validity re-evaluation so UMG can color the id/name fields.
---Overridable from Object Scripts: function This.OnValidityChanged() end
function UForkModOptionsWindow__Hooks.OnValidityChanged() end

