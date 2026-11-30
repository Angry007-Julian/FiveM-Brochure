fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'brochure'
author 'Angry007'
description 'Benutzbare Items (Karte/Broschüre), die ein PNG als NUI-Overlay anzeigen'
version '1.1.2'

dependency 'ox_inventory'

shared_script 'config.lua'
server_script 'server/main.lua'
client_script 'client/main.lua'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'html/img/*.png'
}

-- Unterstützt sowohl ox_inventory als auch es_extended
