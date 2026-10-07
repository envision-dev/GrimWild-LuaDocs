---@meta
---@class AudioButtonToggle_C : UUserWidget
---@field public Button01 UButton
---@field public LeftBoxBottom UImage
---@field public LeftBoxTop UImage
---@field public LeftCurveBottom UImage
---@field public LeftCurveTop UImage
---@field public RightBoxBottom UImage
---@field public RightBoxTop UImage
---@field public RightCurveBottom UImage
---@field public RightCurveTop UImage
---@field public TextBorder UBorder
---@field public ValueText UTextBlock
---@field public WidgetSwitchLeftBottom UWidgetSwitcher
---@field public WidgetSwitchLeftTop UWidgetSwitcher
---@field public WidgetSwitchRightCurveBottom UWidgetSwitcher
---@field public WidgetSwitchRightCurveTop UWidgetSwitcher
---@field public OnSelected MulticastDelegate|fun(Button: AudioButtonToggle_C)
---@field public TextValue string
---@field public TextColor FSlateColor
---@field public TextColorSelected FSlateColor
---@field public BackgroundColor FLinearColor
---@field public BackgroundColorSelected FLinearColor
---@field public OnDeselected MulticastDelegate|fun(Button: AudioButtonToggle_C)
---@field public CurveTopLeft boolean
---@field public CurveTopRight boolean
---@field public CurveBottomLeft boolean
---@field public CurveBottomRight boolean
---@field public Selected boolean
AudioButtonToggle_C = {}

function AudioButtonToggle_C:BndEvt__Button01_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function AudioButtonToggle_C:Construct() end

---@return boolean IsSelected
function AudioButtonToggle_C:GetIsSelected() end

---@param Button AudioButtonToggle_C
function AudioButtonToggle_C:OnDeselected__DelegateSignature(Button) end

---@param Button AudioButtonToggle_C
function AudioButtonToggle_C:OnSelected__DelegateSignature(Button) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function AudioButtonToggle_C:PreConstruct(IsDesignTime) end

function AudioButtonToggle_C:RefreshCorners() end

---@param NewColor FLinearColor
function AudioButtonToggle_C:SetBackgroundColor(NewColor) end

function AudioButtonToggle_C:SetDeselected() end

---@param ReportEvent boolean
function AudioButtonToggle_C:SetSelected(ReportEvent) end

