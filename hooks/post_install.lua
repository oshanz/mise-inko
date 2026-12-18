--- Builds Inko from the extracted source (requires cargo and a C toolchain, as with ivm) and
--- lays it out as bin/, lib/inko/{std,runtime} and share/licenses/inko, then removes the source.
--- @param ctx {rootPath: string, runtimeVersion: string, sdkInfo: table} Context
function PLUGIN:PostInstall(ctx)
    local path = ctx.sdkInfo[PLUGIN.name].path

    -- Every value is interpolated into shell commands, so refuse anything but a plain absolute path.
    if not path:match("^/[%w%._/%-]+$") then
        error("Refusing to install into an unsafe path: " .. path)
    end
    local std = path .. "/lib/inko/std"
    local rt = path .. "/lib/inko/runtime"

    -- Build in a staging directory so the source can't clash with the final layout.
    local src = path .. "/.src"
    local function sh(cmd, msg)
        if os.execute(cmd) ~= 0 then
            error(msg)
        end
    end

    sh(
        "mkdir -p '"
            .. src
            .. "' && cd '"
            .. path
            .. "' && find . -mindepth 1 -maxdepth 1 ! -name .src -exec mv {} '"
            .. src
            .. "'/ \\;",
        "Failed to stage the Inko source"
    )

    sh(
        "cd '"
            .. src
            .. "' && export INKO_STD='"
            .. std
            .. "' INKO_RT='"
            .. rt
            .. "' && build='cargo build --release --locked'"
            .. " && if command -v cargo > /dev/null 2>&1; then $build; else mise exec rust@stable -- $build; fi",
        "Failed to build Inko with cargo (needs Rust and LLVM, see the Inko docs)"
    )

    sh(
        table.concat({
            "mkdir -p '" .. path .. "/bin' '" .. std .. "' '" .. rt .. "' '" .. path .. "/share/licenses/inko'",
            "cp '" .. src .. "/target/release/inko' '" .. path .. "/bin/inko'",
            "cp '" .. src .. "/target/release/libinko.a' '" .. rt .. "/libinko.a'",
            "cp '" .. src .. "/LICENSE' '" .. path .. "/share/licenses/inko/LICENSE'",
            "cp -R '" .. src .. "/std/src/.' '" .. std .. "/'",
        }, " && "),
        "Failed to install the Inko build output"
    )

    sh("rm -rf '" .. src .. "'", "Failed to remove the Inko source directory")
    sh("'" .. path .. "/bin/inko' --version > /dev/null 2>&1", "Inko installation appears to be broken")
end
