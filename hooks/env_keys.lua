--- Adds Inko's bin directory to PATH
--- @param ctx {path: string, runtimeVersion: string, sdkInfo: table} Context
--- @return table[] List of environment variable definitions
function PLUGIN:EnvKeys(ctx)
    return {
        { key = "PATH", value = ctx.path .. "/bin" },
    }
end
