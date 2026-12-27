-- Convert strings to and from hexadecimal representation.
local Hex = {}

function Hex.encode(value)
    assert(type(value) == "string", "value must be a string")
    return (value:gsub(".", function(char)
        return string.format("%02x", string.byte(char))
    end))
end

function Hex.decode(value)
    assert(type(value) == "string", "value must be a string")
    if #value % 2 ~= 0 then return nil, "hex string must have an even length" end
    if value:find("[^%x]") then return nil, "hex string contains invalid characters" end
    return (value:gsub("..", function(pair)
        return string.char(tonumber(pair, 16))
    end))
end

return Hex
