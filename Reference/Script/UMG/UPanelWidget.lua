---@meta
---The base class for all UMG panel widgets.  Panel widgets layout a collection of child widgets.
---@class UPanelWidget : UWidget
---@field protected Slots TArray<UPanelSlot> @The slots in the widget holding the child widgets of this panel.
UPanelWidget = {}

---Adds a new child widget to the container.  Returns the base slot type,
---requires casting to turn it into the type specific to the container.
---@param Content UWidget
---@return UPanelSlot
function UPanelWidget:AddChild(Content) end

---Remove all child widgets from the panel widget.
function UPanelWidget:ClearChildren() end

---Gets all widgets in the container
---@return TArray<UWidget>
function UPanelWidget:GetAllChildren() end

---Gets the widget at an index.
---@param Index integer @The index of the widget.
---@return UWidget
function UPanelWidget:GetChildAt(Index) end

---Gets the index of a specific child widget
---@param Content UWidget
---@return integer
function UPanelWidget:GetChildIndex(Content) end

---Gets number of child widgets in the container.
---@return integer
function UPanelWidget:GetChildrenCount() end

---Returns true if there are any child widgets in the panel
---@return boolean
function UPanelWidget:HasAnyChildren() end

---Returns true if panel contains this widget
---@param Content UWidget
---@return boolean
function UPanelWidget:HasChild(Content) end

---Removes a specific widget from the container.
---@param Content UWidget
---@return boolean
function UPanelWidget:RemoveChild(Content) end

---Removes a child by it's index.
---@param Index integer
---@return boolean
function UPanelWidget:RemoveChildAt(Index) end

---Adds a widget as a child at the given index, moving the children from that index on one place along. The index of the last child plus one appends. A widget that has a parent is taken from it first.
---@param Index integer @From 0.
---@param Content UWidget
---@return UPanelSlot|nil @The slot of the new child, or nil when the index is out of range or the panel takes no more children.
function UPanelWidget:InsertChildAt(Index, Content) end

---Moves a child of this panel to the given index, keeping its slot and every setting of it.
---@param Index integer @From 0.
---@param Child UWidget
---@return boolean @False when the widget is not a child of this panel or the index is out of range.
function UPanelWidget:ShiftChild(Index, Child) end

---Puts a widget in place of the child at the given index. The new child takes over the slot with every setting of it, and the old child is left without a parent.
---@param Index integer @From 0.
---@param Content UWidget @A widget that is already a child of this panel is refused; use ShiftChild for it.
---@return boolean @False when the index is out of range or the widget is already a child of this panel.
function UPanelWidget:ReplaceChildAt(Index, Content) end

---Puts a widget in place of a child of this panel, like ReplaceChildAt.
---@param CurrentChild UWidget
---@param NewChild UWidget
---@return boolean @False when CurrentChild is not a child of this panel or NewChild already is.
function UPanelWidget:ReplaceChild(CurrentChild, NewChild) end

---Puts the only child of this panel in the panel's place, undoing WrapWithPanel. The child takes over the panel's slot with every setting of it, and the panel is left without a parent and without children. The root of a widget tree can be unwrapped only in BuildWidgetTree, before the widget is built.
---@return boolean @False when the panel does not hold exactly one child, or has no parent and is not a root that can still change.
function UPanelWidget:Unwrap() end
