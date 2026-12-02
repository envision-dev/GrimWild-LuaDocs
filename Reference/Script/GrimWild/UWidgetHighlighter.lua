---@meta
---Overlay widget that draws a visible border around a selected widget in the Widget Inspector.
---@class UWidgetHighlighter : UGUserWidget
---@field public RootCanvas UCanvasPanel @BindWidget
---@field public HighlightBorder UBorder @BindWidget
UWidgetHighlighter = {}

---The functions of UWidgetHighlighter that an object script can override; its Super holds them.
---@class UWidgetHighlighter__Hooks : UGUserWidget__Hooks
local UWidgetHighlighter__Hooks = {}

