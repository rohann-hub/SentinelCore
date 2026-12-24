-- Convert byte strings to and from hexadecimal.
local Hex = {}

function Hex.encode(input)
    assert(type(input) == "string", "input must be a string")
    return (input:gsub(".", function(char)
        return string.format("%02x", string.byte(char))
    end))
end

function Hex.decode(input)
    if type(input) ~= "string" or #input % 2 ~= 0 or input:find("[^%x]") then
        return nil, "invalid hexadecimal string"
    end

    return (input:gsub("(%x%x)", function(pair)
        return string.char(tonumber(pair, 16))
    end))
end

-- Demo
local original = "SentinelCore Lua"
local encoded = Hex.encode(original)
local decoded, err = Hex.decode(encoded)
assert(decoded == original, err)
print("Hex:", encoded)
print("Decoded:", decoded)

return Hex
