-- ===== EAS Client =====

-- Show the on-screen keyboard and send message to server
RegisterNetEvent("alert:OpenInputBox")
AddEventHandler("alert:OpenInputBox", function(departmentKey)
    -- Prompt user
    DisplayOnscreenKeyboard(1, "FMMC_KEY_TIP8", "", "", "", "", "", 255)
    while UpdateOnscreenKeyboard() == 0 do
        Wait(0)
    end

    local message = GetOnscreenKeyboardResult()
    if message and message ~= "" then
        TriggerServerEvent("alert:submitMessage", message, departmentKey)
    else
        print("[EAS] No message entered.")
    end
end)

-- Render alert (NUI)
local function displayAlert(departmentKey, message)
    local dep     = Config.EAS.Departments[departmentKey] or {}
    local issuer  = dep.name or "Unknown Department"
    local sound   = dep.sound or Config.EAS.DefaultSound or "alert.mp3"
    local color   = dep.color or "#FF0000"
    local volume  = Config.EAS.DefaultVolume or 0.5
    local scroll  = dep.scroll or Config.EAS.ScrollDirection or "left"
    local speed   = Config.EAS.ScrollSpeed or 10
    local popupIn = Config.EAS.PopupAnimationIn or "fade"
    local popupOut= Config.EAS.PopupAnimationOut or "fade"

    SendNUIMessage({
        type    = "alert",
        issuer  = issuer,
        message = message,
        sound   = sound,
        volume  = volume,
        color   = color,
        scroll  = scroll,
        speed   = speed,
        popupIn = popupIn,
        popupOut= popupOut
    })
end

RegisterNetEvent('alert:display')
AddEventHandler('alert:display', function(departmentKey, departmentName, message)
    displayAlert(departmentKey, message)
end)

-- Optional: chat suggestion for players who can use it (client-side)
CreateThread(function()
    -- Only add suggestion if the chat resource is running
    if GetResourceState('chat') == 'started' then
        TriggerEvent('chat:addSuggestion', '/eas', 'Send an Emergency Alert', {
            { name = 'department', help = 'Department key (e.g., LSPD, BCSO, SASP, NWS, PURGE)' }
        })
    end
end)
