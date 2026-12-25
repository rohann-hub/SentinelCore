-- UUID v4 generator. Uses math.random; seed the RNG once in your application.
local UUID = {}

function UUID.v4()
    local template = "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx"
    return (template:gsub("[xy]", function(char)
        local value = math.random(0, 15)
        if char == "y" then value = (value % 4) + 8 end
        return string.format("%x", value)
    end))
end

return UUID
