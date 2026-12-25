-- Token bucket rate limiter. Pass a clock function for deterministic tests.
local TokenBucket = {}
TokenBucket.__index = TokenBucket

function TokenBucket.new(capacity, refill_rate, clock)
    assert(capacity > 0, "capacity must be positive")
    assert(refill_rate >= 0, "refill_rate cannot be negative")
    clock = clock or os.clock
    return setmetatable({
        capacity = capacity,
        tokens = capacity,
        refill_rate = refill_rate,
        updated_at = clock(),
        clock = clock
    }, TokenBucket)
end

function TokenBucket:allow(amount)
    amount = amount or 1
    assert(amount > 0, "amount must be positive")
    local now = self.clock()
    local elapsed = math.max(0, now - self.updated_at)
    self.tokens = math.min(self.capacity, self.tokens + elapsed * self.refill_rate)
    self.updated_at = now

    if self.tokens < amount then return false end
    self.tokens = self.tokens - amount
    return true
end

function TokenBucket:available()
    local now = self.clock()
    local elapsed = math.max(0, now - self.updated_at)
    return math.min(self.capacity, self.tokens + elapsed * self.refill_rate)
end

return TokenBucket
