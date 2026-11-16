local github = require("github")

function PLUGIN:PreInstall(ctx)
    if RUNTIME.osType == "windows" then
        error("Savant is not supported on Windows by this plugin")
    end

    local version = ctx.version
    local release = github.release(version)
    if release == nil then
        error("Savant version " .. version .. " not found in GitHub releases")
    end

    local asset_name = "savant-" .. version .. ".tar.gz"
    for _, asset in ipairs(release.assets) do
        if asset.name == asset_name then
            local sha256 = nil
            if type(asset.digest) == "string" then
                sha256 = asset.digest:match("^sha256:(%x+)$")
            end
            return {
                version = version,
                url = asset.browser_download_url,
                sha256 = sha256,
                note = "Downloading Savant " .. version,
            }
        end
    end

    error("Savant release " .. version .. " has no asset named " .. asset_name)
end
