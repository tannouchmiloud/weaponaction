ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

local lastWeapon = nil
local nearbyDistance = 150.0 -- Distance maximale pour voir le texte

-- Dictionnaire des noms des armes
local weaponNames = {
    [GetHashKey("WEAPON_UNARMED")] = "Non armé",
    [GetHashKey("WEAPON_KNIFE")] = "Couteau",
    [GetHashKey("WEAPON_NIGHTSTICK")] = "Matraque",
    [GetHashKey("WEAPON_HAMMER")] = "Marteau",
    [GetHashKey("WEAPON_BAT")] = "Batte",
    [GetHashKey("WEAPON_GOLFCLUB")] = "Club de golf",
    [GetHashKey("WEAPON_CROWBAR")] = "Pied-de-biche",
    [GetHashKey("WEAPON_BOTTLE")] = "Bouteille",
    [GetHashKey("WEAPON_DAGGER")] = "Dague",
    [GetHashKey("WEAPON_HATCHET")] = "Hachette",
    [GetHashKey("WEAPON_MACHETE")] = "Machette",
    [GetHashKey("WEAPON_SWITCHBLADE")] = "Couteau pliant",
    [GetHashKey("WEAPON_POOLCUE")] = "Queue de billard",
    [GetHashKey("WEAPON_WRENCH")] = "Clé à molette",
    [GetHashKey("WEAPON_BATTLEAXE")] = "Hache de combat",
    [GetHashKey("WEAPON_KNUCKLE")] = "Poing américain",
    [GetHashKey("WEAPON_FLASHLIGHT")] = "Lampe torche",
    [GetHashKey("WEAPON_PISTOL")] = "Glock 20",
    [GetHashKey("WEAPON_COMBATPISTOL")] = "Pistolet de combat",
    [GetHashKey("WEAPON_APPISTOL")] = "Glock 17",
    [GetHashKey("WEAPON_PISTOL50")] = "Pistolet calibre 50",
    [GetHashKey("WEAPON_HEAVYPISTOL")] = "Pistolet lourd",
    [GetHashKey("WEAPON_SNSPISTOL")] = "Pistolet SNS",
    [GetHashKey("WEAPON_VINTAGEPISTOL")] = "Pistolet vintage",
    [GetHashKey("WEAPON_REVOLVER")] = "Revolver",
    [GetHashKey("WEAPON_DOUBLEACTION")] = "Revolver double action",
    [GetHashKey("WEAPON_CERAMICPISTOL")] = "Pistolet en céramique",
    [GetHashKey("WEAPON_MICROSMG")] = "Micro SMG",
    [GetHashKey("WEAPON_SMG")] = "AR Pistol",
    [GetHashKey("WEAPON_ASSAULTSMG")] = "SMG d'assaut",
    [GetHashKey("WEAPON_MG")] = "Mitrailleuse",
    [GetHashKey("WEAPON_COMBATMG")] = "Mitrailleuse de combat",
    [GetHashKey("WEAPON_GUSENBERG")] = "Balayeuse Gusenberg",
    [GetHashKey("WEAPON_ASSAULTRIFLE")] = "Fusil d'assaut",
    [GetHashKey("WEAPON_CARBINERIFLE")] = "Carabine",
    [GetHashKey("WEAPON_ADVANCEDRIFLE")] = "Fusil avancé",
    [GetHashKey("WEAPON_SPECIALCARBINE")] = "Carabine spéciale",
    [GetHashKey("WEAPON_BULLPUPRIFLE")] = "Fusil bullpup",
    [GetHashKey("WEAPON_COMPACTRIFLE")] = "Draco",
    [GetHashKey("WEAPON_MUSKET")] = "Mousquet",
    [GetHashKey("WEAPON_PUMPSHOTGUN")] = "Fusil à pompe",
    [GetHashKey("WEAPON_SAWNOFFSHOTGUN")] = "Fusil à canon scié",
    [GetHashKey("WEAPON_ASSAULTSHOTGUN")] = "Fusil à pompe d'assaut",
    [GetHashKey("WEAPON_BULLPUPSHOTGUN")] = "Fusil à pompe bullpup",
    [GetHashKey("WEAPON_HEAVYSHOTGUN")] = "Fusil à pompe lourd",
    [GetHashKey("WEAPON_DBSHOTGUN")] = "Fusil à double canon",
    [GetHashKey("WEAPON_SNIPERRIFLE")] = "Fusil de sniper",
    [GetHashKey("WEAPON_HEAVYSNIPER")] = "Sniper lourd",
    [GetHashKey("WEAPON_MARKSMANRIFLE")] = "Fusil de précision",
    [GetHashKey("WEAPON_GRENADELAUNCHER")] = "Lance-grenades",
    [GetHashKey("WEAPON_RPG")] = "Lance-roquettes",
    [GetHashKey("WEAPON_MINIGUN")] = "Minigun",
    [GetHashKey("WEAPON_RAILGUN")] = "Fusil à rail",
    [GetHashKey("WEAPON_HOMINGLAUNCHER")] = "Lance-roquettes guidé",
    [GetHashKey("WEAPON_COMPACTLAUNCHER")] = "Lance-grenades compact",
    [GetHashKey("WEAPON_GRENADE")] = "Grenade",
    [GetHashKey("WEAPON_STICKYBOMB")] = "Charge collante",
    [GetHashKey("WEAPON_PROXMINE")] = "Mine de proximité",
    [GetHashKey("WEAPON_BZGAS")] = "Gaz BZ",
    [GetHashKey("WEAPON_MOLOTOV")] = "Cocktail Molotov",
    [GetHashKey("WEAPON_FIREEXTINGUISHER")] = "Extincteur",
    [GetHashKey("WEAPON_PETROLCAN")] = "Bidon d'essence",
    [GetHashKey("WEAPON_FLARE")] = "Fusée de détresse",
    [GetHashKey("WEAPON_BALL")] = "Balle",
    [GetHashKey("WEAPON_SNOWBALL")] = "Boule de neige",
    [GetHashKey("WEAPON_SMOKEGRENADE")] = "Grenade fumigène",
    [GetHashKey("WEAPON_FLAREGUN")] = "Pistolet de détresse",
    [GetHashKey("WEAPON_DIGISCANNER")] = "Scanner numérique",
}

-- Ajoutez d'autres armes si nécessaire


-- Ajoutez d'autres armes selon vos besoins

-- Fonction pour obtenir le nom de l'arme
local function GetWeaponName(weaponHash)
    return weaponNames[weaponHash] or "Arme inconnue"
end

-- Fonction pour dessiner du texte en 3D
local function Draw3DText(coords, text)
    local onScreen, _x, _y = World3dToScreen2d(coords.x, coords.y, coords.z)
    local camCoords = GetGameplayCamCoord()
    local dist = #(camCoords - coords)

    if dist < Config.MaxDistance then
        local scale = Config.TextScale / dist
        SetTextScale(scale, scale)
        SetTextFont(0)
        SetTextProportional(1)
        SetTextColour(128, 0, 128, 215) -- Couleur violette
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextOutline()
        SetTextCentre(1)

        BeginTextCommandDisplayText("STRING")
        AddTextComponentSubstringPlayerName(text)
        EndTextCommandDisplayText(_x, _y)
    end
end

-- Affiche le texte en 3D pour les joueurs proches
RegisterNetEvent('weapon_action:displayTextNearby')
AddEventHandler('weapon_action:displayTextNearby', function(playerId, text, playerCoords)
    local ped = PlayerPedId()
    local pedCoords = GetEntityCoords(ped)
    local distance = #(pedCoords - playerCoords)

    if distance <= nearbyDistance then
        local targetPed = GetPlayerPed(GetPlayerFromServerId(playerId))
        if DoesEntityExist(targetPed) then
            CreateThread(function()
                local displayTime = GetGameTimer() + 5000 -- Durée d'affichage (5 secondes)
                while GetGameTimer() < displayTime do
                    local coords = GetEntityCoords(targetPed) + vector3(0, 0, 1) -- Légèrement au-dessus de la tête
                    Draw3DText(coords, text)
                    Wait(0)
                end
            end)
        end
    end
end)

-- Détecte quand une arme est équipée par le joueur local
CreateThread(function()
    while true do
        Wait(500)

        local playerPed = PlayerPedId()
        local currentWeapon = GetSelectedPedWeapon(playerPed)

        -- Ignore si le joueur est désarmé
        if currentWeapon == GetHashKey("WEAPON_UNARMED") then
            lastWeapon = nil
        elseif currentWeapon ~= lastWeapon then
            local weaponName = GetWeaponName(currentWeapon)

            -- Notifie le serveur uniquement si une nouvelle arme est équipée
            TriggerServerEvent('weapon_action:notifyPlayers', GetPlayerServerId(PlayerId()), weaponName)
            lastWeapon = currentWeapon
        end
    end
end)
