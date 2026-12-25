-- Retry a function with bounded exponential backoff.
local Retry = {}

function Retry.run(operation, options)
    assert(type(operation) == "function", "operation must be a function")
    options = options or {}

    local attempts = options.attempts or 3
    local initial_delay = options.initial_delay or 0.1
    local max_delay = options.max_delay or 2
    local should_retry = options.should_retry
    local sleep = options.sleep or function(seconds)
        if seconds > 0 then
            local deadline = os.clock() + seconds
            while os.clock() < deadline do end
        end
    end

    assert(attempts >= 1, "attempts must be at least 1")
    assert(initial_delay >= 0 and max_delay >= 0, "delays cannot be negative")

    local last_error
    for attempt = 1, attempts do
        local ok, result = pcall(operation, attempt)
        if ok then return true, result, attempt end

        last_error = result
        if should_retry and not should_retry(result, attempt) then
            break
        end

        if attempt < attempts then
            local delay = math.min(initial_delay * (2 ^ (attempt - 1)), max_delay)
            sleep(delay)
        end
    end

    return false, last_error, attempts
end

-- Demo
local calls = 0
local ok, value, attempts = Retry.run(function()
    calls = calls + 1
    if calls < 3 then error("temporary service error") end
    return "service response"
end, { attempts = 4, sleep = function() end })

print("Succeeded:", ok, "Result:", value, "Attempts:", attempts)

return Retry
