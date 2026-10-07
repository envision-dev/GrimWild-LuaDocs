---@meta
---When to render the Focus Brush for widgets that have user focus. Based on the EFocusCause.
---@class ERenderFocusRule
---@field public Always ERenderFocusRule [0] Focus Brush will always be rendered for widgets that have user focus.
---@field public NonPointer ERenderFocusRule [1] Focus Brush will be rendered for widgets that have user focus not set based on pointer causes.
---@field public NavigationOnly ERenderFocusRule [2] Focus Brush will be rendered for widgets that have user focus only if the focus was set by navigation.
---@field public Never ERenderFocusRule [3] Focus Brush will not be rendered.
ERenderFocusRule = {}
