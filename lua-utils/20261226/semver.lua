-- Minimal semantic version parser and comparator (major.minor.patch).
local Semver = {}

function Semver.parse(version)
    assert(type(version) == "string", "version must be a string")
    local major, minor, patch = version:match("^(%d+)%.(%d+)%.(%d+)$")
    if not major then return nil, "expected MAJOR.MINOR.PATCH" end
    return { major = tonumber(major), minor = tonumber(minor), patch = tonumber(patch) }
end

function Semver.compare(left, right)
    local a, err_a = Semver.parse(left)
    if not a then return nil, err_a end
    local b, err_b = Semver.parse(right)
    if not b then return nil, err_b end

    for _, key in ipairs({ "major", "minor", "patch" }) do
        if a[key] < b[key] then return -1 end
        if a[key] > b[key] then return 1 end
    end
    return 0
end

return Semver
