-- Cooperative reentrant lock. Pass a stable owner token to acquire/release.
local Lock = {}
Lock.__index = Lock

function Lock.new()
    return setmetatable({ owner = nil, depth = 0 }, Lock)
end

function Lock:acquire(owner)
    assert(owner ~= nil, "owner token is required")
    if self.owner == nil then
        self.owner, self.depth = owner, 1
        return true
    end
    if self.owner == owner then
        self.depth = self.depth + 1
        return true
    end
    return false
end

function Lock:release(owner)
    if self.owner ~= owner then
        return false, "lock is not owned by caller"
    end
    self.depth = self.depth - 1
    if self.depth == 0 then self.owner = nil end
    return true
end

function Lock:is_locked() return self.owner ~= nil end
function Lock:is_owned_by(owner) return self.owner == owner end

return Lock
