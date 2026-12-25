---@omw-context global
local I = require("openmw.interfaces")
local core = require("openmw.core")

local arrowStickInstalled = core.contentFiles.has("ArrowStick.omwscripts")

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
    key = 'SettingsBullseye_marksmanFocus',
    page = 'Bullseye',
    l10n = 'Bullseye',
    name = 'marksmanFocus_groupName',
    description = "marksmanFocus_groupDesc",
    permanentStorage = true,
    order = 1,
    settings = {
        {
            key = 'focusMode',
            name = 'focusMode_name',
            renderer = 'SuperSelect4',
            default = "focusMode_outsideCombat",
            argument = {
                items = {
                    "focusMode_always",
                    "focusMode_outsideCombat",
                    "focusMode_disabled"
                },
                l10n = "Bullseye",
                width = 200,
            }
        },
        {
            key  = 'minFocusTimeScale',
            name = 'minFocusTimeScale_name',
            description = 'minFocusTimeScale_desc',
            renderer = 'SuperSlider7',
            default = 50,
            argument = {
                min = 1,
                max = 100,
                step = 1,
                default = 50,
                unit = "%",
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
    }
}

I.Settings.registerGroup {
    key = 'SettingsBullseye_fatigue',
    page = 'Bullseye',
    l10n = 'Bullseye',
    name = 'fatigue_groupName',
    description = 'fatigue_groupDesc',
    permanentStorage = true,
    order  = 2,
    settings = {
        {
            key = 'bowFatigue',
            name = 'bowFatigue_name',
            description = 'bowFatigue_desc',
            renderer = 'multiInput_V1',
            default = {
                drawRate = 7.5,
                holdDelay = 1,
                holdRate = 20,
                maxDamageFactor = 0.1,
                maxExtraDrain = 5,
            },
            argument = {
                mode = 'number',
                keys = {
                    'drawRate',
                    "SEPARATOR",
                    'holdDelay',
                    'holdRate',
                    "SEPARATOR",
                    'maxDamageFactor',
                    'maxExtraDrain'
                },
                l10n = 'Bullseye',
                min = {
                    drawRate = 0,
                    holdDelay = 0,
                    holdRate = 0,
                    maxDamageFactor = 0,
                    maxExtraDrain = 0,
                },
            },
        },
        {
            key = 'crossbowFatigue',
            name = 'crossbowFatigue_name',
            description = 'crossbowFatigue_desc',
            renderer = 'multiInput_V1',
            default = {
                reloadRate = 12.5,
                maxDamageFactor = 0.1,
                maxExtraDrain = 5,
            },
            argument = {
                mode = 'number',
                keys = {
                    'reloadRate',
                    "SEPARATOR",
                    'maxDamageFactor',
                    'maxExtraDrain'
                },
                l10n = 'Bullseye',
                min = {
                    reloadRate = 0,
                    maxDamageFactor = 0,
                    maxExtraDrain = 0,
                },
            },
        },
        {
            key = 'thrownFatigue',
            name = 'thrownFatigue_name',
            description = 'thrownFatigue_desc',
            renderer = 'multiInput_V1',
            default = {
                throwRate = 5,
                weightFactor = 2,
                maxExtraDrain = 3,
            },
            argument = {
                mode = 'number',
                keys = {
                    'throwRate',
                    "SEPARATOR",
                    'weightFactor',
                    'maxExtraDrain'
                },
                l10n = 'Bullseye',
                min = {
                    throwRate = 0,
                    weightFactor = 0,
                    maxExtraDrain = 0,
                },
            },
        },
    }
}

I.Settings.registerGroup {
    key = 'SettingsBullseye_damageMult',
    page = 'Bullseye',
    l10n = 'Bullseye',
    name = 'damageMult_groupName',
    description = "damageMult_groupDesc",
    permanentStorage = true,
    order = 3,
    settings = {
        {
            key = 'baseMult',
            name = 'baseMult_name',
            renderer = 'number',
            default = 1,
        },
        {
            key = 'distanceThresholds',
            name = 'distanceThresholds_name',
            description = 'distanceThresholds_desc',
            renderer = 'multiInput_V1',
            default = {
                falloffDistance = 800,
                increaseDistance = 1500,
            },
            argument = {
                mode = 'number',
                keys = { 'falloffDistance', 'increaseDistance' },
                l10n = 'Bullseye',
                min = {
                    falloffDistance = 0,
                    increaseDistance = 0,
                },
            },
        },
        {
            key = 'distanceRates',
            name = 'distanceRates_name',
            description = 'distanceRates_desc',
            renderer = 'multiInput_V1',
            default = {
                falloffRate = 1,
                increaseRate = .25,
            },
            argument = {
                mode = 'number',
                keys = { 'falloffRate', 'increaseRate' },
                l10n = 'Bullseye',
            },
        },
        {
            key  = 'headshotMultiplier',
            name = 'headshotMultiplier_name',
            description = "headshotMultiplier_desc",
            renderer = 'number',
            default = .5,
        },
        {
            key = 'totalMultBounds',
            name = 'totalMultBounds_name',
            description = 'totalMultBounds_desc',
            renderer = 'multiInput_V1',
            default = {
                maxTotalMult = 3,
                minTotalMult = .25,
            },
            argument = {
                mode = 'number',
                keys = { 'maxTotalMult', 'minTotalMult' },
                l10n = 'Bullseye',
                min = {
                    maxTotalMult = 0,
                    minTotalMult = 0,
                },
            },
        },
        {
            key  = 'scaleXpWithMultiplier',
            name = 'scaleXpWithMultiplier_name',
            description = 'scaleXpWithMultiplier_desc',
            renderer = 'checkbox',
            default = true,
        },
        {
            key = 'headshotSFXVolume',
            name = 'headshotSFXVolume_name',
            description = "headshotSFXVolume_desc",
            renderer = 'number',
            default = 1,
        },
        {
            key = 'showMultMessage',
            name = 'showMultMessage_name',
            renderer = 'checkbox',
            default = true,
        },
    }
}

I.Settings.registerGroup {
    key = 'SettingsBullseye_ammoRetrieval',
    page = 'Bullseye',
    l10n = 'Bullseye',
    name = 'ammoRetrieval_groupName',
    description = "ammoRetrieval_groupDesc",
    permanentStorage = true,
    order = 4,
    settings = {
        {
            key = 'retrievalChances',
            name = 'retrievalChances_name',
            description = 'retrievalChances_desc',
            renderer = 'MultiSlider_V1',
            default = {
                arrows = 25,
                bolts = 25,
                thrown = 75,
            },
            argument = {
                default = {
                    arrows = 25,
                    bolts = 25,
                    thrown = 75,
                },
                keys = {
                    'arrows',
                    'bolts',
                    'thrown'
                },
                l10n = 'Bullseye',
                min = 0,
                max = 100,
                step = 1,
                unit = "%",
                showDefaultMark = true,
                showResetButton = true,
                tinyReset = true,
            },
        },
        {
            key = 'retrieveEnchantedProjectiles',
            name = 'retrieveEnchantedProjectiles_name',
            description = "retrieveEnchantedProjectiles_desc",
            renderer = 'checkbox',
            default = false,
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

I.Settings.registerGroup {
    key = 'SettingsBullseye_nearHit',
    page = 'Bullseye',
    l10n = 'Bullseye',
    name = 'nearHit_groupName',
    description = "nearHit_groupDesc",
    permanentStorage = true,
    order = 6,
    settings = {
        {
            key = 'nearHitAggroEnabled',
            name = 'nearHitAggroEnabled_name',
            description = "nearHitAggroEnabled_desc",
            renderer = 'checkbox',
            default = true,
            argument = {
                disabled = arrowStickInstalled
            }
        },
        {
            key  = 'aggroDistance',
            name = 'aggroDistance_name',
            description = "aggroDistance_desc",
            renderer = 'number',
            default = 1500,
            min = 0,
            argument = {
                disabled = arrowStickInstalled
            }
        },
    }
}
