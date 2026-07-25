---@diagnostic disable: missing-fields
---@omw-context player
local I = require("openmw.interfaces")

I.Settings.registerPage {
    key = "TextSetDemo",
    l10n = "none",
    name = "TextSet Demo",
    description = "Hi, I am a demo script for demonstrating how Text Set settings renderer looks and gets registered.",
}

I.Settings.registerGroup {
    key = "SettingsTextSetDemo",
    page = "TextSetDemo",
    l10n = "none",
    name = "TextSet Demo",
    description = "Add and remove entries to see the renderer in action.",
    permanentStorage = true,
    settings = {
        {
            key = "factions",
            name = "Some Factions",
            description = "This is a set-like map. Meaning, these values are actually indices of a [ [text] = true ] table.\n\n" ..
                "Any text you input will be cast to lowercase for ease of use down the line (it can be disabled).",
            renderer = "TextSet_V1",
            argument = {
                lower = true, -- optional, defaults to false
            },
            default = {
                -- [!] argument.lower does not lowercase the default values for you
                ["fighters guild"] = true,
                ["thieves guild"] = true,
            },
        },
    },
}
