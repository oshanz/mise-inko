--- Returns the source tarball for a version. Inko is built from source in PostInstall, like ivm does.
--- @param ctx {version: string, runtimeVersion: string} Context
--- @return table Version and download information
function PLUGIN:PreInstall(ctx)
    local version = ctx.version
    if not version:match("^%d+%.%d+%.%d+$") then
        error("Refusing to install an invalid Inko version: " .. version)
    end

    -- Fail before downloading anything if the build tools are missing.
    for _, tool in ipairs({ "cargo", "cc", "llvm-config" }) do
        if os.execute("command -v " .. tool .. " > /dev/null 2>&1") ~= 0 then
            error("Missing build dependency '" .. tool .. "': it must be installed and on PATH (see the README)")
        end
    end

    return {
        version = version,
        url = "https://releases.inko-lang.org/" .. version .. ".tar.gz",
        note = "Downloading Inko " .. version .. " (source)",
    }
end
