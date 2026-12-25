-- Lightweight event emitter with on, once, off, and emit methods.
local EventEmitter = {}
EventEmitter.__index = EventEmitter

function EventEmitter.new()
    return setmetatable({ listeners = {} }, EventEmitter)
end

function EventEmitter:on(event, callback)
    assert(type(callback) == "function", "callback must be a function")
    self.listeners[event] = self.listeners[event] or {}
    table.insert(self.listeners[event], { callback = callback, once = false })
    return self
end

function EventEmitter:once(event, callback)
    assert(type(callback) == "function", "callback must be a function")
    self.listeners[event] = self.listeners[event] or {}
    table.insert(self.listeners[event], { callback = callback, once = true })
    return self
end

function EventEmitter:off(event, callback)
    local items = self.listeners[event]
    if not items then return self end
    for i = #items, 1, -1 do
        if items[i].callback == callback then table.remove(items, i) end
    end
    return self
end

function EventEmitter:emit(event, ...)
    local items = self.listeners[event]
    if not items then return false end
    local snapshot = {}
    for i, item in ipairs(items) do snapshot[i] = item end
    for _, item in ipairs(snapshot) do
        item.callback(...)
        if item.once then self:off(event, item.callback) end
    end
    return #snapshot > 0
end

return EventEmitter
