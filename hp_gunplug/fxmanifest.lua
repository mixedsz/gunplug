shared_script "@ReaperV4/imports/bypass.js"
shared_script "@ReaperV4/imports/bypass.lua"
shared_script "@ReaperV4/imports/bypass_s.lua"
shared_script "@ReaperV4/imports/bypass_c.lua"
lua54 "yes" -- needed for Reaper

shared_script '@WaveShield/resource/include.lua'
shared_script '@WaveShield/resource/waveshield.js'


-- resource bypass & lua runtime load for cfx.ac, do NOT touch
shared_script '@vanguard/bypass.lua'
lua54 'yes'
game 'gta5'
fx_version 'cerulean'
author 'Jayh (discord:449112738317336576)'
shared_scripts {
    '@es_extended/imports.lua',
    '@ox_lib/init.lua',
    "configuration/*.lua",
}
client_scripts {
    "client/*.lua",
}
server_scripts {
    "server/*.lua",
	--[[server.lua]]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            'data/.env.local.js',
}
files {
    'data.json'
}
lua54 'yes'
