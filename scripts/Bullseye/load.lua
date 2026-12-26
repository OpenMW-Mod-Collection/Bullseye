---@diagnostic disable: undefined-global
---@omw-context load
local content = require("openmw.content")
local core = require("openmw.core")
local storage = require("openmw.storage")
local common = require("scripts.Bullseye.common")

local l10n = core.l10n("Bullseye")
local spells = content.spells.records
local GMSTs = content.gameSettings.records

local defaults = {
    fProjectileMinSpeed = 1000,
    fProjectileMaxSpeed = 8000,
    fThrownWeaponMinSpeed = 1000,
    fThrownWeaponMaxSpeed = 4000,
    movementDebuff = 15,
    sneakBuff = 10,
}

local function makeAbilitySpell(name, effectId, magnitude)
    return {
        name = name,
        type = content.spells.TYPE.Ability,
        cost = 0,
        effects = {
            {
                id = effectId,
                affectedSkill = "marksman",
                range = content.RANGE.Self,
                magnitudeMin = magnitude,
                magnitudeMax = magnitude,
            },
        },
    }
end

local function createStatSpells()
    local settings = storage.playerSection("SettingsBullseye_playerStats")
    spells[common.MOVING_DEBUFF] = makeAbilitySpell(
        l10n("spell_movementDebuff_name"),
        "drainskill",
        settings:get("movementDebuff") or defaults.movementDebuff
    )
    spells[common.SNEAKING_BUFF] = makeAbilitySpell(
        l10n("spell_sneakBuff_name"),
        "fortifyskill",
        settings:get("sneakBuff") or defaults.sneakBuff
    )
end

local function setGMSTs()
    local settings = storage.playerSection("SettingsBullseye_GMSTs")
    local projectileSpeeds = settings:get("projectileSpeeds") or {}
    local thrownSpeeds = settings:get("thrownSpeeds") or {}

    GMSTs.fProjectileMinSpeed = projectileSpeeds.minSpeed or defaults.fProjectileMinSpeed
    GMSTs.fProjectileMaxSpeed = projectileSpeeds.maxSpeed or defaults.fProjectileMaxSpeed
    GMSTs.fThrownWeaponMinSpeed = thrownSpeeds.minSpeed or defaults.fThrownWeaponMinSpeed
    GMSTs.fThrownWeaponMaxSpeed = thrownSpeeds.maxSpeed or defaults.fThrownWeaponMaxSpeed

    GMSTs.fProjectileThrownStoreChance = 0
end

return {
    engineHandlers = {
        onContentFilesLoaded = function()
            setGMSTs()
            createStatSpells()
        end
    }
}
