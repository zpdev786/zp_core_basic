ESX = exports["es_extended"]:getSharedObject()



lib.registerContext({
  id = 'zpdev',
  title = 'Prérequis',
  options = {
              {
    title = Config.zp.title3,
    icon = Config.zp.icon3,
 onSelect = function()
        lib.alertDialog({
            header = Config.zp.nomrp,
            content = Config.zp.description3,
            centered = true,
            cancel = true
        })
    end
    },
    {
    title = Config.zp.title,
    icon = Config.zp.icon,
    menu = 'zp_touche',
    },
        {
    title = Config.zp.title2,
    icon = Config.zp.icon2,
    menu = 'zp_commande',
    },
  
    }
  })

lib.registerContext({
  id = 'zp_touche',
  title = 'Touches du serveur',
     menu = 'zpdev',
  onBack = function()
  end,
  options = {
    {
    title = Config.zp2.touche1,
    icon = Config.zp2.icontouche1,
    description = Config.zp2.description1,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche1},
    },
    },
    {
    title = Config.zp2.touche2,
    icon = Config.zp2.icontouche2,
    description = Config.zp2.description2,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche2},
    },
    },
    {
    title = Config.zp2.touche3,
    icon = Config.zp2.icontouche3,
    description = Config.zp2.description3,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche3},
    },
    },
    {
    title = Config.zp2.touche4,
    icon = Config.zp2.icontouche4,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche4},
    },
    },
    {
    title = Config.zp2.touche5,
    icon = Config.zp2.icontouche5,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche5},
    },
    },
    {
    title = Config.zp2.touche6,
    icon = Config.zp2.icontouche6,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche6},
    },
    },
    {
    title = Config.zp2.touche7,
    icon = Config.zp2.icontouche7,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche7},
    },
    },
    {
    title = Config.zp2.touche8,
    icon = Config.zp2.icontouche8,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche8},
    },
    },
    {
    title = Config.zp2.touche9,
    icon = Config.zp2.icontouche9,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche9},
    },
    },
    {
    title = Config.zp2.touche10,
    icon = Config.zp2.icontouche10,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche10},
    },
    },
    {
    title = Config.zp2.touche11,
    icon = Config.zp2.icontouche11,
    metadata = {
      {label = 'Touche ', value = Config.zp2.metatouche11},
    },
    },
    }
  })

  

lib.registerContext({
  id = 'zp_commande',
  title = 'Commandes du serveur',
   menu = 'zpdev',
  onBack = function()
  end,
  options = {
    {
    title = Config.zp3.title,
    icon = Config.zp3.icon,
    description = Config.zp3.description,
    },
 {
    title = Config.zp3.title2,
    icon = Config.zp3.icon2,
    description = Config.zp3.description2,
    },
     {
    title = Config.zp3.title3,
    icon = Config.zp3.icon3,
    description = Config.zp3.description3,
    },
     {
    title = Config.zp3.title4,
    icon = Config.zp3.icon4,
    description = Config.zp3.description4,
    },
     {
    title = Config.zp3.title5,
    icon = Config.zp3.icon5,
    description = Config.zp3.description5,
    },
     {
    title = Config.zp3.title6,
    icon = Config.zp3.icon6,
    description = Config.zp3.description6,
    },
     {
    title = Config.zp3.title7,
    icon = Config.zp3.icon7,
    description = Config.zp3.description7,
    },
     {
    title = Config.zp3.title8,
    icon = Config.zp3.icon8,
    description = Config.zp3.description8,
    },
     {
    title = Config.zp3.title9,
    icon = Config.zp3.icon9,
    description = Config.zp3.description9,
    },

     {
    title = Config.zp3.title10,
    icon = Config.zp3.icon10,
    description = Config.zp3.description10,
    },
        {
    title = Config.zp3.title11,
    icon = Config.zp3.icon11,
    description = Config.zp3.description11,
    },

    }
  })

  local blipVisible = false
local blip = nil

RegisterCommand("pre", function()
    if not blipVisible then
        local x, y, z = Config.tutomenu.x, Config.tutomenu.y, Config.tutomenu.z -- Coordonnées du blip
        blip = AddBlipForCoord(x, y, z)
        SetBlipSprite(blip, Config.zpblips.sprite) -- Icône du blip
        SetBlipColour(blip, Config.zpblips.colour) -- Couleur du blip
        SetBlipScale(blip, Config.zpblips.scale) -- Taille du blip
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(Config.zpblips.nomblips)
        EndTextCommandSetBlipName(blip)
        blipVisible = true
        lib.notify({
    title = 'Prérequis',
    description = 'Le point GPS vient de s\'afficher',
    type = 'success'
})
    else
        RemoveBlip(blip)
        blipVisible = false
               lib.notify({
    title = 'Prérequis',
    description = 'Le point GPS vient de s\'enlever ',
    type = 'warning'
})
    end
end, false)

------------------------ Ped ------------------------
Citizen.CreateThread(function()
	local hash = GetHashKey("a_m_m_beach_01")
	while not HasModelLoaded(hash) do
	RequestModel(hash)
	Wait(1000)
	end
	ped = CreatePed("a_m_m_beach_01", "a_m_m_beach_01", Config.tutomenu.x, Config.tutomenu.y, Config.tutomenu.z, Config.tutomenu.h, false, true)
	SetBlockingOfNonTemporaryEvents(ped, true)
	SetEntityInvincible(ped, true)
	FreezeEntityPosition(ped, true)
end)

------------------------ Ped ------------------------
---
------------------------ ox target ------------------------

exports.ox_target:addBoxZone({
  coords =  vec3(Config.tutomenu.x, Config.tutomenu.y, Config.tutomenu.z + 1),

  size = vec3(1, 1, 1),
  rotation = 45,
  debug = drawZones,
  options = {
      {
          name = 'box',
          event = 'zejay:tutomenu',
          icon = 'fa-regular fa-user',
          label = "Bien commencer votre vie",
      }
  }
}) 
RegisterNetEvent('zejay:tutomenu')
AddEventHandler('zejay:tutomenu', function()
    lib.showContext('zpdev')
end)
------------------------ ox target ------------------------