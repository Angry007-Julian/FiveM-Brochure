local useOx = GetResourceState('ox_inventory') ~= 'missing'
local useESX = GetResourceState('es_extended') ~= 'missing'

for itemName, image in pairs(Config.Items) do
    if useOx then
        exports(itemName, function(event, item, inventory, slot, data)
            if event == 'usingItem' then
                TriggerClientEvent('brochure:open', inventory.id, image)
                return true
            end
        end)
    end

    if useESX and not useOx then
        local ESX = exports['es_extended']:getSharedObject()
        ESX.RegisterUsableItem(itemName, function(source)
            TriggerClientEvent('brochure:open', source, image)
        end)
    end
end
