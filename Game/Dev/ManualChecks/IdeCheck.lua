-- M1 of Docs/ObjectScriptsManualChecks.md. Open this file in the IDE after Generate IntelliSense; never run it.
-- Each numbered step names the line to work on.

-- Step 1: type "This." at the end of the empty line below line A, then "Super." on the next line.
local This, Super = WorldObjectScript(UTempTest_ObjectScripts_SubObject) { Count = 1 } -- line A


-- Step 2: hover "Compute" in the line below.
function This.Compute(Value) return Super.Compute(Value) end

-- Step 3: type "Super." at the end of each empty line below lines B, C, D and E.
local WObj, WObjSuper = WorldObjectScript(UWorldObject) {} -- line B

local Comp, CompSuper = WorldObjectScript(URenderComponent) {} -- line C

local Win, WinSuper = WidgetScript(UGWindow) {} -- line D

local Opt, OptSuper = AssetScript(UOptionData) {} -- line E


-- Step 4: hover "Title" in the line below.
local Bound = UTempTest_ObjectScripts_BoundWidget.Title

-- Step 5: look at the line below for a warning or error underline.
local Made = UWidgetLib.CreateUserWidget(UGWindow)
