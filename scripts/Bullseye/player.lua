---@diagnostic disable: undefined-field, need-check-nil
---@omw-context player
local self = require("openmw.self")
local I = require("openmw.interfaces")
local time = require("openmw_aux.time")
local core = require('openmw.core')
local storage = require("openmw.storage")
local ambient = require("openmw.ambient")
local types = require("openmw.types")
local async = require("openmw.async")
local util = require("openmw.util")

local AmmoHandler = require("scripts.Bullseye.logic.ammo").ammoHandler
local settingsCache = require("scripts.Bullseye.utils.settingsCache")
local CombatTracker = require("scripts.Bullseye.utils.combatTracker")
local spellIds = require("scripts.Bullseye.common")
local migration = require("scripts.Bullseye.migration")

local settingsStats = settingsCache.new(storage.globalSection("SettingsBullseye_playerStats"), async)
local settingsFatigue = settingsCache.new(storage.globalSection("SettingsBullseye_fatigue"), async)
local settingsDamageMult = settingsCache.new(storage.globalSection("SettingsBullseye_damageMult"), async)
local settingsMarksmanFocus = settingsCache.new(storage.globalSection("SettingsBullseye_marksmanFocus"), async)
local combatTracker = CombatTracker.new()

local movementStatuses = {
    idling   = "idling",
    moving   = "moving",
    sneaking = "sneaking",
}
local animStates = {
    bowDraw        = "bowDraw",
    bowHold        = "bowHold",
    bowHoldTooLong = "bowHoldTooLong",
    crossbow       = "crossbow",
    thrown         = "thrown",
}
local fatigueRates = {
    bowDraw        = { group = 'bowFatigue',      rate = 'drawRate',   factor = 'maxDamageFactor', stat = 'chopMaxDamage' },
    bowHold        = nil, -- reserved for bowHoldTooLong timer
    bowHoldTooLong = { group = 'bowFatigue',      rate = 'holdRate',   factor = 'maxDamageFactor', stat = 'chopMaxDamage' },
    crossbow       = { group = 'crossbowFatigue', rate = 'reloadRate', factor = 'maxDamageFactor', stat = 'chopMaxDamage' },
    thrown         = { group = 'thrownFatigue',   rate = 'throwRate',  factor = 'weightFactor',    stat = 'weight' },
}
local movementAffectedWeaponTypes = {
    [types.Weapon.TYPE.MarksmanBow]      = true,
    [types.Weapon.TYPE.MarksmanCrossbow] = true,
}
local focusPredicates = {
    focusMode_always = function() return true end,
    focusMode_outsideCombat = function() return not combatTracker.isInCombat(self) end,
    focusMode_disabled = function() return false end,
}
local statusSpells = {
    [movementStatuses.idling]   = nil,
    [movementStatuses.moving]   = spellIds.MOVING_DEBUFF,
    [movementStatuses.sneaking] = spellIds.SNEAKING_BUFF,
}

local focusState = {
    delta = nil,
    appliedScale = nil,
    focusActive = false
}

local marksman = self.type.stats.skills.marksman(self)
local fatigue = self.type.stats.dynamic.fatigue(self)
local spells = types.Actor.spells(self)

local lastMovementStatus = movementStatuses.idling
local currMovementStatus = movementStatuses.idling
local currentAnimState = nil
local bowHoldTimerId = 0
local lastDamageMult = 1
local lastWeapon = self.type.getEquipment(self, self.type.EQUIPMENT_SLOT.CarriedRight)
local lastWeaponType = lastWeapon
    and types.Weapon.objectIsInstance(lastWeapon)
    and lastWeapon.type.records[lastWeapon.recordId].type
local skillUseHit = I.SkillProgression.SKILL_USE_TYPES.Weapon_SuccessfulHit

local function syncEffectSpells(spellId)
    spells:remove(spellIds.MOVING_DEBUFF)
    spells:remove(spellIds.SNEAKING_BUFF)
    if spellId then
        spells:add(spellId)
    end
end

local function updateCurrentMovementStatus(weaponType)
    local stance = self.type.getStance(self)
    local weaponStance = stance == self.type.STANCE.Weapon
    if not weaponStance or not movementAffectedWeaponTypes[weaponType] then
        return movementStatuses.idling
    end

    if self.controls.sneak then
        return movementStatuses.sneaking
    elseif self.type.getCurrentSpeed(self) ~= 0 then
        return movementStatuses.moving
    else
        return movementStatuses.idling
    end
end

local function drainFatigue(dt, amount)
    local drain = fatigue.current - amount * dt
    fatigue.current = math.max(0, drain)
end


local function tryStartFocusState()
    if focusState.focusActive or not focusPredicates[settingsMarksmanFocus.focusMode]() then
        return
    end

    local currentTimeScale = core.getSimulationTimeScale()
    local minFactor = 1 - settingsMarksmanFocus.minFocusTimeScale / 100
    local skillFactor = marksman.modified / 100
    local uncappedTimescale = 1 - minFactor * skillFactor
    local focusTimeScale = util.clamp(
        uncappedTimescale,
        settingsMarksmanFocus.minFocusTimeScale / 100,
        currentTimeScale
    )
    focusState.delta = currentTimeScale - focusTimeScale
    focusState.appliedScale = focusTimeScale
    focusState.focusActive = true
    core.sendGlobalEvent("Bullseye_changeTimeScaleForFocus", focusTimeScale)
end

local function tryEndFocusState()
    if not focusState.focusActive then return end
    local restore = core.getSimulationTimeScale() + focusState.delta
    focusState.focusActive = false
    focusState.delta = nil
    focusState.appliedScale = nil
    focusState.lastNormalTimeScale = nil
    core.sendGlobalEvent("Bullseye_changeTimeScaleForFocus", restore)
end


-- +-----------------+
-- | Engine Handlers |
-- +-----------------+

local function onUpdate(dt)
    local eqWeapon = self.type.getEquipment(self, self.type.EQUIPMENT_SLOT.CarriedRight)
    local eqIsWeapon = eqWeapon and types.Weapon.objectIsInstance(eqWeapon)
    local eqWeaponType = eqIsWeapon and eqWeapon.type.records[eqWeapon.recordId].type

    -- movement status stuff
    currMovementStatus = updateCurrentMovementStatus(eqWeaponType)
    if lastMovementStatus ~= currMovementStatus then
        syncEffectSpells(statusSpells[currMovementStatus])
        lastMovementStatus = currMovementStatus
    end

    -- no longer have crossbow equipped
    if eqIsWeapon and currentAnimState == animStates.crossbow then
        if eqWeaponType ~= types.Weapon.TYPE.MarksmanCrossbow then
            currentAnimState = nil
        end
    end

    -- drain fatigue stuff
    if eqWeaponType and eqWeaponType == lastWeaponType then
        local rate = fatigueRates[currentAnimState]
        if rate then
            local group = settingsFatigue[rate.group]
            local record = types.Weapon.records[eqWeapon.recordId]
            local extraDrain = record[rate.stat] * group[rate.factor]
            extraDrain = math.min(extraDrain, group.maxExtraDrain)
            drainFatigue(dt, group[rate.rate] + extraDrain)
        end
    else
        lastWeaponType = eqWeaponType
        currentAnimState = nil
    end
end

local function onSave()
    return {
        migrationVersion = migration.VERSION,
        latestMovementStatus = lastMovementStatus,
        lastDamageMult = lastDamageMult,
        focusState = focusState,
    }
end

local function onLoad(data)
    data = migration.migrate(data, marksman, settingsStats.sneakBuff)
    lastMovementStatus = data.latestMovementStatus or lastMovementStatus
    lastDamageMult = data.lastDamageMult or lastDamageMult
    focusState = data.focusState or focusState
    if focusState.focusActive then
        tryEndFocusState()
    end
    -- yeah, I'm not making the same mistake again
    syncEffectSpells(statusSpells[currMovementStatus])
end

-- +------------+
-- | Interfaces |
-- +------------+

---@class AmimKeyAction
---@field startFocus boolean?
---@field endFocus boolean?
---@field state string?
---@field clearState boolean?
---@field holdTimer boolean?

---@type AmimKeyAction[]
local animKeyActions = {
    bowandarrow = {
        ["shoot attach"]     = { state = animStates.bowDraw },
        ["shoot min attack"] = { startFocus = true },
        ["shoot max attack"] = { state = animStates.bowHold, holdTimer = true },
        ["shoot release"]    = { endFocus = true },
        ["shoot min hit"]    = { endFocus = true, clearState = true },
        ["unequip start"]    = { endFocus = true, clearState = true },
    },
    crossbow = {
        ["shoot start"]       = { startFocus = true },
        ["shoot release"]     = { endFocus = true, state = animStates.crossbow },
        ["shoot follow stop"] = { endFocus = true, clearState = true },
    },
    throwweapon = {
        ["shoot start"]       = { startFocus = true },
        ["shoot min hit"]     = { endFocus = true, state = animStates.thrown },
        ["shoot follow stop"] = { clearState = true },
    },
}

local bowstringHeldTooLongCallback = time.registerTimerCallback(
    "bowstringHeldTooLong",
    function(currTimerId)
        if bowHoldTimerId == currTimerId and currentAnimState == animStates.bowHold then
            currentAnimState = animStates.bowHoldTooLong
        end
    end
)

local function handleAnimTextKey(group, key)
    local action = animKeyActions[group] and animKeyActions[group][key]
    if not action then return end

    if action.startFocus then tryStartFocusState() end
    if action.endFocus then tryEndFocusState() end
    if action.state then currentAnimState = action.state end
    if action.clearState then currentAnimState = nil end
    if action.holdTimer then
        bowHoldTimerId = bowHoldTimerId + 1
        time.newSimulationTimer(
            settingsFatigue.bowFatigue.holdDelay,
            bowstringHeldTooLongCallback,
            bowHoldTimerId
        )
    end
end

local function skillUsedHandler(skillID, options)
    if skillID ~= "marksman" or options.useType ~= skillUseHit then
        return
    end

    if settingsDamageMult.scaleXpWithMultiplier then
        if options.skillGain then
            options.skillGain = options.skillGain * lastDamageMult
        else
            options.scale = options.scale + lastDamageMult
        end
    end
end

I.AnimationController.addTextKeyHandler("bowandarrow", handleAnimTextKey)
I.AnimationController.addTextKeyHandler("crossbow", handleAnimTextKey)
I.AnimationController.addTextKeyHandler("throwweapon", handleAnimTextKey)
I.Combat.addOnHitHandler(AmmoHandler)
I.SkillProgression.addSkillUsedHandler(skillUsedHandler)

return {
    engineHandlers = {
        onUpdate = onUpdate,
        onSave = onSave,
        onLoad = onLoad,
    },
    eventHandlers = {
        OMWMusicCombatTargetsChanged = combatTracker.onCombatTargetsChanged,
        Bullseye_PlayHeadshotSFX = function(volume)
            ambient.playSound("critical damage", { volume = volume })
        end,
        Bullseye_hit = function(damageMult)
            lastDamageMult = damageMult
        end,
    }
}
