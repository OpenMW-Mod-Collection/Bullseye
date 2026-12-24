---@omw-context local
local I = require("openmw.interfaces")
local types = require("openmw.types")
local self = require("openmw.self")
local storage = require("openmw.storage")
local async = require("openmw.async")

local AmmoHandler = require("scripts.Bullseye.logic.ammo").AmmoHandler
local settingsCache = require("scripts.Bullseye.utils.settingsCache")

local settingsDamageMult = settingsCache.new(storage.globalSection("SettingsBullseye_damageMult"), async)

local whitelistedCreatureTypes = {
    [types.Creature.TYPE.Daedra]   = true,
    [types.Creature.TYPE.Undead]   = true,
    [types.Creature.TYPE.Humanoid] = true,
}

local function isHeadshottable()
    if types.NPC.objectIsInstance(self) then
        return true
    end

    local record = self.type.records[self.recordId]
    return record.canUseWeapons or whitelistedCreatureTypes[record.type] or false
end

local headshottable = isHeadshottable()

local function headshotSuccessful(victim, attackPos)
    local headShotLevel = .85

    -- Bounding-box approach from Ranged Headshot mod by SkyHasCats
    -- https://modding-openmw.gitlab.io/ranged-headshot/
    local bbox = victim:getBoundingBox()
    local half = bbox.halfSize
    local center = bbox.center

    local rel = attackPos - center
    local normalizedHeight = (rel.z + half.z) / (2 * half.z)

    return normalizedHeight > headShotLevel
end

local function getDistanceModifier(distance)
    local thresholds = settingsDamageMult.distanceThresholds
    local rates = settingsDamageMult.distanceRates
    local maxDist = thresholds.increaseDistance
    local minDist = thresholds.falloffDistance

    if minDist <= distance and distance < maxDist then
        return 0
    elseif distance < minDist then
        return -1 * (minDist - distance) / 1000 * rates.falloffRate
    elseif maxDist <= distance then
        return (distance - maxDist) / 1000 * rates.increaseRate
    end
end

local function hitHandler(attack)
    if not attack.successful
        or attack.sourceType ~= I.Combat.ATTACK_SOURCE_TYPES.Ranged
        or attack.attacker.type ~= types.Player
        or attack.damage.health == 0
        or attack.ngarde_perfectParry
    then
        return
    end

    local isThrown = attack.weapon.id == "@0x0"
        -- HOW THE FUCK
        or types.Weapon.records[attack.weapon.recordId].type == types.Weapon.TYPE.MarksmanThrown
    local distance = (attack.attacker.position - self.position):length()
    local distMod = isThrown and 0 or getDistanceModifier(distance)

    local headMod = 0
    if attack.hitPos and headshottable and headshotSuccessful(self, attack.hitPos) then
        headMod = settingsDamageMult.headshotMultiplier
    end

    local bounds = settingsDamageMult.totalMultBounds
    local damageModifier = settingsDamageMult.baseMult + distMod + headMod
    damageModifier = math.max(bounds.minTotalMult, damageModifier)
    damageModifier = math.min(bounds.maxTotalMult, damageModifier)

    if settingsDamageMult.showMultMessage then
        local headshotLine = headMod == 0
            and "" or string.format("\nHeadshot mult: %.2fx", headMod)

        attack.attacker:sendEvent("ShowMessage", {
            message = string.format(
                "[Bullseye]" ..
                "\nShot distance: %d units" ..
                "\nDistance mult: %.2fx" ..
                headshotLine ..
                "\nFinal damage mult: %.2f",
                distance, distMod, damageModifier
            )
        })
    end

    local headshotVolume = settingsDamageMult.headshotSFXVolume
    if headMod ~= 0 and headshotVolume ~= 0 then
        attack.attacker:sendEvent("Bullseye_PlayHeadshotSFX", headshotVolume)
    end

    attack.damage.health = attack.damage.health * damageModifier
    attack.attacker:sendEvent("Bullseye_hit", damageModifier)
end

I.Combat.addOnHitHandler(AmmoHandler)
I.Combat.addOnHitHandler(hitHandler)

return {
    eventHandlers = {
        Bullseye_setHeadshottable = function(data)
            headshottable = data.headshottable
        end,
    },
}
