Config = {}

-------------------------- distri

Config.machine = {
titlecafe     = "Machine à café",
titledistri   = "Achète ton soda",
titlewater    = "Glou glou glou",
titlefood     = "Salade, tomate, oignon… chef ?",

targetcafe    = "Acheter un café",
targetwater   = "Acheter de l'eau",
targetdistri  = "Acheter un soda",
targetfood    = "Acheter de la nourriture",

}

Config.Webhook = '...'

Config.mach = {
    cafe = {
        {
            name = 'coffee',
            label = 'Café',
            description = 'Pour bien commencer la journée',
            price = 10
        },
        {
            name = 'ristretto',
            label = 'Ristretto',
            description = 'Pour une dose de caféine express',
            price = 5
        },
        {
            name = 'long_coffee',
            label = 'Café allongé',
            description = 'Pour savourer chaque gorgée',
            price = 5
        }
    },
    distri = {
        {
            name = 'coca',
            label = 'Coca',
            description = 'Pour une pause pétillante',
            price = 10
        },
        {
            name = 'ice_tea',
            label = 'Ice Tea',
            description = 'Pour une fraîcheur douce et sucrée',
            price = 5
        },
        {
            name = 'sprunk',
            label = 'Sprunk',
            description = 'Pour un coup de boost sucré',
            price = 5
        }
    },
    water = {
        {
            name = 'water',
            label = 'Bouteille d\'eau',
            description = 'Pour te désaltérer',
            price = 10
        }
    },
    food = {
        {
            name = 'bread',
            label = 'Pain',
            description = 'Pour calmer une petite faim',
            price = 10
        },
                {
            name = 'burger',
            label = 'Hamburger',
            description = 'Pour reprendre des forces',
            price = 10
        },
                {
            name = 'hotdog',
            label = 'Hot-Dog',
            description = 'Pour une pause gourmande sur le pouce',
            price = 10
        },
    }
}


Config.propscafe = {
    'prop_vend_coffe_01',
    'prop_coffee_mac_01'
}
Config.propsdistri = {
    'prop_vend_soda_01',
    'prop_vend_soda_02',
    'prop_food_cb_soda_01',
    'prop_food_bs_soda_02',
    'prop_food_cb_soda_02',
    'prop_food_bs_soda_01',
}
Config.propswater = {
    'prop_vend_water_01',
    'prop_vend_fags_01'
}

Config.propsfood = {
    'v_68_fridgefood',
    'prop_food_van_02',
    'prop_food_van_01',
    'v_med_lab_fridge',
    'prop_vend_snack_01',
    'prop_vend_snack_01_tu',
    'prop_vend_fridge01',
    'prop_vend_msnack_01',
    'prop_candy_pqs',
    'prop_hotdogstand_01',
    'prop_burgerstand_01',
}

-------------------------- distri
-------------------------- location 

Config.location = {
poslocation = vector4(-348.63766479492, -815.96899414062, 31.554346084595, 178.11596679688),
posped = vector4(-348.63766479492, -815.96899414062, 30.554346084595, 178.11596679688),
spawnvehi = vector4(-347.31997680664, -825.85241699219, 31.521858215332, 188.00309753418),
title = "ZP Location",
voiture1 = "Blista",
voiture2 = "t20",
iconvoiture1 = "fa-solid fa-house",
iconvoiture2 = "fa-solid fa-house",
descvoiture1 = "500 $",
descvoiture2 = "1500 $", 
nomplaque = "ZP Dev",
spawnvoiture1 = 'blista',
spawnvoiture2 = 't20',
prixvehi1 = '500',
prixvehi2 = '1500',
locatime = '3600', -- 1 heure
webhook = "https://discord.com/api/webhooks/zejay"
} 

-------------------------- location 
-------------------------- touche menu  

Config.tutomenu = {

    x = 478.99307250977,
    y = -106.94700622559,
    z = 62.15790939311,
    h = 164.721694

} 

Config.zpblips = {
    sprite = 197, -- Icône du blip (modifie selon tes besoins)
    colour = 7, -- Couleur du blip (voir les IDs couleurs FiveM)
    scale = 1.0,
    nomblips = 'Prérequis',
}

Config.zp = {
    title = 'Touches essentielles',
    icon = 'fa-solid fa-user',

    title2 = 'Commandes essentielles',
    icon2 = 'fa-solid fa-pen',

    title3 = 'L\'histoire de la ville',
    icon3 = 'fa-solid fa-book',
    description3 = 'Dans Zejay City, les gangs font la loi, et la ville est noyée sous la drogue, l\'argent, les armes et le sang. Survivre, c\'est choisir son camp. 🩸',
    nomrp = 'ZeJay City'
}

Config.zp2 = {
    touche1 = 'Téléphone',
    icontouche1 = 'fa-solid fa-phone',
    metatouche1 = "F1 ",
    description1 = "Le téléphone sert à communiquer avec d'autres joueurs, passer des appels, envoyer des messages et parfois accéder à différentes fonctionnalités comme le GPS ou les applications intégrées.",

     touche2 = 'Menu Personnel',
    icontouche2 = 'fa-solid fa-file',
    metatouche2 = "F5",
    description2 = "Le menu personnel sert à accéder rapidement à des options importantes comme la carte d’identité, la gestion des véhicules, l’inventaire et d’autres fonctionnalités essentielles pour le gameplay.",

     touche3 = 'Inventaire',
    icontouche3 = 'fa-solid fa-phone',
    metatouche3 = "K ",
    description3 = "stocker et gérer les objets que le joueur trouve, utilise ou échange pendant sa partie.",

     touche4 = 'À configurer',
    icontouche4 = 'fa-solid fa-phone',
    metatouche4 = "À configurer ",
    description4 = "À configurer",

     touche5 = 'À configurer',
    icontouche5 = 'fa-solid fa-phone',
    metatouche5 = "À configurer ",
    description5 = "À configurer",

     touche6 = 'À configurer',
    icontouche6 = 'fa-solid fa-phone',
    metatouche6 = "À configurer ",
    description6 = "À configurer",

     touche7 = 'À configurer',
    icontouche7 = 'fa-solid fa-phone',
    metatouche7 = "À configurer ",
    description7 = "À configurer",

     touche8 = 'À configurer',
    icontouche8 = 'fa-solid fa-phone',
    metatouche8 = "À configurer ",
    description8 = "À configurer",

     touche9 = 'À configurer',
    icontouche9 = 'fa-solid fa-phone',
    metatouche9 = "À configurer ",
    description9 = "À configurer",

     touche10 = 'À configurer',
    icontouche10 = 'fa-solid fa-phone',
    metatouche10 = "À configurer ",
    description10 = "À configurer",

     touche11 = 'À configurer',
    icontouche11 = 'fa-solid fa-phone',
    metatouche11 = "À configurer ",
    description11 = "À configurer",

}

Config.zp3 = {
    title = '/REPORT',
    icon = 'fa-solid fa-pen',
    description = 'La commande permettant d\'informer les staffs rapidement un problème sur une scène RP ou un bug, afin qu`\'ils puissent intervenir et assurer une expérience de jeu fluide et sans soucis !',

    title2 = '/ME',
    icon2 = 'fa-solid fa-pen',
    description2 = 'La commande /me permet de donner vie à ton personnage en affichant une action ou une expression au-dessus de ta tête, rendant l’interaction plus immersive et naturelle dans le jeu !',

      title3 = 'À configurer',
    icon3 = 'fa-solid fa-pen',
    description3 = 'À configurer',
    
      title4 = 'À configurer',
    icon4 = 'fa-solid fa-pen',
    description4 = 'À configurer',

    title5 = 'À configurer',
    icon5 = 'fa-solid fa-pen',
    description5 = 'À configurer',

    title6 = 'À configurer',
    icon6 = 'fa-solid fa-pen',
    description6 = 'À configurer',

    title7 = 'À configurer',
    icon7 = 'fa-solid fa-pen',
    description7 = 'À configurer',

      title8 = 'À configurer',
    icon8 = 'fa-solid fa-pen',
    description8 = 'À configurer',

         title9 = 'À configurer',
    icon9 = 'fa-solid fa-pen',
    description9 = 'À configurer',

         title10 = 'À configurer',
    icon10 = 'fa-solid fa-pen',
    description10 = 'À configurer',

         title11 = 'À configurer',
    icon11 = 'fa-solid fa-pen',
    description11 = 'À configurer',
}
-------------------------- touche menu  