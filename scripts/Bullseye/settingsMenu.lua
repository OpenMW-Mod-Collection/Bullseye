---@omw-context menu
local I = require('openmw.interfaces')

I.Settings.registerPage {
    key = 'Bullseye',
    l10n = 'Bullseye',
    name = 'page_name',
    description = 'page_description',
}

I.Settings.registerGroup {
    key = 'SettingsBullseye_playerStats',
    page = 'Bullseye',
    l10n = 'Bullseye',
    name = 'playerStats_groupName',
    description = 'playerStats_groupDesc',
    permanentStorage = true,
    order  = 0,
    settings = {
        {
            key = 'movementDebuff',
            name = 'movementDebuff_name',
            description = 'movementDebuff_desc',
            renderer = 'number',
            default = 15,
        },
        {
            key = 'sneakBuff',
            name = 'sneakBuff_name',
            description = 'sneakBuff_desc',
            renderer = 'number',
            default = 10,
        },
    }
}

I.Settings.registerGroup {
    key = 'SettingsBullseye_GMSTs',
    page = 'Bullseye',
    l10n = 'Bullseye',
    name = 'GMSTs_groupName',
    description = "GMSTs_groupDesc",
    permanentStorage = true,
    order = 5,
    settings = {
        {
            key = 'projectileSpeeds',
            name = 'projectileSpeeds_name',
            description = 'projectileSpeeds_desc',
            renderer = 'multiInput_V1',
            default = {
                minSpeed = 1000,
                maxSpeed = 8000,
            },
            argument = {
                mode = 'number',
                keys = { 'minSpeed', 'maxSpeed' },
                l10n = 'Bullseye',
                min = {
                    minSpeed = 0,
                    maxSpeed = 0,
                },
            },
        },
        {
            key = 'thrownSpeeds',
            name = 'thrownSpeeds_name',
            description = 'thrownSpeeds_desc',
            renderer = 'multiInput_V1',
            default = {
                minSpeed = 1000,
                maxSpeed = 4000,
            },
            argument = {
                mode = 'number',
                keys = { 'minSpeed', 'maxSpeed' },
                l10n = 'Bullseye',
                min = {
                    minSpeed = 0,
                    maxSpeed = 0,
                },
            },
        },
    }
}
