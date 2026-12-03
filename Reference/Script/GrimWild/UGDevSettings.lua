---@meta
---Settings for Grim Wild game module
---@class UGDevSettings : UDeveloperSettings
---@field public MainMenuMap TSoftObjectPtr<UWorld>
---@field public GameplayMap TSoftObjectPtr<UWorld>
---@field public LoadingScreenClass TSoftClassPtr<ULoadingScreen>
---@field public ColorPickerClass TSoftClassPtr<UColorPicker>
---@field public ColorPickerFullscreenWindowClass TSoftClassPtr<UColorPickerFullscreenWindow> @Fullscreen window wrapping a color picker, for widgets that open one on demand.
---@field public ScriptKindIcons TMap<ELuaScriptKind, TSoftObjectPtr<UIcon>> @Kept here rather than in one widget, so every place that shows a script shows the same icon for its kind.
---@field public MaxVisibleSystemMessages integer
---@field public SystemMessageDuration number
---@field public AssetTypeTraits TMap<FPrimaryAssetType, FAssetTypeTraits>
---@field public ModEditorWindows TMap<EModEditorWindowType, TSoftClassPtr<UModEditorWindowBase>>
---@field public PropertySlotWidgetClass TSoftClassPtr<UPropertySlotWidget>
---@field public PropertySlotWidget_OptionLockedInGameplayMapClass TSoftClassPtr<UUserWidget>
---@field public PropertySlotWidget_Color TSoftClassPtr<UPropertySlotWidget_Color>
---@field public PropertySlotElementActionsClass TSoftClassPtr<UPropertySlotElementActions>
---@field public PropertySlotHoverColor FLinearColor @Background of a hovered slot; a flash fades back to it.
---@field public PropertySlotAccentColor FLinearColor @Collapse toggle tint while a descendant property slot is hovered.
---@field public PropertySlotFlashColor_Copy FLinearColor
---@field public PropertySlotFlashColor_Paste FLinearColor
---@field public PropertySlotFlashColor_Rejected FLinearColor @A copy or paste that did not happen: no value to copy, a read-only slot, or clipboard text that does not fit.
---@field public PropertySlotFlashSeconds number @Time for a flash to fade back to the hover color.
---@field public CategoryButtonClass TSoftClassPtr<UCategoryButton>
---@field public GlobalMatParamCollection TSoftObjectPtr<UMaterialParameterCollection>
---@field public LevelLightOverlay TSoftObjectPtr<UMaterialInterface> @Material used for visual light overlay on levels
---@field public Noise_LF TSoftObjectPtr<UTexture> @Low-frequency Perlin, RGB channels with different seeds
---@field public Noise_MF TSoftObjectPtr<UTexture> @Mid-frequency Perlin, RGB channels with different seeds
---@field public Noise_HF TSoftObjectPtr<UTexture> @High-frequency Perlin, RGB channels with different seeds
---@field public Test_VAssetsToAdd TArray<FTest_VAssetToAdd> @Key = VAsset Id; Value = absolute path to the raw data file (including extension)
UGDevSettings = {}

---Get Settings object
---@return UGDevSettings
function UGDevSettings.Get() end

