-- Least-recently-used cache with a fixed maximum number of entries.
local LRUCache = {}
LRUCache.__index = LRUCache

function LRUCache.new(capacity)
    assert(type(capacity) == "number" and capacity >= 1, "capacity must be at least 1")
    return setmetatable({ capacity = math.floor(capacity), values = {}, order = {} }, LRUCache)
end

local function remove_key(list, key)
    for i, value in ipairs(list) do
        if value == key then table.remove(list, i); return end
    end
end

function LRUCache:get(key)
    local value = self.values[key]
    if value == nil then return nil end
    remove_key(self.order, key)
    table.insert(self.order, key)
    return value
end

function LRUCache:put(key, value)
    if self.values[key] ~= nil then
        self.values[key] = value
        remove_key(self.order, key)
    elseif #self.order >= self.capacity then
        local oldest = table.remove(self.order, 1)
        self.values[oldest] = nil
    end
    self.values[key] = value
    table.insert(self.order, key)
end

function LRUCache:delete(key)
    if self.values[key] == nil then return false end
    self.values[key] = nil
    remove_key(self.order, key)
    return true
end

function LRUCache:clear()
    self.values, self.order = {}, {}
end

function LRUCache:size()
    return #self.order
end

return LRUCache
