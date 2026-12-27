-- Fixed-capacity FIFO ring buffer.
local RingBuffer = {}
RingBuffer.__index = RingBuffer

function RingBuffer.new(capacity)
    assert(type(capacity) == "number" and capacity >= 1 and capacity % 1 == 0,
        "capacity must be a positive integer")
    return setmetatable({
        capacity = capacity,
        data = {},
        first = 1,
        count = 0
    }, RingBuffer)
end

function RingBuffer:push(value)
    local index
    if self.count < self.capacity then
        index = (self.first + self.count - 1) % self.capacity + 1
        self.count = self.count + 1
    else
        index = self.first
        self.first = self.first % self.capacity + 1
    end
    self.data[index] = value
    return self.count == self.capacity
end

function RingBuffer:pop()
    if self.count == 0 then return nil end
    local value = self.data[self.first]
    self.data[self.first] = nil
    self.first = self.first % self.capacity + 1
    self.count = self.count - 1
    return value
end

function RingBuffer:peek()
    if self.count == 0 then return nil end
    return self.data[self.first]
end

function RingBuffer:size() return self.count end
function RingBuffer:is_empty() return self.count == 0 end
function RingBuffer:clear()
    self.data, self.first, self.count = {}, 1, 0
end

return RingBuffer
