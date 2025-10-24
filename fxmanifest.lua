fx_version 'cerulean'
game 'gta5'

author 'Baug'
description 'BattleRoyale - FiveM dev challenge'
version '1.0.0'


shared_scripts {
    '@qb-core/shared/locale.lua',
    'config.lua'
}

client_scripts {
    'client.lua',
    'garbages/client.lua'
}
server_scripts {
    'server.lua',
    'garbages/server.lua'
}

