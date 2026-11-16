local http = require("http")
local json = require("json")

local M = {}

local RELEASES_URL = "https://api.github.com/repos/savant-build/savant-core/releases"

local function headers()
    local h = { ["Accept"] = "application/vnd.github+json" }
    local token = os.getenv("GITHUB_TOKEN") or os.getenv("GH_TOKEN")
    if token and token ~= "" then
        h["Authorization"] = "Bearer " .. token
    end
    return h
end

function M.releases()
    local all = {}
    local page = 1
    while true do
        local resp, err = http.get({
            url = RELEASES_URL .. "?per_page=100&page=" .. page,
            headers = headers(),
        })
        if err ~= nil then
            error("Failed to fetch Savant releases: " .. err)
        end
        if resp.status_code ~= 200 then
            error("Failed to fetch Savant releases: HTTP " .. resp.status_code .. "\n" .. resp.body)
        end
        local batch = json.decode(resp.body)
        for _, release in ipairs(batch) do
            if not release.draft then
                table.insert(all, release)
            end
        end
        if #batch < 100 then
            break
        end
        page = page + 1
    end
    return all
end

function M.release(version)
    for _, release in ipairs(M.releases()) do
        if release.tag_name == version then
            return release
        end
    end
    return nil
end

return M
