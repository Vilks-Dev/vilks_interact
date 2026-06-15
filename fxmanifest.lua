fx_version 'cerulean'
game 'gta5'
name 'vilks_interact'
author 'Vilks'
version '2.0.0'
lua54 'yes'
ui_page 'html/index.html'
files {
    'html/index.html'
}
shared_scripts {
    'config.lua'
}
client_scripts {
    'client.lua'
}
exports {
    'AddInteractPoint',
    'RemoveInteractPoint',
    'AddEntityInteract',
    'RemoveEntityInteract'
}
