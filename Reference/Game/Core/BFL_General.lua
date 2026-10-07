---@meta
---@class BFL_General_C : UBlueprintFunctionLibrary
BFL_General_C = {}

---Format: #RRGGBB
---@param Clr FLinearColor
---@param __WorldContext UObject
---@return string Str
function BFL_General_C.ColorToWebHex(Clr, __WorldContext) end

---Removes possible quotes; replaces invalid slashes. Returns a valid filepath ending with \
---@param Path string
---@param __WorldContext UObject
---@return string CorrectPath
BFL_General_C["Fix Filepath"] = function(Path, __WorldContext) end

---@param __WorldContext UObject
---@param gGameInstance UGGameInstance @[out, modified in place]
BFL_General_C["Get G Game Instance"] = function(__WorldContext, gGameInstance) end

---@param __WorldContext UObject
---@param GGameMode AGGameMode @[out, modified in place]
BFL_General_C["Get G Game Mode"] = function(__WorldContext, GGameMode) end

---@param __WorldContext UObject
---@param Settings UGGameUserSettings @[out, modified in place]
BFL_General_C["Get G Game User Settings"] = function(__WorldContext, Settings) end

---@param __WorldContext UObject
---@param PC AGPlayerController @[out, modified in place]
BFL_General_C["Get G Player Controller"] = function(__WorldContext, PC) end

---@param __WorldContext UObject
---@param GPlayerPawn AGPlayerPawn @[out, modified in place]
BFL_General_C["Get G Player Pawn"] = function(__WorldContext, GPlayerPawn) end

---@param __WorldContext UObject
---@return UHUDBase
BFL_General_C["Get HUD Base"] = function(__WorldContext) end

---@param __WorldContext UObject
---@param PC APlayerController @[out, modified in place]
BFL_General_C["Get Player Controller (Static)"] = function(__WorldContext, PC) end

---@param __WorldContext UObject
---@return BP_PlaytestScene_C
function BFL_General_C.GetPlaytestActor(__WorldContext) end

---@param A number
---@param __WorldContext UObject
---@return number
BFL_General_C["Negate Float"] = function(A, __WorldContext) end

---Removes possible quotes from the start and the end of the given string
---@param InStr string
---@param __WorldContext UObject
---@return string OutStr
function BFL_General_C.RemoveQuotes(InStr, __WorldContext) end

