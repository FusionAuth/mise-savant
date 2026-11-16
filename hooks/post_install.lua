function PLUGIN:PostInstall(ctx)
    local sb = ctx.sdkInfo[PLUGIN.name].path .. "/bin/sb"
    local ok = os.execute("chmod +x '" .. sb .. "' && '" .. sb .. "' --version > /dev/null 2>&1")
    if not ok then
        error("Savant installed but `" .. sb .. " --version` failed (is Java available?)")
    end
end
