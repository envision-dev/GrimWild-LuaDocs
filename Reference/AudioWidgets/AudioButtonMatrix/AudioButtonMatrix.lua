---@meta
---@class AudioButtonMatrix_C : UUserWidget
---@field public HorizontalButtonBox UHorizontalBox
---@field public TitleText UTextBlock
---@field public DisplayName string
---@field public Tooltip string
---@field public Values TArray<string>
---@field public NumColumns integer @Number of rows in matrix. If non-positive, set to 1.
---@field public ExclusiveSelection boolean
---@field public OnMultiSelectionChanged MulticastDelegate|fun(SelectedButtons: TArray<AudioButtonToggle_C>)
---@field public OnExclusiveSelectionChanged MulticastDelegate|fun(Selection: AudioButtonToggle_C)
---@field public LastExclusive AudioButtonToggle_C
AudioButtonMatrix_C = {}

---@param Text string
---@param ColumnIndex integer
---@param ButtonEnabled boolean
---@param Button AudioButtonToggle_C @[out, modified in place]
function AudioButtonMatrix_C:AddAudioButton(Text, ColumnIndex, ButtonEnabled, Button) end

---Called after the underlying slate widget is constructed.  Depending on how the slate object is used
---this event may be called multiple times due to adding and removing from the hierarchy.
---If you need a true called-once-when-created event, use OnInitialized.
function AudioButtonMatrix_C:Construct() end

function AudioButtonMatrix_C:CreateStubButtons() end

---@param ColumnIndex integer
---@param MatrixColumn AudioButtonMatrixColumn_C @[out, modified in place]
function AudioButtonMatrix_C:GetOrAddVerticalBox(ColumnIndex, MatrixColumn) end

---@param Selection AudioButtonToggle_C
function AudioButtonMatrix_C:OnExclusiveSelectionChanged__DelegateSignature(Selection) end

---@param SelectedButtons TArray<AudioButtonToggle_C> @[out, modified in place]
function AudioButtonMatrix_C:OnMultiSelectionChanged__DelegateSignature(SelectedButtons) end

---Called by both the game and the editor.  Allows users to run initial setup for their widgets to better preview
---the setup in the designer and since generally that same setup code is required at runtime, it's called there
---as well.
---WARNING**
---This is intended purely for cosmetic updates using locally owned data, you can not safely access any game related
---state, if you call something that doesn't expect to be run at editor time, you may crash the editor.
---In the event you save the asset with blueprint code that causes a crash on evaluation.  You can turn off
---PreConstruct evaluation in the Widget Designer settings in the Editor Preferences.
---@param IsDesignTime boolean
function AudioButtonMatrix_C:PreConstruct(IsDesignTime) end

---@param Button AudioButtonToggle_C
function AudioButtonMatrix_C:SetButtonDeselected_EventPrivate(Button) end

---@param Button AudioButtonToggle_C
function AudioButtonMatrix_C:SetButtonSelected_EventPrivate(Button) end

---@param Button AudioButtonToggle_C
function AudioButtonMatrix_C:SetButtonSelectedPrivate(Button) end

---@param Row integer
---@param Column integer
function AudioButtonMatrix_C:SetSelected(Row, Column) end

---@param Index integer
function AudioButtonMatrix_C:SetSelectedByArrayIndex(Index) end

---@param NewSelection AudioButtonToggle_C
---@param ReportDeselected boolean
function AudioButtonMatrix_C:SetSelectionChangedPrivate(NewSelection, ReportDeselected) end

