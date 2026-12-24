---@omw-context load
local content = require("openmw.content")
local storage = require("openmw.storage")

local GMSTs = content.gameSettings.records

GMSTs.fProjectileThrownStoreChance = 0

return {
    engineHandlers = {
        onContentFilesLoaded = function()
            local settings = storage.globalSection("SettingsBullseye_GMSTs")
            local projectileSpeeds = settings:get("projectileSpeeds")
            local thrownSpeeds = settings:get("thrownSpeeds")

            GMSTs.fProjectileMinSpeed = projectileSpeeds.minSpeed
            GMSTs.fProjectileMaxSpeed = projectileSpeeds.maxSpeed
            GMSTs.fThrownWeaponMinSpeed = thrownSpeeds.minSpeed
            GMSTs.fThrownWeaponMaxSpeed = thrownSpeeds.maxSpeed
        end
    }
}
