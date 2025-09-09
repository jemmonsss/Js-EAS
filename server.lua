-- ===== EAS Server =====

-- Basic auth check (ACE first, then Admins fallback)
local function isAuthorized(src)
    if src == 0 then return true end -- console
    if Config.EAS.UseAcePermissions and IsPlayerAceAllowed(src, Config.EAS.AcePermission or "eas.command") then
        return true
    end
    local ids = GetPlayerIdentifiers(src)
    for _, allow in ipairs(Config.EAS.Admins or {}) do
        local allowLower = allow:lower()
        for _, pid in ipairs(ids) do
            if pid:lower() == allowLower then
                return true
            end
        end
    end
    return false
end

-- Convert #RRGGBB -> decimal for Discord embed color
local function hexToDecimal(hex)
    hex = tostring(hex or "#FF0000"):gsub("#","")
    return tonumber(hex, 16) or 16711680
end

-- /eas [DEPARTMENT]
RegisterCommand("eas", function(source, args, raw)
    if not isAuthorized(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = { '^1EAS', '^7You are not authorized to use this command.' }
        })
        return
    end

    local deptKey = (args[1] or ""):upper()
    if deptKey == "" then
        TriggerClientEvent('chat:addMessage', source, {
            args = { '^3EAS', '^7Usage: /eas [department]  e.g., /eas LSPD' }
        })
        return
    end

    if not Config.EAS.Departments[deptKey] then
        local valid = {}
        for k,_ in pairs(Config.EAS.Departments) do valid[#valid+1] = k end
        table.sort(valid)
        TriggerClientEvent('chat:addMessage', source, {
            args = { '^3EAS', ('^7Unknown department: ^1%s^7. Valid: %s'):format(deptKey, table.concat(valid, ", ")) }
        })
        return
    end

    -- Open the input box on the caller's client
    TriggerClientEvent("alert:OpenInputBox", source, deptKey)
end, false)

-- Receive text from client and broadcast
RegisterNetEvent("alert:submitMessage", function(message, departmentKey)
    local src = source
    if not isAuthorized(src) then return end

    message = tostring(message or ""):gsub("^%s*(.-)%s*$","%1")
    if message == "" then return end

    local dep = Config.EAS.Departments[departmentKey] or {
        name="Unknown Department", color="#FF0000", sound=Config.EAS.DefaultSound
    }

    -- Broadcast to all clients (client applies the rest from shared config)
    TriggerClientEvent("alert:display", -1, departmentKey, dep.name, message)

    -- Optional webhook logging
    if Config.EAS.Webhook then
        PerformHttpRequest(
            Config.EAS.Webhook,
            function() end,
            "POST",
            json.encode({
                username   = Config.EAS.WebhookUsername or "EAS System",
                avatar_url = Config.EAS.WebhookAvatar or nil,
                embeds = {{
                    title = "🚨 Emergency Alert Issued",
                    description = ("**Department:** %s\n**Message:** %s\n**By:** %s"):format(
                        dep.name,
                        message,
                        GetPlayerName(src) or "Console"
                    ),
                    color = hexToDecimal(dep.color),
                    footer = { text = os.date("Issued on %m/%d/%Y at %I:%M %p") }
                }}
            }),
            { ["Content-Type"] = "application/json" }
        )
    end
end)

-- Optional: log command ready + (server-side) usage hint
AddEventHandler('onResourceStart', function(res)
    if res ~= GetCurrentResourceName() then return end
    print(('[EAS] /eas command registered. ACE=%s (node=%s)'):format(
        tostring(Config.EAS.UseAcePermissions),
        Config.EAS.AcePermission or "eas.command"
    ))
end)
