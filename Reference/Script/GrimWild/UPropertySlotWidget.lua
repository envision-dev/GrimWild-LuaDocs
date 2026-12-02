---@meta
---@class UPropertySlotWidget : UGUserWidget, UGFilterableElement
---@field protected DataBinding UPropertySlotDataBinding
---@field protected SlotStyle UPropertySlotStyle
---@field public Overlay UOverlay @BindWidget ── Existing layout widgets ───────────────────────────────────────────────
---@field public BG UImage @BindWidget Background shown on hover and used for the copy/paste flash.
---@field public AccentBar UImage @BindWidgetOptional
---@field public TB_Name UGTextBlock @BindWidgetOptional
---@field public Content UBorder @BindWidget
---@field public B_Reset UButton @BindWidgetOptional
---@field public NameContainer UBorder @BindWidget ── Structural containers ─────────────────────────────────────────────────
---@field public ResetContainer UBorder @BindWidget
---@field public ActionsContainer UHorizontalBox @BindWidgetOptional
---@field public IndentSpacer USpacer @BindWidget
---@field public VB_Outer UVerticalBox @BindWidget
---@field public B_CollapseToggle UButton @BindWidgetOptional ── Group / container controls ────────────────────────────────────────────
---@field public B_Add UButton @BindWidgetOptional
---@field public B_Clear UButton @BindWidgetOptional
---@field public VB_Body UVerticalBox @BindWidgetOptional
---@field public Mode EPropertySlotMode @── Mode & depth ─────────────────────────────────────────────────────────
---@field public SlotDepth integer
---@field public MyPriority number
---@field public OnPropertyValueChanged MulticastDelegate|fun(NewValue: string)
---@field private HostWidget TWeakObjectPtr<UUserWidget>
---@field private ParentSlot TWeakObjectPtr<UPropertySlotWidget>
UPropertySlotWidget = {}

---/ Internal widget commit callbacks
---@param bNewState boolean
function UPropertySlotWidget:CheckBox_OnCheckStateChanged(bNewState) end

---@param Color FLinearColor
function UPropertySlotWidget:Color_OnColorCommitted(Color) end

function UPropertySlotWidget:Color_OnCopyRequested() end

---@param SelectedItem string
---@param SelectionType ESelectInfo
function UPropertySlotWidget:ComboBoxName_OnItemSelected(SelectedItem, SelectionType) end

---@param SelectedItem string
---@param SelectionType ESelectInfo
function UPropertySlotWidget:ComboBoxString_OnItemSelected(SelectedItem, SelectionType) end

---@return UWidget
function UPropertySlotWidget:GetContentWidget() end

---@return string
function UPropertySlotWidget:GetVisibleTypeName() end

---@param InDataBinding UPropertySlotDataBinding
---@param InVisibleName FEText
---@param InDescription? FEText @[default: ()]
---@param OverriddenStyle? UPropertySlotStyle @[default: None]
---@param bForceReadOnly? boolean @[default: false]
---@param InPriority? number @[default: 0.000000]
function UPropertySlotWidget:InitializeProperty(InDataBinding, InVisibleName, InDescription, OverriddenStyle, bForceReadOnly, InPriority) end

---@param SelectedKey FInputChord
function UPropertySlotWidget:InputKeySelector_OnItemSelected(SelectedKey) end

function UPropertySlotWidget:OnAddClicked() end

function UPropertySlotWidget:OnClearClicked() end

function UPropertySlotWidget:OnCollapseToggleClicked() end

---@param NewValue string
function UPropertySlotWidget:OnNewValueSet_Func(NewValue) end

function UPropertySlotWidget:OnValueReset_Func() end

---@param InDepth integer
function UPropertySlotWidget:SetSlotDepth(InDepth) end

function UPropertySlotWidget:Slider_OnValueCommitted() end

---@param NewValue number
function UPropertySlotWidget:SliderSpin_OnValueCommitted(NewValue) end

---@param NewValue number
function UPropertySlotWidget:SpinBox_OnValueChanged(NewValue) end

---@param NewValue number
---@param CommitMethod ETextCommit
function UPropertySlotWidget:SpinBox_OnValueCommitted(NewValue, CommitMethod) end

function UPropertySlotWidget:SyncVisualValue() end

---@param Text string
---@param CommitMethod ETextCommit
function UPropertySlotWidget:TextBox_OnTextCommitted(Text, CommitMethod) end

---@param Value FVector2D
function UPropertySlotWidget:Vector2D_OnValueCommitted(Value) end

---@param Value FLinearColor
function UPropertySlotWidget:Vector4_OnValueCommitted(Value) end

---@param Value FVector
function UPropertySlotWidget:Vector_OnValueCommitted(Value) end

---The functions of UPropertySlotWidget that an object script can override; its Super holds them.
---@class UPropertySlotWidget__Hooks : UGUserWidget__Hooks
local UPropertySlotWidget__Hooks = {}

