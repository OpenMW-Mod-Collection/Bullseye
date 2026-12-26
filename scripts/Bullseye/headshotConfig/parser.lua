---@omw-context global
-- YAML file schema (all fields optional):
--
--   whitelisted_models:       # lowercase mesh stem names
--     - goblin01
--
--   blacklisted_models:       # lowercase mesh stems - always overrides whitelisted_models
--     - undeadwolf_2

local vfs = require("openmw.vfs")
local markup = require("openmw.markup")

-- ──────────────────────────────────────────────────────────────────────────────
-- Config loading
-- ──────────────────────────────────────────────────────────────────────────────

local CONFIG_PREFIX = "scripts/Bullseye/headshotConfig/"

local whitelistedModels = {} -- [lowercase stem] = true
local blacklistedModels = {} -- [lowercase stem] = true

local function extractFileName(path)
    return path:match("([^/\\]+)%.%w+$")
end

local function loadConfig()
    local loaded = 0
    for filePath in vfs.pathsWithPrefix(CONFIG_PREFIX) do
        if filePath:match("%.yaml$") or filePath:match("%.yml$") then
            local ok, data = pcall(markup.loadYaml, filePath)
            if not ok then
                print("[Bullseye] WARNING: could not parse " .. filePath .. ": " .. tostring(data))
            else
                if type(data.whitelisted_models) == "table" then
                    for _, v in ipairs(data.whitelisted_models) do
                        whitelistedModels[v:lower()] = true
                    end
                end

                if type(data.blacklisted_models) == "table" then
                    for _, v in ipairs(data.blacklisted_models) do
                        blacklistedModels[v:lower()] = true
                    end
                end

                loaded = loaded + 1
                print("[Bullseye] Loaded config: " .. filePath)
            end
        end
    end

    if loaded == 0 then
        print("[Bullseye] WARNING: no config YAMLs found under " .. CONFIG_PREFIX)
    end
end

loadConfig()

-- ──────────────────────────────────────────────────────────────────────────────
-- Headshot logic
-- ──────────────────────────────────────────────────────────────────────────────

local M = {}

-- Returns true/false when the actor's model matches a YAML list, nil otherwise.
function M.headshotModelOverride(actor)
    local victimRecord = actor.type.records[actor.recordId]
    local stem = extractFileName(victimRecord.model):lower()

    if blacklistedModels[stem] then
        return false
    end

    return whitelistedModels[stem] or nil
end

return M
