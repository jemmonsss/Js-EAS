Config = {}

Config.EAS = {
    -- 📢 AUDIO SETTINGS
    DefaultVolume = 0.5,              -- Default alert volume (0.0 = mute, 1.0 = max)
    DefaultSound  = "alert.mp3",      -- Fallback sound if department doesn’t define one
    PlayDuration  = 15000,            -- How long (in ms) the popup stays visible (15 seconds = 15000)

    -- 📜 LOGGING / DISCORD WEBHOOK
    Webhook         = nil,            -- Discord Webhook URL (set to nil to disable logging)
    WebhookUsername = "EAS System",   -- Name of the bot that posts alerts to Discord
    WebhookAvatar   = "https://files.fivemerr.com/images/518767bf-da10-4c4f-98c9-a63fe98947b2.png", -- Profile picture for the webhook bot

    -- 🔒 PERMISSIONS
    UseAcePermissions = true,         -- true = use ACE permissions (recommended)
    AcePermission     = "eas.command",-- ACE node (example: add_ace group.admin eas.command allow)
    Admins = {                        -- Fallback list of admins (Steam/FiveM identifiers)
        'license:733427143ead3ec06f6ac051e369d7f62f8ca90c', -- Example admin #1 set to mine J_emmons_07
        'fivem:5344250',                                     -- Example admin #2 set to mine J_emmons_07
    },

    -- 📝 SCROLLING TEXT
    ScrollDirection = "left",         -- Options: "left", "right", "none"
    ScrollSpeed     = 10,             -- Seconds for text to scroll fully across screen (higher = slower)

    -- 🎞️ POPUP ANIMATIONS
    PopupAnimationIn  = "fade",       -- How the alert appears ("fade", "slide", "zoom")
    PopupAnimationOut = "fade",       -- How the alert disappears ("fade", "slide", "zoom", "none")

    -- 🏢 DEPARTMENTS (each one can override sound, color, and scroll)
    Departments = {
        LSPD = {
            name  = "Los Santos Police Department", -- Display name
            color = "#1E90FF",                      -- Embed/UI color (Discord + popup border)
            sound = "alert.mp3"                     -- Department-specific alert sound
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
            scroll = "right" -- override global ScrollDirection just for NWS
        },
        PURGE = {
            name   = "Annual Purge Announcement",
            color  = "#FF0000",
            sound = "alert.mp3",
            scroll = "left" -- override global ScrollDirection just for Purge
        }
    }
}
