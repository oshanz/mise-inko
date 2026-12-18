--- Builds Inko from the extracted source by running hooks/build.sh (see it for the layout).
--- @param ctx {rootPath: string, runtimeVersion: string, sdkInfo: table} Context
function PLUGIN:PostInstall(ctx)
    local file = require("file")
    local path = ctx.sdkInfo[PLUGIN.name].path
    local script = file.join_path(RUNTIME.pluginDirPath, "hooks", "build.sh")

    -- The path is single-quoted into the command, so refuse anything but a plain absolute path.
    if not path:match("^/[%w%._/%-]+$") then
        error("Refusing to install into an unsafe path: " .. path)
    end

    -- os.execute streams the build's stdout/stderr live to the terminal (cmd.exec captures it and
    -- drops it on failure) and returns the exit code instead of raising.
    local status = os.execute("bash '" .. script .. "' '" .. path .. "'")
    if status ~= 0 and status ~= true then
        error("Building Inko failed (exit status " .. tostring(status) .. "); see the build output above.")
    end
end
