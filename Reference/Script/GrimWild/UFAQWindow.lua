---@meta
---@class UFAQWindow : UGUserWidget
---@field protected B_Close UGButton @BindWidget
---@field protected SearchBox USearchBox @BindWidget
---@field protected SB_Categories UGScrollBox @BindWidget
---@field protected WS_Content UWidgetSwitcher @BindWidget
---@field protected SelectedCategory string
UFAQWindow = {}

---@param SearchString string
function UFAQWindow:FilterOptions(SearchString) end

function UFAQWindow:OnClosePressed() end

---@param InCategoryName string
function UFAQWindow:SwitchCategory(InCategoryName) end

---The functions of UFAQWindow that an object script can override; its Super holds them.
---@class UFAQWindow__Hooks : UGUserWidget__Hooks
local UFAQWindow__Hooks = {}

