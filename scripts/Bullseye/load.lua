---@omw-context load
local content = require("openmw.content")
local storage = require("openmw.storage")

local defaults = {
    projectileMinSpeed = 1000,
    projectileMaxSpeed = 8000,
    thrownWeaponMinSpeed = 1000,
    thrownWeaponMaxSpeed = 4000,
}
local GMSTs = content.gameSettings.records

GMSTs.projectileThrownStoreChance = 0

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
