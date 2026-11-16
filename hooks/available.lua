local github = require("github")

function PLUGIN:Available(ctx)
    local result = {}
    for _, release in ipairs(github.releases()) do
        table.insert(result, {
            version = release.tag_name,
            note = release.prerelease and "prerelease" or nil,
        })
    end
    return result
end
