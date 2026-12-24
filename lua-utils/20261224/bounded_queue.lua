-- A fixed-capacity FIFO queue.
local Queue = {}
Queue.__index = Queue

function Queue.new(capacity)
    assert(type(capacity) == "number" and capacity > 0 and capacity % 1 == 0,
        "capacity must be a positive integer")
    return setmetatable({ capacity = capacity, first = 1, last = 0, items = {} }, Queue)
end

function Queue:push(value)
    if self:size() >= self.capacity then
        return false, "queue is full"
    end
    self.last = self.last + 1
    self.items[self.last] = value
    return true
end

function Queue:pop()
    if self:size() == 0 then return nil end
    local value = self.items[self.first]
    self.items[self.first] = nil
    self.first = self.first + 1
    if self.first > self.last then self.first, self.last = 1, 0 end
    return value
end

function Queue:size()
    return self.last - self.first + 1
end

-- Demo
local queue = Queue.new(3)
queue:push("scan")
queue:push("analyze")
queue:push("report")
print("Removed:", queue:pop())
print("Queue size:", queue:size())

return Queue
