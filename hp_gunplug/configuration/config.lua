local GUNPLUG_CONFIG = {

    MenuTitles = { 
        packagesMenu =  "Plug Packages",
        packageMenu = "Plug Menu Items",
    },

    Command = { 
        Enabled = true,
        Name = "plugdrop", 
    },

    Debug = false, 

    Cooldowns = {
        ['1w'] = 604800, -- Time in seconds 
    },

    Cooldown = '1w',

    Packages = { 
['Drug Plug'] = { 
            ID = "Drug Plug", --- Must be unique
            gunList = { 
            {weapon = {item = "hitech_syrup", amount = 100}, type = "drug"},
            {weapon = {item = "weed_3_5g", amount = 45}, type = "drug"},
            {weapon = {item = "painkiller_pill", amount = 30}, type = "drug"},
            {weapon = {item = "pinkcocaine", amount = 25}, type = "drug"},
            },
            discordRole = 1415704396041420901, 
            maxLimits = {
                {type = "drug", maxLimit = 2},
                {type = "phone", maxLimit = 1},
            }
        },

            ['Drug Plug 3 '] = { 
            ID = "Drug Plug 3", --- Must be unique
            gunList = { 
        {weapon = {item = "coke_gram", amount = 100}, type = "drug"},
        {weapon = {item = "prometh_deuce_tris", amount = 50}, type = "drug"},
        {weapon = {item = "teslapill", amount = 75}, type = "drug"},
        {weapon = {item = "weed_3_5g", amount = 55}, type = "drug"},
            },
            discordRole = 1451825293265207408, 
            maxLimits = {
                {type = "drug", maxLimit = 4},
		{type = "phone", maxLimit = 3},
            }
        },

           ['Pro Pad Plug'] = { 
            ID = "Pro Pad Plug", --- Must be unique
            gunList = { 
                {weapon = {item = "propad", amount = 2}, type = "parts"},
                {weapon = {item = "programmable_key", amount = 3}, type = "parts"},
            },
            discordRole = 1416430015457001574, 
            maxLimits = {
                {type = "parts", maxLimit = 2},
            }
        },
        ['Drug Plug 2'] = { 
            ID = "Drug Plug 2", --- Must be unique
            gunList = { 
        {weapon = {item = "prometh_box_tris", amount = 10}, type = "drug"},
        {weapon = {item = "weed_3_5g_gelato", amount = 50}, type = "drug"},       
        {weapon = {item = "prometh_deuce_pai", amount = 50}, type = "drug"},           
        {weapon = {item = "percocet_bottle", amount = 10}, type = "drug"},       
            },
            discordRole = 1415704517818716281, 
            maxLimits = {
                {type = "drug", maxLimit = 6},
                {type = "phone", maxLimit = 2},
            }
        },
        
        ['Scam Plug'] = {
            ID = "Scam Plug", --- Make sure its unqiue 
            gunList = { 
                {weapon = {item = "ifruit_laptop", amount = 1}, type = "scamm"},
                {weapon = {item = "fake_id", amount = 2}, type = "scamm"},
                {weapon = {item = "checkpaper", amount = 20}, type = "scamm"},
                {weapon = {item = "blankcard", amount = 30}, type = "scamm"},
            },
            maxLimits = {
                {type = "scamm", maxLimit = 4},
            },
            discordRole = 1415704148531482716, 
        },
    } 


}

CONFIG = GUNPLUG_CONFIG
