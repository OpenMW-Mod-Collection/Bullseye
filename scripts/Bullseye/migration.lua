---@omw-context none
local M = {}

M.VERSION = 1

---@param data table|nil Saved player script data
---@param marksman table Live marksman skill stat proxy
---@param sneakBuff number Configured sneak bonus magnitude
---@return table
function M.migrate(data, marksman, sneakBuff)
    data = data or {}
    if data.migrationVersion and data.migrationVersion >= M.VERSION then
        return data
    end

    local legacyDamage = data.targetMovementDamage or 0
    if legacyDamage > 0 then
        marksman.damage = math.max(0, marksman.damage - legacyDamage)
    end

    if data.latestMovementStatus == "sneaking" or data.currMovementStatus == "sneaking" then
        marksman.modifier = marksman.modifier - (sneakBuff or 0)
    end

    data.targetMovementDamage = nil
    data.migrationVersion = M.VERSION
    return data
end

return M
