local file = require("file")

local function sh_quote(s)
    return "'" .. s:gsub("'", "'\\''") .. "'"
end

local function run(command, message)
    if os.execute(command) ~= 0 then
        error(message)
    end
end

function PLUGIN:PostInstall(ctx)
    local sb = file.join_path(ctx.rootPath, "bin", "sb")
    local placeholder = file.join_path(RUNTIME.pluginDirPath, "share", "sb")

    if not file.exists(sb) then
        error("Expected bin/sb in the Savant archive at " .. sb)
    end
    if not file.exists(placeholder) then
        error("Placeholder sb script missing from plugin at " .. placeholder)
    end

    run("cp " .. sh_quote(placeholder) .. " " .. sh_quote(sb) .. " && chmod +x " .. sh_quote(sb),
        "Failed to replace " .. sb .. " with " .. placeholder)
end
