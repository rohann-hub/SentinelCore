-- Observable value with subscription and unsubscribe support.
local Observable = {}
Observable.__index = Observable

function Observable.new(initial_value)
    return setmetatable({ value = initial_value, listeners = {}, next_id = 0 }, Observable)
end

function Observable:get()
    return self.value
end

function Observable:set(value)
    if self.value == value then return false end
    local previous = self.value
    self.value = value
    for _, listener in pairs(self.listeners) do
        listener(value, previous)
    end
    return true
end

function Observable:subscribe(callback)
    assert(type(callback) == "function", "callback must be a function")
    self.next_id = self.next_id + 1
    local id = self.next_id
    self.listeners[id] = callback
    return function()
        self.listeners[id] = nil
    end
end

return Observable
