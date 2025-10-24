
Config = {}

-- BATTLEROYAL CONFIG
Config.defaultPlayerLobbyData = {
    id = nil, -- Started lobby id
    startedAt = nil,
    -- Zone
    zoneData = zoneData, -- Zone restriction
    zoneActive = true, -- 
    -- Blips
    blip = nil, -- Zone restriction on map
    flightBlips = nil, -- 
    startBlip = nil, -- Dot on map plane start point
    finishBlip = nil, -- Dot on map plane end point
    -- Plane Flight
    flightData = flightData, -- 
    planeNetId = nil, -- Plane network id
    planeEntity = nil, -- Plane network id
    pilotPed =nil, -- Pilot ped
    isSpectating = false, -- Is spectating plane - waiting to jump
    spectatedTarget = nil, -- Useless ?
    isPlaneDriver = true,
    -- Ingame
    canJumpFromPlane = false, -- Moment the user can jump from the plane
    hasJumped = false, -- the player has jumped or not
    jumpWarned = false, -- the player has been notified that he can now jump
    -- player
    player = {
        isDead = nil,
        pos = nil,
        lastUpdate = nil,
    },
    stats = {
        deaths = 0, -- Number of people killed by the player
        players = 0,
        kills = 0
    }
};


-- GARBAGES CONFIG

Config.GarbageModelNames = {
    "prop_bin_01a",
    "prop_bin_02a",
    "prop_bin_03a",
    "prop_bin_04a",
    "prop_bin_05a",
    "prop_bin_06a",
    "prop_bin_07a",
    "prop_bin_08a",
    "prop_dumpster_01a",
    "prop_dumpster_02a",
    "prop_dumpster_03a",
    "prop_dumpster_3a",
    "prop_dumpster_4a",
    "prop_dumpster_01b",
    "prop_dumpster_02b",
    "prop_rub_binbag_01",
    "prop_rub_binbag_02",
    "prop_trash_bin_01",
    "prop_trash_bin_02",
    "prop_trash_04",
    "prop_trash_05",
    "prop_trash_06",
    "prop_trash_07",
    "prop_trash_08",
    "prop_cs_trash_can",
    "prop_ld_binbag_01"
}

Config.RaycastDistance = 2.5

Config.SearchDuration = 5000

Config.ObjectCooldownSeconds = 300 

Config.PlayerCooldownSeconds = 2

Config.GlobalWeaponChance = 5

Config.LootTable = {
    { category = "weapon", name = "weapon_knuckle", min = 1, max = 1, weight = 2 },
    { category = "weapon", name = "weapon_pistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_pistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_petrolcan", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_proxmine", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_pipebomb", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_smokegrenade", min = 1, max = 5, weight = 1 },
    { category = "weapon", name = "weapon_flare", min = 1, max = 3, weight = 1 },
    { category = "weapon", name = "weapon_bzgas", min = 1, max = 4, weight = 1 },
    { category = "weapon", name = "weapon_rpg", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_sniperrifle", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_grenadelauncher", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_heavysniper", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_marksmanrifle", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_remotesniper", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_heavysniper_mk2", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_combatmg", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_gusenberg", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_combatmg_mk2", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_mg", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_assaultrifle", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_assaultrifle_mk2", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_bullpuprifle", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_carbinerifle", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_compactrifle", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_specialcarbine", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_militaryrifle", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_combatshotgun", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_pumpshotgun_mk2", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_autoshotgun", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_dbshotgun", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_mg", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_heavyshotgun", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_musket", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_bullpupshotgun", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_microsmg", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_assaultshotgun", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_sawnoffshotgun", min = 1, max = 1, weight = 1 },
    
    { category = "weapon", name = "weapon_smg_mk2", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_smg", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_combatpdw", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_machinepistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_minismg", min = 1, max = 1, weight = 1 },

    { category = "weapon", name = "weapon_pistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_combatpistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_appistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_stungun", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_pistol50", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_snspistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_heavypistol", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_nightstick", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_navyrevolver", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_revolver", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_revolver_mk2", min = 1, max = 1, weight = 1 },
    { category = "weapon", name = "weapon_doubleaction", min = 1, max = 1, weight = 1 },


    { category = "mecanic", name = "repairkit", min = 1, max = 1, weight = 1 },
    { category = "mecanic", name = "advancedrepairkit", min = 1, max = 1, weight = 1 },
    { category = "mecanic", name = "jerry_can", min = 1, max = 1, weight = 1 },
    { category = "mecanic", name = "tirerepairkit", min = 1, max = 1, weight = 1 },

    { category = "medic", name = "bandage", min = 1, max = 5, weight = 1 },
    { category = "medic", name = "painkillers", min = 1, max = 1, weight = 1 },
    { category = "medic", name = "ifaks", min = 1, max = 1, weight = 1 },



    { category = "com", name = "radio", min = 1, max = 1, weight = 1 },
    { category = "mecanic", name = "jerry_can", min = 1, max = 1, weight = 1 },
    
    { category = "armor", name = "armor", min = 1, max = 1, weight = 1 },
    { category = "armor", name = "heavyarmor", min = 1, max = 1, weight = 1 },


    { category = "fun", name = "firework1", min = 1, max = 1, weight = 1 },
    { category = "fun", name = "firework2", min = 1, max = 1, weight = 1 },
    { category = "fun", name = "firework3", min = 1, max = 1, weight = 1 },
    { category = "fun", name = "firework4", min = 1, max = 1, weight = 1 },

    { category = "money", name = "cash", min = 100, max = 10000, weight = 1 },

    { category = "drug", name = "cokebaggy", min = 1, max = 1, weight = 1 },
    { category = "drug", name = "joint", min = 1, max = 1, weight = 1 },
    { category = "drug", name = "beer", min = 1, max = 1, weight = 1 },
    { category = "drug", name = "whiskey", min = 1, max = 1, weight = 1 },

    { category = "food", name = "water_bottle", min = 1, max = 1, weight = 1 },
    { category = "food", name = "tosti", min = 1, max = 1, weight = 1 },
    { category = "food", name = "sandwich", min = 1, max = 1, weight = 1 },
    { category = "food", name = "snikkel_candy", min = 1, max = 1, weight = 1 },
    { category = "food", name = "twerks_candy", min = 1, max = 1, weight = 1 },
    { category = "food", name = "", min = 1, max = 1, weight = 1 },
    { category = "food", name = "", min = 1, max = 1, weight = 1 },
    { category = "food", name = "", min = 1, max = 1, weight = 1 },

    { category = "ammo", name = "pistol_ammo", min = 25, max = 100, weight = 1 },
    { category = "ammo", name = "rifle_ammo", min = 5, max = 15, weight = 1 },
    { category = "ammo", name = "smg_ammo", min = 30, max = 90, weight = 1 },
    { category = "ammo", name = "shotgun_ammo", min = 5, max = 30, weight = 1 },
    { category = "ammo", name = "mg_ammo", min = 50, max = 100, weight = 1 },
    { category = "ammo", name = "snp_ammo", min = 50, max = 100, weight = 1 },
    { category = "ammo", name = "emp_ammo", min = 50, max = 100, weight = 1 },

    { category = "weaponmods", name = "clip_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "drum_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "suppressor_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "smallscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "medscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "largescope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "holoscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "advscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "nvscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "thermalscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "barrel_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "grip_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "comp_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "medscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "medscope_attachment", min = 1, max = 1, weight = 1 },
    { category = "weaponmods", name = "medscope_attachment", min = 1, max = 1, weight = 1 }
}

Config.ServerEvents = {
    SearchRequest = "garbage:server:search",
    GiveLoot = "garbage:server:giveLoot"
}

Config.Debug = false
