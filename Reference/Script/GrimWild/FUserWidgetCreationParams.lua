---@meta
---Parameters of every function that creates a widget of a class, such as UWidgetLib::CreateUserWidget().
---@class FUserWidgetCreationParams : Struct
---@field public IndividualScripts TArray<string> @Require paths of widget scripts run by this widget only, after the scripts of its class, in this order.
---@field public Name string @A name for the widget that stays the same across game sessions. Empty gives a generated name.
FUserWidgetCreationParams = {}
