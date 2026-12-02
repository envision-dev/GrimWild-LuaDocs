---@meta
---@class USystemMessageList : UGUserWidget
---@field protected VB_Messages UVerticalBox @BindWidget
---@field protected MessageWidgetClass TSubclassOf<USystemMessageWidget>
---@field private ReusableWidgets TArray<USystemMessageWidget>
USystemMessageList = {}

---The functions of USystemMessageList that an object script can override; its Super holds them.
---@class USystemMessageList__Hooks : UGUserWidget__Hooks
local USystemMessageList__Hooks = {}

