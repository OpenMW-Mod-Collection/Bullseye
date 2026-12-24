---@omw-context load
local content = require("openmw.content")
local storage = require("openmw.storage")

local defaults = {
    fProjectileMinSpeed = 1000,
    fProjectileMaxSpeed = 8000,
    fThrownWeaponMinSpeed = 1000,
    fThrownWeaponMaxSpeed = 4000,
}
local GMSTs = content.gameSettings.records

GMSTs.fProjectileThrownStoreChance = 0

return {
    engineHandlers = {
        onContentFilesLoaded = function()
            local settings = storage.globalSection("SettingsBullseye_GMSTs")
            local projectileSpeeds = settings:get("projectileSpeeds") or {}
            local thrownSpeeds = settings:get("thrownSpeeds") or {}

            GMSTs.fProjectileMinSpeed = projectileSpeeds.minSpeed or defaults.fProjectileMinSpeed
            GMSTs.fProjectileMaxSpeed = projectileSpeeds.maxSpeed or defaults.fProjectileMaxSpeed
            GMSTs.fThrownWeaponMinSpeed = thrownSpeeds.minSpeed or defaults.fThrownWeaponMinSpeed
            GMSTs.fThrownWeaponMaxSpeed = thrownSpeeds.maxSpeed or defaults.fThrownWeaponMaxSpeed
        end
    }
}
