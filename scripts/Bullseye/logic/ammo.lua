---@diagnostic disable: need-check-nil
---@omw-context local | player
local core = require("openmw.core")
local I = require("openmw.interfaces")
local self = require("openmw.self")
local storage = require("openmw.storage")
local types = require("openmw.types")
local async = require("openmw.async")

local settingsCache = require("scripts.Bullseye.utils.settingsCache")

local settingsAmmoRetrieval = settingsCache.new(storage.globalSection("SettingsBullseye_ammoRetrieval"), async)

local M = {}

function M.isThrownWeapon(attack)
    if not attack.weapon then
        return false
    end

    local weaponRecord = types.Weapon.record(attack.weapon.recordId)
    return weaponRecord ~= nil and weaponRecord.type == types.Weapon.TYPE.MarksmanThrown
end

function M.AmmoHandler(attack)
    if not attack.successful
        or attack.sourceType ~= I.Combat.ATTACK_SOURCE_TYPES.Ranged
        or not attack.weapon
    then
        return
    end

    local isThrown = M.isThrownWeapon(attack)
    local itemRecordId = isThrown and attack.weapon.recordId or attack.ammo
    if not itemRecordId then
        return
    end

    local ammoRecord = types.Weapon.records[itemRecordId]
    local retrieveEnchanted = settingsAmmoRetrieval.retrieveEnchantedProjectiles
    local chanceKey
    if isThrown then
        chanceKey = 'thrown'
    elseif ammoRecord.type == types.Weapon.TYPE.Bolt then
        chanceKey = 'bolts'
    else
        chanceKey = 'arrows'
    end
    local retrievalChance = settingsAmmoRetrieval.retrievalChances[chanceKey] / 100

    if math.random() > retrievalChance
        or (not retrieveEnchanted and ammoRecord.enchant)
    then
        return
    end

    core.sendGlobalEvent("Bullseye_retrieveAmmo", {
        actor = self,
        itemRecordId = itemRecordId
    })
end

return M