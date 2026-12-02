-- Helpers over the cell buffer API.

local This = Module {}

--- Reads the buffer size and reports a dead handle.
---@return number|nil, number|nil
local function GetValidatedSize(Buffer, CallerName)
    local BufferSizeX, BufferSizeY = UCellBufferLib.GetSize(Buffer)

    -- A released handle leaves both outputs untouched, so a zero size is how a dead buffer surfaces here.
    if BufferSizeX <= 0 or BufferSizeY <= 0 then
        LogError(CallerName .. ": the buffer is not alive")
        return nil, nil
    end

    return BufferSizeX, BufferSizeY
end

--- Converts 2D cell coordinates into the flat index the buffer API expects.
---@param Buffer FCellBufferHandle
---@param X number Cell column
---@param Y number Cell row
---@return number|nil Nil when the buffer is dead or the coordinates fall outside it.
function This.GetCellIndex(Buffer, X, Y)
    local BufferSizeX, BufferSizeY = GetValidatedSize(Buffer, "GetCellIndex")
    if not BufferSizeX then
        return nil
    end

    if X < 0 or Y < 0 or X >= BufferSizeX or Y >= BufferSizeY then
        LogError("GetCellIndex: cell (" .. X .. ", " .. Y .. ") is outside a buffer of "
            .. BufferSizeX .. "x" .. BufferSizeY)
        return nil
    end

    return X + Y * BufferSizeX
end

--- Sets or clears one bit in every cell of an area of a bit buffer.
--- A shorthand for UCellBufferLib.Fill_CPU_BitMask, which writes several bits at once.
---@param Buffer FCellBufferHandle
---@param BitIndex number Position of the bit, from 0: 0..7 for a byte buffer, 0..31 for a color buffer
---@param NewValue boolean
---@param ... number StartX, StartY, SizeX, SizeY of the area, as in UCellBufferLib.Fill_CPU_BitMask. Leave
--- them out to cover the whole buffer.
function This.SetBitInArea(Buffer, BitIndex, NewValue, ...)
    -- Checked here because a bit past 31 does not fit the int32 mask and would be cut off on its way to C++.
    if math.type(BitIndex) ~= "integer" or BitIndex < 0 or BitIndex > 31 then
        LogError("SetBitInArea: BitIndex must be an integer in 0..31, got " .. tostring(BitIndex))
        return
    end

    local Mask = 1 << BitIndex
    UCellBufferLib.Fill_CPU_BitMask(Buffer, Mask, NewValue and Mask or 0, ...)
end

return This
