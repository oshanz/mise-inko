--- Returns the Inko versions listed in the official release manifest (the same source ivm uses)
--- @param ctx {args: string[]} Context (args = user arguments)
--- @return table[] List of available versions
function PLUGIN:Available(ctx)
    local http = require("http")

    local resp, err = http.get({ url = "https://releases.inko-lang.org/manifest.txt" })
    if err ~= nil then
        error("Failed to fetch versions: " .. err)
    end
    if resp.status_code ~= 200 then
        error("Inko release manifest returned status " .. resp.status_code)
    end

    local result = {}
    for line in resp.body:gmatch("[^\r\n]+") do
        local version = line:match("^%s*(%d+%.%d+%.%d+)%s*$")
        if version then
            table.insert(result, { version = version })
        end
    end

    -- The manifest lists oldest first, but vfox plugins must return newest first (mise reverses
    -- the list and treats the last entry as "latest"): sort descending.
    local function parts(v)
        local a, b, c = v:match("^(%d+)%.(%d+)%.(%d+)$")
        return tonumber(a), tonumber(b), tonumber(c)
    end
    table.sort(result, function(x, y)
        local a1, b1, c1 = parts(x.version)
        local a2, b2, c2 = parts(y.version)
        if a1 ~= a2 then
            return a1 > a2
        elseif b1 ~= b2 then
            return b1 > b2
        end
        return c1 > c2
    end)

    return result
end
