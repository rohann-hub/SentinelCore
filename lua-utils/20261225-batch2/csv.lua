-- Small CSV parser/encoder supporting quoted fields and escaped quotes.
local CSV = {}

function CSV.parse_line(line, delimiter)
    delimiter = delimiter or ","
    assert(#delimiter == 1, "delimiter must be one character")
    local fields, field = {}, {}
    local quoted, i = false, 1

    while i <= #line do
        local char = line:sub(i, i)
        if quoted then
            if char == '"' and line:sub(i + 1, i + 1) == '"' then
                table.insert(field, '"')
                i = i + 1
            elseif char == '"' then
                quoted = false
            else
                table.insert(field, char)
            end
        elseif char == '"' and #field == 0 then
            quoted = true
        elseif char == delimiter then
            table.insert(fields, table.concat(field))
            field = {}
        else
            table.insert(field, char)
        end
        i = i + 1
    end

    assert(not quoted, "unterminated quoted field")
    table.insert(fields, table.concat(field))
    return fields
end

function CSV.encode_row(values, delimiter)
    delimiter = delimiter or ","
    local output = {}
    for i, value in ipairs(values) do
        local text = tostring(value)
        if text:find('["\r\n' .. delimiter .. ']') then
            text = '"' .. text:gsub('"', '""') .. '"'
        end
        output[i] = text
    end
    return table.concat(output, delimiter)
end

return CSV
