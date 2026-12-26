-- Debounce helper. The caller supplies a scheduler(delay, callback) function.
local Debounce = {}

function Debounce.new(delay, scheduler)
    assert(type(delay) == "number" and delay >= 0, "delay must be non-negative")
    assert(type(scheduler) == "function", "scheduler function is required")
    local pending = nil

    return {
        call = function(_, callback, ...)
            assert(type(callback) == "function", "callback must be a function")
            local args = { ... }
            local count = select("#", ...)
            if pending and pending.cancel then pending:cancel() end
            pending = scheduler(delay, function()
                pending = nil
                callback(table.unpack and table.unpack(args, 1, count) or unpack(args, 1, count))
            end)
        end,
        cancel = function()
            if pending and pending.cancel then pending:cancel() end
            pending = nil
        end
    }
end

return Debounce
