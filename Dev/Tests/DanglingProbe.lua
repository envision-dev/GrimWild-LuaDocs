
-- DanglingProbe.lua
local M = BeginModule {}

-- Parked on the module table rather than in a local so it outlives the call that produced it. This is
-- a struct userdata, not an object reference, so keeping it roots nothing on the engine side.
M.Saved = nil

function M.Step1_Capture()
    local Probe = UDanglingStructProbe.Create()
    M.Saved = Probe.VectorValue
    M.CapturedX = M.Saved.X
    -- Probe falls out of scope here, which is the only reason the object can ever be collected.
end

function M.Step2_Purge()
    -- The bound table for the object is what holds the engine-side reference, so Lua has to collect it
    -- before the engine purge can do anything. Twice, because the first pass only runs finalizers.
    collectgarbage("collect")
    collectgarbage("collect")

    M.Purged = UDanglingStructProbe.ReleaseAndPurge()
end

function M.Step3_Read()
    M.Reused = UDanglingStructProbe.ReoccupyAddress(8192)
    M.Report = UDanglingStructProbe.Report()
    M.Ok, M.Result = pcall(function() return M.Saved.X end)
end

return M