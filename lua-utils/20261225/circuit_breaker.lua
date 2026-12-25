-- Circuit breaker with closed, open, and half-open states.
local CircuitBreaker = {}
CircuitBreaker.__index = CircuitBreaker

function CircuitBreaker.new(options)
    options = options or {}
    local threshold = options.failure_threshold or 3
    local cooldown = options.cooldown_seconds or 5
    assert(threshold > 0, "failure_threshold must be positive")
    assert(cooldown >= 0, "cooldown_seconds cannot be negative")

    return setmetatable({
        state = "closed",
        failures = 0,
        threshold = threshold,
        cooldown = cooldown,
        opened_at = nil
    }, CircuitBreaker)
end

function CircuitBreaker:allow(now)
    now = now or os.time()
    if self.state == "open" and now - self.opened_at >= self.cooldown then
        self.state = "half-open"
        return true
    end
    return self.state ~= "open"
end

function CircuitBreaker:record_success()
    self.failures = 0
    self.state = "closed"
    self.opened_at = nil
end

function CircuitBreaker:record_failure(now)
    self.failures = self.failures + 1
    if self.state == "half-open" or self.failures >= self.threshold then
        self.state = "open"
        self.opened_at = now or os.time()
    end
end

-- Demo
local breaker = CircuitBreaker.new({ failure_threshold = 2, cooldown_seconds = 10 })
breaker:record_failure()
breaker:record_failure(100)
print("Blocked while open:", not breaker:allow(105))
print("Probe allowed:", breaker:allow(110))
breaker:record_success()
print("State after recovery:", breaker.state)

return CircuitBreaker
