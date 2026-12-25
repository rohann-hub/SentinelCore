-- Parse simple KEY=VALUE configuration text.
-- Supports blank lines, # comments, quoted strings, booleans, and numbers.
local Config = {}

local function trim(value)
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function parse_value(value)
    value = trim(value)
    if #value >= 2 then
        local first, last = value:sub(1, 1), value:sub(-1)
        if (first == '"' and last == '"') or (first == "'" and last == "'") then
            return value:sub(2, -2)
        end
    end

    if value == "true" then return true end
    if value == "false" then return false end
    local number = tonumber(value)
    if number ~= nil then return number end
    return value
end

function Config.parse(source)
    assert(type(source) == "string", "source must be a string")
    local result = {}

    for line in (source .. "\n"):gmatch("(.-)\n") do
        line = trim(line)
        if line ~= "" and line:sub(1, 1) ~= "#" then
            local key, value = line:match("^([%w_%.%-]+)%s*=%s*(.-)%s*$")
            if not key then
                return nil, "invalid configuration line: " .. line
            end
            result[key] = parse_value(value)
        end
    end

    return result
end

-- Demo
local config, err = Config.parse([[
# SentinelCore service settings
service_name = "sentinel-worker"
max_jobs = 12
debug = false
]])
assert(config, err)
print(config.service_name, config.max_jobs, config.debug)

return Config
