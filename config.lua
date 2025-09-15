Config = {}

Config.EAS = {
    -- 📢 SYSTEM NAME
    SystemName = "EMERGENCY ALERT SYSTEM", -- What shows at the top of the UI

    -- 📢 AUDIO SETTINGS
    DefaultVolume = 0.5,
    DefaultSound  = "alert.mp3",
    PlayDuration  = 15000,

    -- 📜 LOGGING / DISCORD WEBHOOK
    Webhook         = nil,
    WebhookUsername = "EAS System",
    WebhookAvatar   = "https://files.fivemerr.com/images/518767bf-da10-4c4f-98c9-a63fe98947b2.png",

    -- 🔒 PERMISSIONS
    UseAcePermissions = true,
    AcePermission     = "eas.command",
    Admins = {
        'license:733427143ead3ec06f6ac051e369d7f62f8ca90c',
        'fivem:5344250',
    },

    -- 📝 COMMAND CONFIG
    Command = {
        Name = "eas",                                -- Command name (/eas)
        Description = "Send an Emergency Alert",     -- Chat suggestion description
        DepartmentArgHelp = "Department key (e.g., LSPD, BCSO, SASP, NWS, PURGE)"
    },

    -- 📝 SCROLLING TEXT
    ScrollDirection = "left",
    ScrollSpeed     = 10,

    -- 🎞️ POPUP ANIMATIONS
    PopupAnimationIn  = "fade",
    PopupAnimationOut = "fade",

    -- 🏢 DEPARTMENTS
    Departments = {
        LSPD = {
            name  = "Los Santos Police Department",
            color = "#1E90FF",
            sound = "alert.mp3"
        },
        BCSO = {
            name  = "Blaine County Sheriff's Office",
            color = "#008000",
            sound = "alert.mp3"
        },
        SASP = {
            name  = "San Andreas State Police",
            color = "#9400D3",
            sound = "alert.mp3"
        },
        NWS = {
            name   = "National Weather Service",
            color  = "#FFD700",
            sound  = "alert.mp3",
            scroll = "right"
        },
        PURGE = {
            name   = "Annual Purge Announcement",
            color  = "#FF0000",
            sound  = "alert.mp3",
            scroll = "left"
        }
    }
}
