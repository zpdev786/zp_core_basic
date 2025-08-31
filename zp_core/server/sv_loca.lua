ESX = nil

TriggerEvent('esx:getSharedObject', function(obj)
    ESX = obj
end)

-- 📦 Fonction pour logs Discord
local function sendLog(title, description, color)
    local embed = {{
        ["title"] = title,
        ["description"] = description,
        ["color"] = color or 16776960,
        ["footer"] = {["text"] = "ZP Location"}
    }}

    PerformHttpRequest(Config.location.webhook, function(err, text, headers) end, 'POST', json.encode({embeds = embed}), {
        ['Content-Type'] = 'application/json'
    })
end

-- 🚗 Vérifie l'argent du joueur, retire l'argent, et déclenche le spawn si ok
RegisterServerEvent('zejay:attemptLocation')
AddEventHandler('zejay:attemptLocation', function(vehicleModel, price)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)

    if xPlayer.getMoney() >= price then
        xPlayer.removeMoney(price)

        local timer = Config.location.locatime
        TriggerClientEvent('zejay:clientSpawnVehicule', src, vehicleModel, timer)

        sendLog(
            "🚗 Location effectuée",
            ("**%s** a loué **%s** pour **%d$**.")
                :format(GetPlayerName(src), vehicleModel, price),
            3145463
        )
    else
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Location échouée',
            description = "Tu n'as pas assez d'argent !",
            type = 'error'
        })

        sendLog(
            "⛔ Tentative échouée",
            ("**%s** a tenté de louer **%s** pour **%d$**, mais n'avait pas assez d'argent.")
                :format(GetPlayerName(src), vehicleModel, price),
            16711680
        )
    end
end)

--[[RegisterServerEvent('zejay:remove')
AddEventHandler('zejay:remove', function(type, amount, name)
    local xPlayer = ESX.GetPlayerFromId(source)
    if type == 'money' then
        xPlayer.removeMoney(amount)
    elseif type == 'item' then
        xPlayer.removeInventoryItem(name, amount)
    end
end)]]
