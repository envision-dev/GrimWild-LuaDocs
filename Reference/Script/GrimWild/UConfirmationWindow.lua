---@meta
---Modal confirmation dialog.
---Delegate contract: exactly one of OnConfirmedAction / OnCancelledAction fires, exactly once,
---no matter how the window disappears. Player input fires the matching delegate; every other
---removal path (programmatic RemoveFromParent, parent widget teardown, viewport destruction)
---fires OnCancelledAction as a fallback. There is no silent-close path, so callers may safely
---drive asynchronous flows from these delegates without their own timeout or watchdog.
---Anyone adding a new way to dismiss this window must preserve that guarantee.
---@class UConfirmationWindow : UGUserWidget
---@field protected TB_MainText UGTextBlock @BindWidget
---@field protected B_Confirm UButton @BindWidget
---@field protected B_Cancel UButton @BindWidget
UConfirmationWindow = {}

function UConfirmationWindow:OnCancelClicked() end

function UConfirmationWindow:OnConfirmClicked() end

---The functions of UConfirmationWindow that an object script can override; its Super holds them.
---@class UConfirmationWindow__Hooks : UGUserWidget__Hooks
local UConfirmationWindow__Hooks = {}

