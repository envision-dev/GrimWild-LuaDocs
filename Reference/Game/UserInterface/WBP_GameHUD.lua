---@meta
---@class WBP_GameHUD_C : UGameHUD
---@field public B_LuaScripts UGButton
---@field public B_Menu UGButton
---@field public B_PhotoMode UGButton
---@field public GButton UGButton
---@field public GButton_1 UGButton
---@field public GButton_2 UGButton
---@field public GButton_3 UGButton
---@field public GButton_4 UGButton
---@field public GButton_5 UGButton
---@field public GButton_6 UGButton
---@field public TB_CellUnderCursor UGTextBlock
---@field public WBP_LevelChange WBP_LevelChange_C
---@field public WBP_PlaceBlocks WBP_PlaceBlocks_C
---@field public WBP_SpawnHeater WBP_SpawnHeater_C
---@field public AtlasesWindow WBP_Atlases_C
---@field public AssetViewerWindow WBP_AssetViewer_C
---@field public SpriteEditorWindow WBP_OSE_InGame_C
---@field public LuaScriptingWindow UObject
---@field public LuaTestWindow WBP_Lua_DevScripts_C
---@field public WidgetInspectorWindow WBP_WidgetInspector_C
WBP_GameHUD_C = {}

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_B_LuaScripts_K2Node_ComponentBoundEvent_7_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_B_Menu_K2Node_ComponentBoundEvent_10_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_B_PhotoMode_K2Node_ComponentBoundEvent_8_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_GButton_1_K2Node_ComponentBoundEvent_1_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_GButton_2_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_GButton_3_K2Node_ComponentBoundEvent_3_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_GButton_4_K2Node_ComponentBoundEvent_4_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_GButton_5_K2Node_ComponentBoundEvent_5_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_GButton_6_K2Node_ComponentBoundEvent_6_OnButtonReleasedEvent__DelegateSignature() end

function WBP_GameHUD_C:BndEvt__WBP_GameHUD_GButton_K2Node_ComponentBoundEvent_0_OnButtonReleasedEvent__DelegateSignature() end

---@param BufferName string
---@param PlaytestScene BP_PlaytestScene_C
---@param CellIndex integer
---@return boolean bSuccess
---@return string Str
function WBP_GameHUD_C:GatherBufferInfo(BufferName, PlaytestScene, CellIndex) end

function WBP_GameHUD_C:GenerateTextUnderCursor() end

---@return UWidget
function WBP_GameHUD_C:Get_B_Menu_ToolTipWidget() end

---@return UWidget
function WBP_GameHUD_C:Get_B_PhotoMode_ToolTipWidget() end

---@return UWidget
function WBP_GameHUD_C:GetToolTipWidget() end

---@return UWidget
function WBP_GameHUD_C:GetToolTipWidget_0() end

---@return UWidget
function WBP_GameHUD_C:GetToolTipWidget_1() end

---@param Item string
---@return UWidget
function WBP_GameHUD_C:OnGenerateItemWidget(Item) end

---@param Item string
---@return UWidget
function WBP_GameHUD_C:OnGenerateWidget(Item) end

---@param CellIndex integer
---@return string Str
function WBP_GameHUD_C:TextUnderCursor_GetBufferValues(CellIndex) end

---Ticks this widget.  Override in derived classes, but always call the parent implementation.
---@param MyGeometry FGeometry @The space allotted for this widget
---@param InDeltaTime number @Real time passed since last tick
function WBP_GameHUD_C:Tick(MyGeometry, InDeltaTime) end

