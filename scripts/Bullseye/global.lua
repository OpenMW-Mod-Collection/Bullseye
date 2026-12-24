---@omw-context global
local world = require("openmw.world")
local types = require("openmw.types")
local storage = require("openmw.storage")
local async = require("openmw.async")

local settingsCache = require("scripts.Bullseye.utils.settingsCache")
local headshotConfig = require("scripts.Bullseye.headshotConfig.parser")

local settingsNearHit = settingsCache.new(storage.globalSection("SettingsBullseye_nearHit"), async)

local function onActorActive(actor)
    if types.Player.objectIsInstance(actor) then
        return
    end

    local headshottable = headshotConfig.HeadshotModelOverride(actor)
    if headshottable ~= nil then
        actor:sendEvent("Bullseye_setHeadshottable", { headshottable = headshottable })
    end
end

local function retrieveAmmo(eventData)
    local ammoItem = world.createObject(eventData.itemRecordId, 1)
    ammoItem:moveInto(eventData.actor)
end

local function arrowLanded(eventData)
    local aggroEnabled = settingsNearHit.nearHitAggroEnabled
    if not aggroEnabled then return end

    local arrowPos = eventData.position
    local aggroDistance = settingsNearHit.aggroDistance
    for _, actor in ipairs(world.activeActors) do
        if actor:isValid()
            and not types.Player.objectIsInstance(actor)
            and not actor.type.isDead(actor)
            -- https://en.uesp.net/wiki/Morrowind:NPCs#Fight
            and actor.type.stats.ai.fight(actor).modified >= 83
            and (actor.position - arrowPos):length() <= aggroDistance
        then
            actor:sendEvent("StartAIPackage", { type = "Combat", target = eventData.actor })
        end
    end
end

local function changeTimeScaleForFocus(scale)
    world.setSimulationTimeScale(scale)
end

return {
    engineHandlers = {
        onActorActive = onActorActive,
    },
    eventHandlers = {
        Bullseye_retrieveAmmo = retrieveAmmo,
        -- requires Arrow Stick mod to work
        ArrowStick_PlaceNewArrow = arrowLanded,
        Bullseye_changeTimeScaleForFocus = changeTimeScaleForFocus,
    }
}
