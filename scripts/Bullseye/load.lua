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
            for key, default in pairs(defaults) do
                GMSTs[key] = settings
                    and settings:get(key)
                    or default
            end
        end
    }
}
