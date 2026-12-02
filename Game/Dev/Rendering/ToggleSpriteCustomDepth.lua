-- Flips custom depth on every existing sprite component; each run inverts the state.
-- Components created after the run keep their own setting.

-- PARAMETERS (edit before running)
local StencilValue = 1 -- Written along with custom depth, so post process that reads CustomStencil sees the sprites

local Subsystem = UStaticSpriteSubsystem.Get()
if not Subsystem then
    LogError("Static sprite subsystem is not available in this world")
    return
end

local Components = Subsystem:GetSpriteComponents()
if Components:Num() == 0 then
    LogWarn("No sprite components exist")
    return
end

-- Derived from an existing component instead of stored, because a plain script keeps nothing
-- between runs.
local NewState = nil
local Changed = 0

for _, Component in pairs(Components) do
    if Component and Component:IsValid() then
        if NewState == nil then
            NewState = not Component.bRenderCustomDepth
        end
        Component:SetRenderCustomDepth(NewState)
        if NewState then
            Component:SetCustomDepthStencilValue(StencilValue)
        end
        Changed = Changed + 1
    end
end

LogInfo("Custom depth " .. (NewState and "enabled" or "disabled") .. " on " .. Changed .. " sprite components")