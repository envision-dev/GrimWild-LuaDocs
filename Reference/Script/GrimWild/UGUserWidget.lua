---@meta
---Base class for every widget of the game.
---@class UGUserWidget : UUserWidget, UObjectScriptRoot
---@field public WidgetScripts TArray<string> @Changing it at runtime is a debugging aid only: a CDO is never reloaded, so the change outlives the enabled mods that made it.
---@field private DynamicState FDynamicState
UGUserWidget = {}

---Runs once, right after the widget's scripts are created and before its required BindWidget fields are checked: a widget whose class has no Blueprint designer tree builds its tree and fills those fields here. Bind tooltips here too, since the engine reads them when it first builds the widget's Slate.
---Overridable from Object Scripts: function This.BuildWidgetTree() end
function UGUserWidget:BuildWidgetTree() end

---The script instance of this object whose require path is Path, or nil when the object has no such script. A function read from it runs as that instance: what it subscribes or schedules ends with that instance. Fields read and written through it are the instance's own. Once the object is destroyed, any use of it raises an error. It does not keep the object alive.
---@param Path string @The require path of the script, in any letter case.
---@return table|nil
function UGUserWidget:GetScript(Path) end

---The functions of UGUserWidget that an object script can override; its Super holds them.
---@class UGUserWidget__Hooks
local UGUserWidget__Hooks = {}

---Runs once, right after the widget's scripts are created and before its required BindWidget fields are checked: a widget whose class has no Blueprint designer tree builds its tree and fills those fields here. Bind tooltips here too, since the engine reads them when it first builds the widget's Slate.
---Overridable from Object Scripts: function This.BuildWidgetTree() end
function UGUserWidget__Hooks.BuildWidgetTree() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
---Overridable from Object Scripts: function This.Construct() end
function UGUserWidget__Hooks.Construct() end

---Called when a widget is no longer referenced causing the slate resource to destroyed.  Just like
---Construct this event can be called multiple times.
---Overridable from Object Scripts: function This.Destruct() end
function UGUserWidget__Hooks.Destruct() end

---Executes some portion of the ubergraph.
---Overridable from Object Scripts: function This.ExecuteUbergraph(EntryPoint) end
---@param EntryPoint integer @The entry point to start code execution at.
function UGUserWidget__Hooks.ExecuteUbergraph(EntryPoint) end

---Gets a value indicating if the widget is interactive.
---Overridable from Object Scripts: function This.IsInteractable() end
---@return boolean
function UGUserWidget__Hooks.IsInteractable() end

---If focus is gained on on this widget or on a child widget and this widget is added
---to the focus path, and wasn't previously part of it, this event is called.
---Overridable from Object Scripts: function This.OnAddedToFocusPath(InFocusEvent) end
---@param InFocusEvent FFocusEvent @FocusEvent
function UGUserWidget__Hooks.OnAddedToFocusPath(InFocusEvent) end

---Called when an analog value changes on a button that supports analog
---Overridable from Object Scripts: function This.OnAnalogValueChanged(MyGeometry, InAnalogInputEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param InAnalogInputEvent FAnalogInputEvent @Analog Event
---@return FEventReply
function UGUserWidget__Hooks.OnAnalogValueChanged(MyGeometry, InAnalogInputEvent) end

---Called when an animation has either played all the way through or is stopped
---Overridable from Object Scripts: function This.OnAnimationFinished(Animation) end
---@param Animation UWidgetAnimation @The animation that has finished playing
function UGUserWidget__Hooks.OnAnimationFinished(Animation) end

---Called when an animation is started.
---Overridable from Object Scripts: function This.OnAnimationStarted(Animation) end
---@param Animation UWidgetAnimation @the animation that started
function UGUserWidget__Hooks.OnAnimationStarted(Animation) end

---Called when the user cancels the drag operation, typically when they simply release the mouse button after
---beginning a drag operation, but failing to complete the drag.
---Overridable from Object Scripts: function This.OnDragCancelled(PointerEvent, Operation) end
---@param PointerEvent FPointerEvent @Last mouse event from when the drag was canceled.
---@param Operation UDragDropOperation @The drag operation that was canceled.
function UGUserWidget__Hooks.OnDragCancelled(PointerEvent, Operation) end

---Called when Slate detects that a widget started to be dragged.
---Overridable from Object Scripts: function This.OnDragDetected(MyGeometry, PointerEvent, Operation) end
---@param MyGeometry FGeometry
---@param PointerEvent FPointerEvent @MouseMove that triggered the drag
---@param Operation UDragDropOperation @[out, modified in place] The drag operation that was detected.
function UGUserWidget__Hooks.OnDragDetected(MyGeometry, PointerEvent, Operation) end

---Called during drag and drop when the drag enters the widget.
---Overridable from Object Scripts: function This.OnDragEnter(MyGeometry, PointerEvent, Operation) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param PointerEvent FPointerEvent @The mouse event from when the drag entered the widget.
---@param Operation UDragDropOperation @The drag operation that entered the widget.
function UGUserWidget__Hooks.OnDragEnter(MyGeometry, PointerEvent, Operation) end

---Called during drag and drop when the drag leaves the widget.
---Overridable from Object Scripts: function This.OnDragLeave(PointerEvent, Operation) end
---@param PointerEvent FPointerEvent @The mouse event from when the drag left the widget.
---@param Operation UDragDropOperation @The drag operation that entered the widget.
function UGUserWidget__Hooks.OnDragLeave(PointerEvent, Operation) end

---Called during drag and drop when the the mouse is being dragged over a widget.
---Overridable from Object Scripts: function This.OnDragOver(MyGeometry, PointerEvent, Operation) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param PointerEvent FPointerEvent @The mouse event from when the drag occurred over the widget.
---@param Operation UDragDropOperation @The drag operation over the widget.
---@return boolean
function UGUserWidget__Hooks.OnDragOver(MyGeometry, PointerEvent, Operation) end

---Called when the user is dropping something onto a widget.  Ends the drag and drop operation, even if no widget handles this.
---Overridable from Object Scripts: function This.OnDrop(MyGeometry, PointerEvent, Operation) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param PointerEvent FPointerEvent @The mouse event from when the drag occurred over the widget.
---@param Operation UDragDropOperation @The drag operation over the widget.
---@return boolean
function UGUserWidget__Hooks.OnDrop(MyGeometry, PointerEvent, Operation) end

---Called when this widget loses focus.  This event does not bubble.
---Overridable from Object Scripts: function This.OnFocusLost(InFocusEvent) end
---@param InFocusEvent FFocusEvent @FocusEvent
function UGUserWidget__Hooks.OnFocusLost(InFocusEvent) end

---Called when keyboard focus is given to this widget.  This event does not bubble.
---Overridable from Object Scripts: function This.OnFocusReceived(MyGeometry, InFocusEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param InFocusEvent FFocusEvent @FocusEvent
---@return FEventReply
function UGUserWidget__Hooks.OnFocusReceived(MyGeometry, InFocusEvent) end

---Called once only at game time on non-template instances.
---While Construct/Destruct pertain to the underlying Slate, this is called only once for the UUserWidget.
---If you have one-time things to establish up-front (like binding callbacks to events on BindWidget properties), do so here.
---Overridable from Object Scripts: function This.OnInitialized() end
function UGUserWidget__Hooks.OnInitialized() end

---Called after a character is entered while this widget has focus
---Overridable from Object Scripts: function This.OnKeyChar(MyGeometry, InCharacterEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param InCharacterEvent FCharacterEvent @Character event
---@return FEventReply
function UGUserWidget__Hooks.OnKeyChar(MyGeometry, InCharacterEvent) end

---Called after a key (keyboard, controller, ...) is pressed when this widget has focus (this event bubbles if not handled)
---Overridable from Object Scripts: function This.OnKeyDown(MyGeometry, InKeyEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param InKeyEvent FKeyEvent @Key event
---@return FEventReply
function UGUserWidget__Hooks.OnKeyDown(MyGeometry, InKeyEvent) end

---Called after a key (keyboard, controller, ...) is released when this widget has focus
---Overridable from Object Scripts: function This.OnKeyUp(MyGeometry, InKeyEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param InKeyEvent FKeyEvent @Key event
---@return FEventReply
function UGUserWidget__Hooks.OnKeyUp(MyGeometry, InKeyEvent) end

---Called when motion is detected (controller or device)
---e.g. Someone tilts or shakes their controller.
---Overridable from Object Scripts: function This.OnMotionDetected(MyGeometry, InMotionEvent) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param InMotionEvent FMotionEvent
---@return FEventReply
function UGUserWidget__Hooks.OnMotionDetected(MyGeometry, InMotionEvent) end

---Called when a mouse button is double clicked.  Override this in derived classes.
---Overridable from Object Scripts: function This.OnMouseButtonDoubleClick(InMyGeometry, InMouseEvent) end
---@param InMyGeometry FGeometry @Widget geometry
---@param InMouseEvent FPointerEvent @Mouse button event
---@return FEventReply
function UGUserWidget__Hooks.OnMouseButtonDoubleClick(InMyGeometry, InMouseEvent) end

---The system calls this method to notify the widget that a mouse button was pressed within it. This event is bubbled.
---Overridable from Object Scripts: function This.OnMouseButtonDown(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
---@return FEventReply
function UGUserWidget__Hooks.OnMouseButtonDown(MyGeometry, MouseEvent) end

---The system calls this method to notify the widget that a mouse button was release within it. This event is bubbled.
---Overridable from Object Scripts: function This.OnMouseButtonUp(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
---@return FEventReply
function UGUserWidget__Hooks.OnMouseButtonUp(MyGeometry, MouseEvent) end

---Called when mouse capture is lost if it was owned by this widget.
---Overridable from Object Scripts: function This.OnMouseCaptureLost() end
function UGUserWidget__Hooks.OnMouseCaptureLost() end

---The system will use this event to notify a widget that the cursor has entered it. This event is NOT bubbled.
---Overridable from Object Scripts: function This.OnMouseEnter(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
function UGUserWidget__Hooks.OnMouseEnter(MyGeometry, MouseEvent) end

---The system will use this event to notify a widget that the cursor has left it. This event is NOT bubbled.
---Overridable from Object Scripts: function This.OnMouseLeave(MouseEvent) end
---@param MouseEvent FPointerEvent @Information about the input event
function UGUserWidget__Hooks.OnMouseLeave(MouseEvent) end

---The system calls this method to notify the widget that a mouse moved within it. This event is bubbled.
---Overridable from Object Scripts: function This.OnMouseMove(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
---@return FEventReply
function UGUserWidget__Hooks.OnMouseMove(MyGeometry, MouseEvent) end

---Called when the mouse wheel is spun. This event is bubbled.
---Overridable from Object Scripts: function This.OnMouseWheel(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent @Mouse event
---@return FEventReply
function UGUserWidget__Hooks.OnMouseWheel(MyGeometry, MouseEvent) end

---Overridable from Object Scripts: function This.OnPaint(Context) end
---@param Context FPaintContext @[out, modified in place]
function UGUserWidget__Hooks.OnPaint(Context) end

---Called after a key (keyboard, controller, ...) is pressed when this widget or a child of this widget has focus
---If a widget handles this event, OnKeyDown will *not* be passed to the focused widget.
---This event is primarily to allow parent widgets to consume an event before a child widget processes
---it and it should be used only when there is no better design alternative.
---Overridable from Object Scripts: function This.OnPreviewKeyDown(MyGeometry, InKeyEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param InKeyEvent FKeyEvent @Key event
---@return FEventReply
function UGUserWidget__Hooks.OnPreviewKeyDown(MyGeometry, InKeyEvent) end

---Just like OnMouseButtonDown, but tunnels instead of bubbling.
---If this event is handled, OnMouseButtonDown will not be sent.
---Use this event sparingly as preview events generally make UIs more
---difficult to reason about.
---Overridable from Object Scripts: function This.OnPreviewMouseButtonDown(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
---@return FEventReply
function UGUserWidget__Hooks.OnPreviewMouseButtonDown(MyGeometry, MouseEvent) end

---If focus is lost on on this widget or on a child widget and this widget is
---no longer part of the focus path.
---Overridable from Object Scripts: function This.OnRemovedFromFocusPath(InFocusEvent) end
---@param InFocusEvent FFocusEvent @FocusEvent
function UGUserWidget__Hooks.OnRemovedFromFocusPath(InFocusEvent) end

---Called when a touchpad touch is ended (finger lifted)
---Overridable from Object Scripts: function This.OnTouchEnded(MyGeometry, InTouchEvent) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param InTouchEvent FPointerEvent @The touch event generated
---@return FEventReply
function UGUserWidget__Hooks.OnTouchEnded(MyGeometry, InTouchEvent) end

---Called when a touchpad force has changed (user pressed down harder or let up)
---Overridable from Object Scripts: function This.OnTouchForceChanged(MyGeometry, InTouchEvent) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param InTouchEvent FPointerEvent @The touch event generated
---@return FEventReply
function UGUserWidget__Hooks.OnTouchForceChanged(MyGeometry, InTouchEvent) end

---Called when the user performs a gesture on trackpad. This event is bubbled.
---Overridable from Object Scripts: function This.OnTouchGesture(MyGeometry, GestureEvent) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param GestureEvent FPointerEvent @gesture event
---@return FEventReply
function UGUserWidget__Hooks.OnTouchGesture(MyGeometry, GestureEvent) end

---Called when a touchpad touch is moved  (finger moved)
---Overridable from Object Scripts: function This.OnTouchMoved(MyGeometry, InTouchEvent) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param InTouchEvent FPointerEvent @The touch event generated
---@return FEventReply
function UGUserWidget__Hooks.OnTouchMoved(MyGeometry, InTouchEvent) end

---Called when a touchpad touch is started (finger down)
---Overridable from Object Scripts: function This.OnTouchStarted(MyGeometry, InTouchEvent) end
---@param MyGeometry FGeometry @The geometry of the widget receiving the event.
---@param InTouchEvent FPointerEvent @The touch event generated
---@return FEventReply
function UGUserWidget__Hooks.OnTouchStarted(MyGeometry, InTouchEvent) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---Overridable from Object Scripts: function This.PreConstruct(IsDesignTime) end
---@param IsDesignTime boolean
function UGUserWidget__Hooks.PreConstruct(IsDesignTime) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---Overridable from Object Scripts: function This.Tick(MyGeometry, InDeltaTime) end
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function UGUserWidget__Hooks.Tick(MyGeometry, InDeltaTime) end

