function PLUGIN:EnvKeys(ctx)
    local path = ctx.path
    return {
        { key = "SAVANT_HOME", value = path },
        { key = "PATH", value = path .. "/bin" },
    }
end
