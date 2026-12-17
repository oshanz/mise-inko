--- Returns the source tarball for a version. Inko is built from source in PostInstall, like ivm does.
--- @param ctx {version: string, runtimeVersion: string} Context
--- @return table Version and download information
function PLUGIN:PreInstall(ctx)
    local version = ctx.version
    if not version:match("^%d+%.%d+%.%d+$") then
        error("Refusing to install an invalid Inko version: " .. version)
    end

    return {
        version = version,
        url = "https://releases.inko-lang.org/" .. version .. ".tar.gz",
        note = "Downloading Inko " .. version .. " (source)",
    }
end
