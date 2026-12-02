---@meta
---Tooltip widget that displays a text body with an optional fade-in animation.
---@class UTextTooltip : UGUserWidget
---@field protected TB_Body UGTextBlock @BindWidget
---@field protected FadeInCurve UCurveFloat
UTextTooltip = {}

---The functions of UTextTooltip that an object script can override; its Super holds them.
---@class UTextTooltip__Hooks : UGUserWidget__Hooks
local UTextTooltip__Hooks = {}

