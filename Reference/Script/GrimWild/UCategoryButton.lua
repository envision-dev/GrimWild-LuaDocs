---@meta
---Button widget for UI category selection.
---@class UCategoryButton : UGUserWidget
---@field public B_Content UGButton @BindWidget
---@field public MyCategoryAssetId FPrimaryAssetId @Set in UMG designer to preview and configure this button. Also assigned at runtime via Init().
---@field public OnPressed MulticastDelegate|fun(CategoryName: string)
UCategoryButton = {}

---Overridable from Object Scripts: function This.K2_Init() end
function UCategoryButton:K2_Init() end

function UCategoryButton:OnButtonPressed() end

---@param bInSelected boolean
function UCategoryButton:SwitchSelection(bInSelected) end

---The functions of UCategoryButton that an object script can override; its Super holds them.
---@class UCategoryButton__Hooks : UGUserWidget__Hooks
local UCategoryButton__Hooks = {}

---Overridable from Object Scripts: function This.K2_Init() end
function UCategoryButton__Hooks.K2_Init() end

