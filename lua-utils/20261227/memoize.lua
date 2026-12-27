-- Memoize function results by argument tuple.
local function memoize(fn, key_fn)
    assert(type(fn) == "function", "fn must be a function")
    local cache = {}

    local function default_key(...)
        local parts = { n = select("#", ...), ... }
        local out = {}
        for i = 1, parts.n do
            out[i] = type(parts[i]) .. ":" .. tostring(parts[i])
        end
        return table.concat(out, "|")
    end

    return function(...)
        local key = (key_fn or default_key)(...)
        local entry = cache[key]
        if entry ~= nil then
            if entry.ok then return unpack(entry.values, 1, entry.values.n) end
            error(entry.error, 2)
        end

        local values = { pcall(fn, ...) }
        if not values[1] then
            cache[key] = { ok = false, error = values[2] }
            error(values[2], 2)
        end

        local results = { n = #values - 1 }
        for i = 2, #values do results[i - 1] = values[i] end
        cache[key] = { ok = true, values = results }
        return unpack(results, 1, results.n)
    end
end

return memoize
