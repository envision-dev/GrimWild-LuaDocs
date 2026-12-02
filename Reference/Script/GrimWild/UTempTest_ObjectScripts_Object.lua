---@meta
---The world object class the fixture scripts are written for. One ordered list of entries rather than a counter per
---event: most assertions are about the order in which C++ implementations and script hooks ran.
---@class UTempTest_ObjectScripts_Object : UWorldObject
UTempTest_ObjectScripts_Object = {}

---Returns Value plus one. Test I05 compares this description on the class entry and on the hook class entry.
---Overridable from Object Scripts: function This.Compute(Value) end
---@param Value integer
---@return integer
function UTempTest_ObjectScripts_Object:Compute(Value) end

---Overridable from Object Scripts: function This.Fill(Value, OutValue) end
---@param Value integer
---@return integer OutValue
function UTempTest_ObjectScripts_Object:Fill(Value) end

---Overridable from Object Scripts: function This.LateEvent() end
function UTempTest_ObjectScripts_Object:LateEvent() end

---Overridable from Object Scripts: function This.Notify(Value) end
---@param Value integer
function UTempTest_ObjectScripts_Object:Notify(Value) end

---Overridable from Object Scripts: function This.Query() end
---@return integer
function UTempTest_ObjectScripts_Object:Query() end

---@param Entry string
function UTempTest_ObjectScripts_Object:Record(Entry) end

---Overridable from Object Scripts: function This.TestEvent() end
function UTempTest_ObjectScripts_Object:TestEvent() end

---The functions of UTempTest_ObjectScripts_Object that an object script can override; its Super holds them.
---@class UTempTest_ObjectScripts_Object__Hooks : UWorldObject__Hooks
local UTempTest_ObjectScripts_Object__Hooks = {}

---Returns Value plus one. Test I05 compares this description on the class entry and on the hook class entry.
---Overridable from Object Scripts: function This.Compute(Value) end
---@param Value integer
---@return integer
function UTempTest_ObjectScripts_Object__Hooks.Compute(Value) end

---Overridable from Object Scripts: function This.Fill(Value, OutValue) end
---@param Value integer
---@return integer OutValue
function UTempTest_ObjectScripts_Object__Hooks.Fill(Value) end

---Overridable from Object Scripts: function This.LateEvent() end
function UTempTest_ObjectScripts_Object__Hooks.LateEvent() end

---Overridable from Object Scripts: function This.Notify(Value) end
---@param Value integer
function UTempTest_ObjectScripts_Object__Hooks.Notify(Value) end

---Overridable from Object Scripts: function This.Query() end
---@return integer
function UTempTest_ObjectScripts_Object__Hooks.Query() end

---Overridable from Object Scripts: function This.TestEvent() end
function UTempTest_ObjectScripts_Object__Hooks.TestEvent() end

