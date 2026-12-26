-- Deep-copy tables, including cyclic references and table keys.
local DeepCopy = {}

function DeepCopy.copy(value, seen)
    if type(value) ~= "table" then return value end
    seen = seen or {}
    if seen[value] then return seen[value] end

    local result = {}
    seen[value] = result
    for key, item in pairs(value) do
        result[DeepCopy.copy(key, seen)] = DeepCopy.copy(item, seen)
    end
    return setmetatable(result, getmetatable(value))
end

return DeepCopy
