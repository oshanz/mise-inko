--- Builds Inko from the extracted source by running hooks/build.sh (see it for the layout).
--- @param ctx {rootPath: string, runtimeVersion: string, sdkInfo: table} Context
function PLUGIN:PostInstall(ctx)
    local cmd = require("cmd")
    local file = require("file")
    local path = ctx.sdkInfo[PLUGIN.name].path
    local script = file.join_path(RUNTIME.pluginDirPath, "hooks", "build.sh")

    -- The path is single-quoted into the command, so refuse anything but a plain absolute path.
    if not path:match("^/[%w%._/%-]+$") then
        error("Refusing to install into an unsafe path: " .. path)
    end

    -- cmd.exec captures output instead of streaming it, so merge stderr and print it once the build ends.
    -- cmd.exec raises on a non-zero exit and drops the output, so catch it and show the build log.
    local ok, out = pcall(cmd.exec, "bash '" .. script .. "' '" .. path .. "' 2>&1")
    if not ok then
        error("Inko build failed:\n" .. tostring(out))
    end
    print(out)
end
