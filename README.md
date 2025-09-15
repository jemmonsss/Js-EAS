
````markdown
# 📢 Js-EAS (Emergency Alert System) – FiveM Resource

This resource adds a customizable **Emergency Alert System (EAS)** for your FiveM server.  
Admins (via ACE perms or IDs) can send alerts that display a popup with sound, scrolling text, and department-based styling.

---

## 🙏 Credits

This script was originally based on **[Emergency Alert System (A.K.A. Ear Assault System)](https://forum.cfx.re/t/emergency-alert-system-a-k-a-ear-assault-system/106179)** from the CFX.re forums.  
I have **updated and improved it** (with inspiration from [this community update](https://forum.cfx.re/t/emergency-alert-system-a-k-a-ear-assault-system/106179/238)) to make it:

- ✅ More user-friendly  
- ✅ Easier to configure  
- ✅ More reliable with modern FiveM builds  
- ✅ Expanded with new features (system title, scrolling text, animations, department styling, duration overrides, Discord logging)  

Big thanks to the original author and contributors 🙌

---

## ⚙️ Configuration

All options are inside **config.lua** under `Config.EAS`.

Example:
```lua
Config.EAS = {
    -- 📛 SYSTEM
    SystemName    = "Emergency Alert System", -- Title shown at top of popup

    -- 📢 AUDIO
    DefaultVolume = 0.5,              -- Default volume (0.0 - 1.0)
    DefaultSound  = "alert.mp3",      -- Fallback if department doesn’t set one
    PlayDuration  = 15000,            -- Default popup visible time (ms)

    -- 📜 LOGGING / DISCORD
    Webhook         = nil,            -- Discord webhook URL (nil = disabled)
    WebhookUsername = "EAS System",   -- Bot name in Discord
    WebhookAvatar   = "https://i.imgur.com/yourlogo.png", -- Profile picture for webhook bot

    -- 🔒 PERMISSIONS
    UseAcePermissions = true,         -- true = use ACE perms
    AcePermission     = "eas.command",-- ACE node to check
    Admins = {                        -- fallback admin list
        'license:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
        'fivem:5344250',
    },

    -- 📝 SCROLLING TEXT
    ScrollDirection = "left",         -- "left", "right", "none"
    ScrollSpeed     = 10,             -- seconds for text to cross screen

    -- 🎞️ POPUP ANIMATIONS
    PopupAnimationIn  = "fade",       -- "fade", "slide", "zoom"
    PopupAnimationOut = "fade",       -- "fade", "slide", "zoom", "none"

    -- 🏢 DEPARTMENTS
    Departments = {
        LSPD = {
            name     = "Los Santos Police Department",
            color    = "#1E90FF",
            sound    = "alert.mp3",
            duration = 10000 -- 👈 optional override (10s)
        },
        BCSO = {
            name     = "Blaine County Sheriff's Office",
            color    = "#008000",
            sound    = "alert.mp3",
        },
        SASP = {
            name     = "San Andreas State Police",
            color    = "#9400D3",
            sound    = "alert.mp3",
        },
        NWS = {
            name     = "National Weather Service",
            color    = "#FFD700",
            sound    = "weather.mp3",
            scroll   = "right",  -- override global scroll direction
            duration = 20000     -- override default duration (20s)
        },
        PURGE = {
            name     = "Annual Purge Announcement",
            color    = "#FF0000",
            sound    = "purge.mp3",
            scroll   = "left",
            duration = 30000     -- make Purge alerts last longer (30s)
        }
    }
}
```

---

## 🔑 Permissions

You can allow admins in **two ways**:

1. **ACE Permissions (recommended)**
   Add to your `server.cfg`:

   ```
   add_ace group.admin eas.command allow
   add_principal identifier.steam:110000xxxx group.admin
   ```

2. **Admins list (fallback)**
   Add Steam/FiveM license IDs in `Config.EAS.Admins`.

---

## 🖥️ Usage

Command format:

```
/eas [department]
```

Examples:

```
/eas LSPD
/eas NWS
/eas PURGE
```

* The command opens a text box for the admin.  
* Once submitted, the alert is broadcast to all players.  
* Popup shows with system title, department name, color, sound, and scrolling text.  
* Each department can override the global **duration, scroll direction, and sound**.  
* If configured, the alert also logs to Discord with department color and profile picture.  

---

## 🎨 Features

* ✅ **Popup UI** with configurable animations (`fade`, `slide`, `zoom`)  
* ✅ **System title** (`Config.EAS.SystemName`)  
* ✅ **Department-based colors, names, sounds, and durations**  
* ✅ **Scrolling alert text** (left/right/none, speed adjustable)  
* ✅ **Configurable volume & duration** (global or per-department)  
* ✅ **ACE perms or fallback admin list**  
* ✅ **Discord webhook logging** (optional, with username + avatar + department color embed)  
* ✅ **Department overrides** (sound, scroll, duration, color per department)  

---
