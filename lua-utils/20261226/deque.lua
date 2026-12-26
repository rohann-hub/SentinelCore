-- Double-ended queue with O(1) push and pop operations at both ends.
local Deque = {}
Deque.__index = Deque

function Deque.new()
    return setmetatable({ first = 0, last = -1, items = {} }, Deque)
end

function Deque:push_left(value)
    self.first = self.first - 1
    self.items[self.first] = value
end

function Deque:push_right(value)
    self.last = self.last + 1
    self.items[self.last] = value
end

function Deque:pop_left()
    if self:is_empty() then return nil end
    local value = self.items[self.first]
    self.items[self.first] = nil
    self.first = self.first + 1
    return value
end

function Deque:pop_right()
    if self:is_empty() then return nil end
    local value = self.items[self.last]
    self.items[self.last] = nil
    self.last = self.last - 1
    return value
end

function Deque:is_empty()
    return self.last < self.first
end

function Deque:size()
    return self:is_empty() and 0 or self.last - self.first + 1
end

function Deque:clear()
    self.first, self.last, self.items = 0, -1, {}
end

return Deque
