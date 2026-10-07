---@meta
---@class WBP_PropertySlot_C : UPropertySlotWidget
---@field public BG UImage
---@field public Image_2 UImage
---@field public Image_3 UImage
---@field public bNeedsToBeVisible boolean
---@field public bForceVisibility boolean
---@field public FlashAlpha number
---@field public Flash_WasPaste boolean
---@field public BGColor FLinearColor
WBP_PropertySlot_C = {}

---@return UWidget
function WBP_PropertySlot_C:Get_TB_Name_ToolTipWidget() end

---@param bWasPaste boolean
function WBP_PropertySlot_C:OnCopyPasteFlash(bWasPaste) end

---The system will use this event to notify a widget that the cursor has entered it. This event is NOT bubbled.
---@param MyGeometry FGeometry @The Geometry of the widget receiving the event
---@param MouseEvent FPointerEvent @Information about the input event
function WBP_PropertySlot_C:OnMouseEnter(MyGeometry, MouseEvent) end

---The system will use this event to notify a widget that the cursor has left it. This event is NOT bubbled.
---@param MouseEvent FPointerEvent @Information about the input event
function WBP_PropertySlot_C:OnMouseLeave(MouseEvent) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function WBP_PropertySlot_C:PreConstruct(IsDesignTime) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_PropertySlot_C:Tick(MyGeometry, InDeltaTime) end

