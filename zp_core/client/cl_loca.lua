ESX = exports["es_extended"]:getSharedObject()



lib.registerContext({
  id = 'zpdev',
  title = Config.location.title,
  options = {
    {
    title = Config.location.voiture1,
    icon = Config.location.iconvoiture1,
    description = Config.location.descvoiture1,
 onSelect = function()
    playLocationProgress(Config.location.spawnvoiture1, Config.location.prixvehi1)
end

    },
    {
    title = Config.location.voiture2,
    icon = Config.location.iconvoiture2,
    description = Config.location.descvoiture2,
     onSelect = function()
    playLocationProgress(Config.location.spawnvoiture2, Config.location.prixvehi2)
            end
            
    },
  }
})

------------------------ ox target

exports.ox_target:addBoxZone({
  coords =  vector4(Config.location.poslocation),

  size = vec3(1, 1, 1),
  rotation = 45,
  debug = drawZones,
  options = {
      {
          name = 'box',
          event = 'zejay:zplocation',
          icon = 'fa-regular fa-user',
          label = "Location",
      }
  }
}) 


RegisterNetEvent('zejay:zplocation')
AddEventHandler('zejay:zplocation', function()
    lib.showContext('zpdev')
end)


------------------------------ Ped 
Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_y_hasjew_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(20)
    end
    ped = CreatePed("PED_TYPE_CIVFEMALE", "a_m_y_hasjew_01", Config.location.posped, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetEntityInvincible(ped, true)
    FreezeEntityPosition(ped, true)
end)


----------------- prog bar 

function playLocationProgress(voiture, prix)
    if lib.progressCircle({
        duration = 2000,
        position = 'bottom',
        useWhileDead = false,
        canCancel = false,
        disable = { car = true },
        anim = {
            dict = 'mp_common',
            clip = 'givetake1_a'
        }
    }) then 
        TriggerServerEvent('zejay:attemptLocation', voiture, tonumber(prix))
    end
end

----------- spawn véhicule 

RegisterNetEvent('zejay:clientSpawnVehicule')
AddEventHandler('zejay:clientSpawnVehicule', function(model, duration)
    local playerPed = cache.ped
    local coords = GetEntityCoords(playerPed)
    lib.requestModel(model)

    local veh = CreateVehicle(model, Config.location.spawnvehi + 1.0, GetEntityHeading(playerPed), true, false)
    TaskWarpPedIntoVehicle(playerPed, veh, -1)
    SetVehicleNumberPlateText(veh, Config.location.nomplaque ..math.random(100, 999))
    SetVehicleFuelLevel(veh, 100.0)
    SetEntityAsMissionEntity(veh, true, true)
    startLocationCountdown(duration)


    lib.notify({
        title = 'Location en cours',
        description = ('Ce véhicule sera récupéré dans %d minutes.'):format(Config.location.locatime / 60),
        type = 'inform'
    })


    CreateThread(function()
        Wait(duration * Config.location.locatime) 
        if DoesEntityExist(veh) then
            lib.notify({
                title = 'Location terminée',
                description = 'Le véhicule de location a été récupéré.',
                type = 'warning'
            })
            DeleteVehicle(veh)
        end
    end)
end)


------------- compte a rebour 
local locationTimerActive = false
local showLocationTimer = true
local endTime = 0

RegisterCommand("locatime", function()
    if not locationTimerActive then
        lib.notify({
            title = "Location",
            description = "Tu n'as pas de véhicule de location en cours.",
            type = "error"
        })
        return
    end

    showLocationTimer = not showLocationTimer

    if showLocationTimer then
        lib.notify({
            title = "Location",
            description = "Affichage du temps de location activé.",
            type = "inform"
        })
    else
        lib.notify({
            title = "Location",
            description = "Affichage du temps de location masqué.",
            type = "warning"
        })
        lib.hideTextUI()
    end
end)

function startLocationCountdown(duration)
    locationTimerActive = true
    endTime = GetGameTimer() + (duration * 1000)

    CreateThread(function()
        while locationTimerActive do
            local timeLeft = math.floor((endTime - GetGameTimer()) / 1000)

            if timeLeft <= 0 then
                locationTimerActive = false
                lib.hideTextUI()
                return
            end

            if showLocationTimer then
                local min = math.floor(timeLeft / 60)
                local sec = timeLeft % 60
                local countdownText = ('⏱️ Location : %02d:%02d restantes'):format(min, sec)

                lib.showTextUI(countdownText, {
                    position = 'top-center',
                    icon = 'fa-clock',
                    style = {
                        borderRadius = 4,
                        backgroundColor = '#111111dd',
                        color = '#ffffff',
                        fontSize = 18,
                        padding = '6px 12px',
                    }
                })
            end

            Wait(1000)
        end
    end)
end



------------- blips 
local blip = AddBlipForCoord(Config.location.poslocation) -- Remplace x, y, z par tes coordonnées

SetBlipSprite(blip, 225) -- Icône du blip (modifie selon tes besoins)
SetBlipDisplay(blip, 4) -- Affichage du blip sur la carte
SetBlipScale(blip, 0.8) -- Taille du blip
SetBlipColour(blip, 3) -- Couleur (modifie selon tes préférences)
SetBlipAsShortRange(blip, true) -- Rend le blip visible uniquement à proximité

BeginTextCommandSetBlipName("STRING")
AddTextComponentString(Config.location.title) -- Nom du blip affiché sur la carte
EndTextCommandSetBlipName(blip)
