---@meta
---@class UTempTest_ObjectScripts_Widget : UGUserWidget
UTempTest_ObjectScripts_Widget = {}

---Overridable from Object Scripts: function This.Adjust(Value) end
---@param Value FIntPoint @[out, modified in place]
function UTempTest_ObjectScripts_Widget:Adjust(Value) end

---Overridable from Object Scripts: function This.Compute(Value) end
---@param Value integer
---@return integer
function UTempTest_ObjectScripts_Widget:Compute(Value) end

---Overridable from Object Scripts: function This.Names() end
---@return TArray<string>
function UTempTest_ObjectScripts_Widget:Names() end

---@param Entry string
function UTempTest_ObjectScripts_Widget:Record(Entry) end

---The functions of UTempTest_ObjectScripts_Widget that an object script can override; its Super holds them.
---@class UTempTest_ObjectScripts_Widget__Hooks : UGUserWidget__Hooks
local UTempTest_ObjectScripts_Widget__Hooks = {}

---Overridable from Object Scripts: function This.Adjust(Value) end
---@param Value FIntPoint @[out, modified in place]
function UTempTest_ObjectScripts_Widget__Hooks.Adjust(Value) end

---Overridable from Object Scripts: function This.Compute(Value) end
---@param Value integer
---@return integer
function UTempTest_ObjectScripts_Widget__Hooks.Compute(Value) end

---Overridable from Object Scripts: function This.Names() end
---@return TArray<string>
function UTempTest_ObjectScripts_Widget__Hooks.Names() end

