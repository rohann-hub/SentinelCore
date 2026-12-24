-- Token bucket rate limiter. Uses os.clock() for elapsed process time.
local TokenBucket = {}
TokenBucket.__index = TokenBucket

function TokenBucket.new(capacity, refill_rate)
    assert(capacity > 0, "capacity must be positive")
    assert(refill_rate > 0, "refill_rate must be positive")
    return setmetatable({
        capacity = capacity,
        tokens = capacity,
        refill_rate = refill_rate,
        updated_at = os.clock()
    }, TokenBucket)
end

function TokenBucket:_refill()
    local now = os.clock()
    local elapsed = math.max(0, now - self.updated_at)
    self.tokens = math.min(self.capacity, self.tokens + elapsed * self.refill_rate)
    self.updated_at = now
end

function TokenBucket:allow(cost)
    cost = cost or 1
    assert(cost > 0, "cost must be positive")
    self:_refill()
    if self.tokens < cost then return false end
    self.tokens = self.tokens - cost
    return true
end

-- Demo: capacity 3, refill 2 tokens per second.
local limiter = TokenBucket.new(3, 2)
for request = 1, 5 do
    print("Request", request, limiter:allow() and "allowed" or "limited")
end

return TokenBucket
