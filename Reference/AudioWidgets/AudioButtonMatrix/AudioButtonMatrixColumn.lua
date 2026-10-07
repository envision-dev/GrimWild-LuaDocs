---@meta
---@class AudioButtonMatrixColumn_C : UUserWidget
---@field public ButtonVerticalBox UVerticalBox
AudioButtonMatrixColumn_C = {}

---@param AudioButtonToggle AudioButtonToggle_C
function AudioButtonMatrixColumn_C:AddButton(AudioButtonToggle) end

function AudioButtonMatrixColumn_C:ClearButtons() end

---@param Index integer
---@param Button AudioButtonToggle_C @[out, modified in place]
function AudioButtonMatrixColumn_C:GetButtonAt(Index, Button) end

---@param ChildButtons TArray<AudioButtonToggle_C> @[out, modified in place]
function AudioButtonMatrixColumn_C:GetButtons(ChildButtons) end

---@return integer NumButtons
function AudioButtonMatrixColumn_C:GetNumButtons() end

