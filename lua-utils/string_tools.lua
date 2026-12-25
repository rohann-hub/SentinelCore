-- Small collection of dependency-free string helpers.
local StringTools = {}

function StringTools.trim(value)
    assert(type(value) == "string", "value must be a string")
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

function StringTools.starts_with(value, prefix)
    return value:sub(1, #prefix) == prefix
end

function StringTools.ends_with(value, suffix)
    return suffix == "" or value:sub(-#suffix) == suffix
end

function StringTools.split(value, separator)
    assert(separator ~= "", "separator cannot be empty")
    local result, start = {}, 1
    while true do
        local first, last = value:find(separator, start, true)
        if not first then
            result[#result + 1] = value:sub(start)
            break
        end
        result[#result + 1] = value:sub(start, first - 1)
        start = last + 1
    end
    return result
end

function StringTools.slugify(value)
    value = StringTools.trim(value):lower()
    value = value:gsub("[^%w%s%-]", "")
    value = value:gsub("%s+", "-")
    value = value:gsub("%-+", "-")
    return value:gsub("^%-", ""):gsub("%-$", "")
end

-- Demo
print(StringTools.slugify("SentinelCore: Daily Utilities!"))
print("Starts with Sentinel:", StringTools.starts_with("SentinelCore", "Sentinel"))

return StringTools
