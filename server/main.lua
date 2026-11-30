local useOx = GetResourceState('ox_inventory') ~= 'missing'
local useESX = GetResourceState('es_extended') ~= 'missing'

if useOx then
    local itemNames = {}
    for itemName in pairs(Config.Items) do
        itemNames[itemName] = true
    end

    exports.ox_inventory:registerHook('usingItem', function(payload)
        local image = Config.Items[payload.itemName]
        if image then
            TriggerClientEvent('brochure:open', payload.source, image)
        end
        return true
    end, { itemNames = itemNames })
elseif useESX then
    local ESX = exports['es_extended']:getSharedObject()
    for itemName, image in pairs(Config.Items) do
        ESX.RegisterUsableItem(itemName, function(source)
            TriggerClientEvent('brochure:open', source, image)
        end)
    end
end
