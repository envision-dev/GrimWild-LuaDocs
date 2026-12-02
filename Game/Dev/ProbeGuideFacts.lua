-- ProbeGuideFacts.lua, a complete one-shot script, in Content/Lua/Game/Dev/
-- Run it in the game map, from the console: lua.dofile Game.Dev.ProbeGuideFacts
-- Each case runs inside pcall, so one failure does not stop the others.
-- EXPECT_ERROR means the case passes only when the code raises an error.

local EXPECT_ERROR = {}

local Passed = 0
local Failed = 0

local function Describe(Value)
    if Value == EXPECT_ERROR then
        return "an error"
    end
    return tostring(Value)
end

local function Check(Name, Expected, Fn)
    local Ok, Got = pcall(Fn)

    local bPass
    if Expected == EXPECT_ERROR then
        bPass = not Ok
    else
        bPass = Ok and Got == Expected
    end

    if bPass then
        Passed = Passed + 1
        if Ok then
            LogInfo("PASS  " .. Name)
        else
            LogInfo("PASS  " .. Name .. "  [error: " .. tostring(Got) .. "]")
        end
    else
        Failed = Failed + 1
        local GotText = Ok and tostring(Got) or ("error: " .. tostring(Got))
        LogError("FAIL  " .. Name .. "  expected " .. Describe(Expected) .. ", got " .. GotText)
    end
end

LogInfo("==== Containers ====")

Check("TArray(\"\") holds strings", "string:abc", function()
    local Labels = TArray("")
    Labels:Add("abc")
    return type(Labels:Get(1)) .. ":" .. Labels:Get(1)
end)

Check("TArray(FVector) holds vectors", 3, function()
    local Positions = TArray(FVector)
    Positions:Add(FVector(1, 2, 3))
    return Positions:Get(1).Z
end)

Check("TSet(FVector) finds an equal vector", true, function()
    local Positions = TSet(FVector)
    Positions:Add(FVector(1, 2, 3))
    return Positions:Contains(FVector(1, 2, 3))
end)

Check("TArray(AActor) works as an Out Parameter", true, function()
    local Actors = TArray(AActor)
    UGameplayStatics.GetAllActorsOfClass(GetWorld(), AActor, Actors)
    return Actors:Num() > 0
end)

Check("TArray(APawn):Add takes an APawn read from TArray(AActor)", true, function()
    local Actors = TArray(AActor)
    UGameplayStatics.GetAllActorsOfClass(GetWorld(), AActor, Actors)
    local Pawns = TArray(APawn)
    for _, Actor in pairs(Actors) do
        if Actor:IsA(APawn) then
            Pawns:Add(Actor)
        end
    end
    return Pawns:Num() > 0
end)

Check("Arr[1] read raises", EXPECT_ERROR, function()
    local Counts = TArray(0)
    Counts:Add(1)
    return Counts[1]
end)

Check("ipairs on TArray raises", EXPECT_ERROR, function()
    local Counts = TArray(0)
    Counts:Add(1)
    for _ in ipairs(Counts) do
    end
    return true
end)

Check("TArray:Find on a miss returns nil", nil, function()
    local Counts = TArray(0)
    Counts:Add(1)
    return Counts:Find(99)
end)

Check("TArray:AddUnique of an existing element returns its index", 2, function()
    local Counts = TArray(0)
    Counts:Add(5)
    Counts:Add(7)
    return Counts:AddUnique(7)
end)

Check("TArray:RemoveItem returns how many were removed", 2, function()
    local Counts = TArray(0)
    Counts:Add(5)
    Counts:Add(7)
    Counts:Add(7)
    return Counts:RemoveItem(7)
end)

Check("TArray:Set out of range returns false", false, function()
    local Counts = TArray(0)
    Counts:Add(1)
    return Counts:Set(10, 1)
end)

Check("TArray:Set with true grows the array", 5, function()
    local Counts = TArray(0)
    Counts:Add(1)
    Counts:Set(5, 1, true)
    return Counts:Num()
end)

Check("TArray:Set at index 0 with true returns false", false, function()
    local Counts = TArray(0)
    return Counts:Set(0, 1, true)
end)

Check("TArray:Insert at Num() + 1 appends", 9, function()
    local Counts = TArray(0)
    Counts:Add(1)
    Counts:Insert(9, 2)
    return Counts:Get(2)
end)

Check("TArray:Append of another element type raises", EXPECT_ERROR, function()
    local Counts = TArray(0)
    Counts:Append(TArray(""))
    return true
end)

Check("TArray:Append of a TSet raises", EXPECT_ERROR, function()
    local Counts = TArray(0)
    Counts:Append(TSet(0))
    return true
end)

Check("TArray:Reserve(-1) returns false", false, function()
    local Counts = TArray(0)
    return Counts:Reserve(-1)
end)

Check("pairs on TSet gives the element as key and value", true, function()
    local Seen = TSet(0)
    Seen:Add(7)
    for Key, Value in pairs(Seen) do
        return Key == Value and Key == 7
    end
    return false
end)

Check("TMap:Find on a miss returns nil", nil, function()
    local Scores = TMap("", 0)
    Scores:Add("Alice", 3)
    return Scores:Find("Bob")
end)

Check("TMap:Remove on a miss returns false", false, function()
    local Scores = TMap("", 0)
    return Scores:Remove("Bob")
end)

LogInfo("==== Structs ====")

Check("FVector4(1) sets W to one", 1, function()
    return FVector4(1).W
end)

Check("FVector4(1) leaves Y at zero", 0, function()
    return FVector4(1).Y
end)

Check("FVector(1) fills all components", 1, function()
    return FVector(1).Z
end)

Check("2 * V raises", EXPECT_ERROR, function()
    return 2 * FVector(1, 1, 1)
end)

Check("V * 2 works", 2, function()
    return (FVector(1, 1, 1) * 2).X
end)

Check("V + W leaves V as it was", 1, function()
    local V = FVector(1, 1, 1)
    local Sum = V + FVector(1, 1, 1)
    return V.X
end)

Check("V:Add(W) changes V", 2, function()
    local V = FVector(1, 1, 1)
    V:Add(FVector(1, 1, 1))
    return V.X
end)

Check("Division by zero gives infinity", true, function()
    return (FVector(1, 1, 1) / 0).X == math.huge
end)

Check("CopyFrom() without an argument raises", EXPECT_ERROR, function()
    local V = FVector(1, 2, 3)
    V:CopyFrom()
    return true
end)

Check("A:Copy(B) returns B", true, function()
    local A = FVector(1, 2, 3)
    local B = FVector()
    return rawequal(A:Copy(B), B) and B.Z == 3
end)

Check("A:CopyFrom(B) returns A", true, function()
    local A = FVector()
    local B = FVector(1, 2, 3)
    return rawequal(A:CopyFrom(B), A) and A.Z == 3
end)

Check("== compares two structs by fields", true, function()
    return FVector(1, 2, 3) == FVector(1, 2, 3)
end)

Check("== between a struct and a number is false", false, function()
    return FVector(1, 2, 3) == 5
end)

Check("Assigning a struct gives a second name, not a copy", 9, function()
    local A = FVector(1, 2, 3)
    local B = A
    B.X = 9
    return A.X
end)

Check("Writing an unknown field raises", EXPECT_ERROR, function()
    local V = FVector(1, 2, 3)
    V.Postion = 5
    return true
end)

Check("Reading an unknown field returns nil", nil, function()
    local V = FVector(1, 2, 3)
    return V.Postion
end)

Check("Writing into a type name raises", EXPECT_ERROR, function()
    FVector.Helper = 1
    return true
end)

Check("Reading a property through a type name raises", EXPECT_ERROR, function()
    return FVector.X
end)

Check("Reading a constant through a type name works", true, function()
    return FColor.White ~= nil
end)

LogInfo("==== Numbers ====")

Check("A numeric string is accepted in a number field", 42, function()
    local V = FVector()
    V.X = "42"
    return V.X
end)

Check("A non-numeric string in a number field raises", EXPECT_ERROR, function()
    local V = FVector()
    V.X = "abc"
    return true
end)

Check("nil in a number field raises", EXPECT_ERROR, function()
    local V = FVector()
    V.X = nil
    return true
end)

Check("A fractional number in a whole-number field rounds", 4, function()
    local Point = FIntPoint()
    Point.X = 3.5
    return Point.X
end)

Check("math.tointeger(3.5) returns nil", nil, function()
    return math.tointeger(3.5)
end)

LogInfo("==== Classes ====")

Check("A class name is not equal to GetClass()", false, function()
    return GetWorld():GetClass() == UWorld
end)

Check("GetClass() equals StaticClass()", true, function()
    return GetWorld():GetClass() == UWorld.StaticClass()
end)

Check("IsA between two classes is false", false, function()
    return APawn:IsA(AActor)
end)

Check("IsChildOf between two classes is true", true, function()
    return APawn:IsChildOf(AActor)
end)

Check("IsChildOf on an object raises", EXPECT_ERROR, function()
    return GetPlayerPawn():IsChildOf(APawn)
end)

Check("GetDefaultObject on a class name works", true, function()
    return APawn:GetDefaultObject() ~= nil
end)

LogInfo("==== UObject Elements ====")

Check("A number in a UObject container raises", EXPECT_ERROR, function()
    local Actors = TArray(AActor)
    Actors:Add(5)
    return true
end)

Check("A destroyed actor in a UObject container is stored as empty", nil, function()
    local Actor = GetWorld():SpawnActor(AActor, FTransform())
    Actor:K2_DestroyActor()
    local Actors = TArray(AActor)
    Actors:Add(Actor)
    return Actors:Get(1)
end)

LogInfo("==== Timers ====")

Check("SetTimer with negative seconds raises", EXPECT_ERROR, function()
    SetTimer(-1, function() end)
    return true
end)

Check("SetTimer with a non-boolean Looping raises", EXPECT_ERROR, function()
    local Handle = SetTimer(10, function() end, 1)
    return true
end)

Check("Wait outside a routine raises", EXPECT_ERROR, function()
    Wait(1)
    return true
end)

Check("A routine runs before Routine() returns", true, function()
    local bRan = false
    Routine(function()
        bRan = true
    end)
    return bRan
end)

Check("Cancel twice is silent and stops the timer", false, function()
    local Handle = SetTimer(10, function() end)
    Handle:Cancel()
    Handle:Cancel()
    return Handle:IsPending()
end)

LogInfo("==== Delegates ====")

Check("The same function added twice gives one listener", 1, function()
    local Delegate = GetGameWorld().OnGameSpeedChanged
    local function OnSpeedChanged(NewTimeSpeed)
    end
    Delegate:Add(OnSpeedChanged)
    Delegate:Add(OnSpeedChanged)
    return Delegate:Remove(OnSpeedChanged)
end)

Check("Handle:Remove twice is silent", true, function()
    local Handle = GetGameWorld().OnGameSpeedChanged:Add(function(NewTimeSpeed) end)
    Handle:Remove()
    Handle:Remove()
    return true
end)

Check("A callback defined with a colon is refused", EXPECT_ERROR, function()
    local Holder = {}
    function Holder:OnSpeedChanged(NewTimeSpeed)
    end
    GetGameWorld().OnGameSpeedChanged:Add(Holder.OnSpeedChanged)
    return true
end)

LogInfo("==== Done: " .. Passed .. " passed, " .. Failed .. " failed ====")
