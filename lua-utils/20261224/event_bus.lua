-- Minimal publish/subscribe event bus.
local EventBus = {}
EventBus.__index = EventBus

function EventBus.new()
    return setmetatable({ listeners = {}, next_id = 0 }, EventBus)
end

function EventBus:on(event_name, callback)
    assert(type(event_name) == "string", "event name must be a string")
    assert(type(callback) == "function", "callback must be a function")
    self.next_id = self.next_id + 1
    local id = self.next_id
    self.listeners[event_name] = self.listeners[event_name] or {}
    self.listeners[event_name][id] = callback
    return id
end

function EventBus:off(event_name, listener_id)
    local listeners = self.listeners[event_name]
    if not listeners or not listeners[listener_id] then return false end
    listeners[listener_id] = nil
    return true
end

function EventBus:emit(event_name, ...)
    local listeners = self.listeners[event_name]
    if not listeners then return 0 end

    local callbacks = {}
    for _, callback in pairs(listeners) do
        callbacks[#callbacks + 1] = callback
    end

    for _, callback in ipairs(callbacks) do
        callback(...)
    end
    return #callbacks
end

-- Demo
local bus = EventBus.new()
local listener = bus:on("alert", function(message)
    print("[SentinelCore alert]", message)
end)
bus:emit("alert", "New activity detected")
bus:off("alert", listener)

return EventBus
