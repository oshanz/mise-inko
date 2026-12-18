--- Returns the source tarball for a version. Inko is built from source in PostInstall, like ivm does.
--- @param ctx {version: string, runtimeVersion: string} Context
--- @return table Version and download information
function PLUGIN:PreInstall(ctx)
    local version = ctx.version
    if not version:match("^%d+%.%d+%.%d+$") then
        error("Refusing to install an invalid Inko version: " .. version)
    end

    -- Fail before downloading anything if the build tools are missing.
    local hints = {
        cargo = { "Missing 'cargo' (the Rust toolchain).", "mise use rust" },
        cc = {
            "Missing 'cc' (a C compiler).",
            "apt install build-essential | dnf install gcc | xcode-select --install",
        },
        ["llvm-config"] = {
            "Missing 'llvm-config' (Inko 0.22 needs LLVM 18).",
            "mise use conda:llvmdev@18",
            "apt install llvm-18-dev | brew install llvm@18",
        },
    }
    -- Install Rust automatically when cargo is missing.
    if os.execute("command -v cargo > /dev/null 2>&1") ~= 0 then
        print("cargo not found, installing Rust with mise...")
        os.execute("mise use rust")
    end
    for _, tool in ipairs({ "cargo", "cc", "llvm-config" }) do
        if os.execute("command -v " .. tool .. " > /dev/null 2>&1") ~= 0 then
            local h = hints[tool]
            local msg = h[1] .. "\n  " .. h[2]
            if h[3] then
                msg = msg .. "\n  or: " .. h[3]
            end
            error(msg .. "\nSee the README for details.")
        end
    end

    return {
        version = version,
        url = "https://releases.inko-lang.org/" .. version .. ".tar.gz",
        note = "Downloading Inko " .. version .. " (source)",
    }
end
