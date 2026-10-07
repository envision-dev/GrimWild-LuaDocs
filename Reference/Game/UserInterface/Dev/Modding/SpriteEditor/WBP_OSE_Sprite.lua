---@meta
---@class WBP_OSE_Sprite_C : UUserWidget
---@field public PivotPoint UImage
---@field public Sprite UImage
---@field public SpriteMesh UImage
---@field public ValidContent UCanvasPanel
---@field public WidgetSwitcher_1 UWidgetSwitcher
---@field public bShowSockets boolean
---@field public Scale number
---@field public SocketWidgets TArray<WBP_OSE_SocketVisual_C>
---@field public CachedSpriteBrush UObject
---@field public bDrag boolean
---@field public DragPrevPos FVector2D
WBP_OSE_Sprite_C = {}

---@return WBP_SpriteEditor_C
function WBP_OSE_Sprite_C:GetOuterSpriteEditor() end

---@param InSprite FObjectSprite
---@param Scale number
---@param bShowSockets boolean
---@param PreviewOffset FVector2D
function WBP_OSE_Sprite_C:Init(InSprite, Scale, bShowSockets, PreviewOffset) end

---@param Sprite FObjectSprite
function WBP_OSE_Sprite_C:Init_ProcessSpriteImage(Sprite) end

function WBP_OSE_Sprite_C:InitInvalid() end

---@param Sockets TMap<string, FSpriteSocket>
---@param PreviewOffset FVector2D
function WBP_OSE_Sprite_C:InitSockets(Sockets, PreviewOffset) end

---The system calls this method to notify the widget that a mouse button was pressed within it. This event is bubbled.
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
---@return FEventReply
function WBP_OSE_Sprite_C:OnMouseButtonDown(MyGeometry, MouseEvent) end

---The system calls this method to notify the widget that a mouse button was release within it. This event is bubbled.
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
---@return FEventReply
function WBP_OSE_Sprite_C:OnMouseButtonUp(MyGeometry, MouseEvent) end

---The system will use this event to notify a widget that the cursor has left it. This event is NOT bubbled.
---@param MouseEvent FPointerEvent @Information about the input event
function WBP_OSE_Sprite_C:OnMouseLeave(MouseEvent) end

---Called when the mouse wheel is spun. This event is bubbled.
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent @Mouse event
---@return FEventReply
function WBP_OSE_Sprite_C:OnMouseWheel(MyGeometry, MouseEvent) end

---@param bVisible boolean
function WBP_OSE_Sprite_C:SwitchPivotPoint(bVisible) end

---@param bVisible boolean
function WBP_OSE_Sprite_C:SwitchSpriteMesh(bVisible) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_OSE_Sprite_C:Tick(MyGeometry, InDeltaTime) end

