ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

-- Notifie les joueurs proches du joueur ayant sorti une arme
RegisterNetEvent('weapon_action:notifyPlayers')
AddEventHandler('weapon_action:notifyPlayers', function(playerId, weaponName)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then
        local playerName = xPlayer.getName()
        local fullText = "* " .. playerName .. " a sorti une arme ( " .. weaponName .. " ) *"

        -- Récupère la position du joueur côté serveur
        local playerPed = GetPlayerPed(playerId)
        local playerCoords = GetEntityCoords(playerPed)

        -- Envoie l'événement aux joueurs proches
        TriggerClientEvent('weapon_action:displayTextNearby', -1, playerId, fullText, playerCoords)
    end
end)