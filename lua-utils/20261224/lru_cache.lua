-- Small LRU cache with O(n) recency updates and bounded storage.
local LRU = {}
LRU.__index = LRU

function LRU.new(limit)
    assert(type(limit) == "number" and limit > 0 and limit % 1 == 0,
        "limit must be a positive integer")
    return setmetatable({ limit = limit, values = {}, order = {} }, LRU)
end

local function remove_key(order, key)
    for index, candidate in ipairs(order) do
        if candidate == key then
            table.remove(order, index)
            return
        end
    end
end

function LRU:get(key)
    local value = self.values[key]
    if value ~= nil then
        remove_key(self.order, key)
        self.order[#self.order + 1] = key
    end
    return value
end

function LRU:put(key, value)
    assert(key ~= nil, "cache key cannot be nil")
    remove_key(self.order, key)
    if self.values[key] == nil and #self.order >= self.limit then
        local oldest = table.remove(self.order, 1)
        self.values[oldest] = nil
    end
    self.values[key] = value
    self.order[#self.order + 1] = key
end

function LRU:size()
    return #self.order
end

-- Demo
local cache = LRU.new(2)
cache:put("node-a", 101)
cache:put("node-b", 202)
cache:get("node-a") -- node-a becomes most recently used
cache:put("node-c", 303) -- evicts node-b
print("node-a:", cache:get("node-a"))
print("node-b:", cache:get("node-b") or "evicted")
print("Cache size:", cache:size())

return LRU
