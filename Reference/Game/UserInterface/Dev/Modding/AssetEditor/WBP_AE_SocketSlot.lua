---@meta
---@class WBP_AE_SocketSlot_C : UUserWidget
---@field public B_Background UGBorder
WBP_AE_SocketSlot_C = {}

---Called when Slate detects that a widget started to be dragged.
---@param MyGeometry FGeometry
---@param PointerEvent FPointerEvent @MouseMove that triggered the drag
---@param Operation UDragDropOperation @[out, modified in place] The drag operation that was detected.
function WBP_AE_SocketSlot_C:OnDragDetected(MyGeometry, PointerEvent, Operation) end

---Called when the user is dropping something onto a widget.  Ends the drag and drop operation, even if no widget handles this.
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param PointerEvent FPointerEvent @The mouse event from when the drag occurred over the widget.
---@param Operation UDragDropOperation @The drag operation over the widget.
---@return boolean
function WBP_AE_SocketSlot_C:OnDrop(MyGeometry, PointerEvent, Operation) end

---The system calls this method to notify the widget that a mouse button was pressed within it. This event is bubbled.
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
---@return FEventReply
function WBP_AE_SocketSlot_C:OnMouseButtonDown(MyGeometry, MouseEvent) end

