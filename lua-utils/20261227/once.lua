-- Wrap a function so its first result is reused on later calls.
local function once(fn)
    assert(type(fn) == "function", "fn must be a function")
    local called, results = false, nil

    return function(...)
        if not called then
            local packed = { pcall(fn, ...) }
            if not packed[1] then error(packed[2], 2) end
            results = { n = #packed - 1 }
            for i = 2, #packed do results[i - 1] = packed[i] end
            called = true
        end
        return unpack(results, 1, results.n)
    end
end

return once
