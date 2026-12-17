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

    return result
end
