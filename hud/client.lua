ESX = nil
local healthPerc = 100
local armorPerc = 0
local hungerPerc = 100
local thirstPerc = 100

-- Récupération de l'objet ESX
Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

-- Boucle principale pour mettre à jour le HUD
CreateThread(function()
    while true do
        Wait(500)

        local ped = PlayerPedId()
        
        -- Santé
        local rawHealth = GetEntityHealth(ped)
        if rawHealth > 100 then
            healthPerc = math.floor(((rawHealth - 100) / 100) * 100)
            if healthPerc < 0 then healthPerc = 0 end
            if healthPerc > 100 then healthPerc = 100 end
        else
            healthPerc = 0
        end

        -- Armure
        armorPerc = math.floor(GetPedArmour(ped))
        if armorPerc > 100 then armorPerc = 100 end

        -- Faim et soif via esx_status
        if ESX ~= nil then
            TriggerEvent('esx_status:getStatus', 'hunger', function(status)
                if status then
                    hungerPerc = math.floor(status.getPercent())
                end
            end)
            TriggerEvent('esx_status:getStatus', 'thirst', function(status)
                if status then
                    thirstPerc = math.floor(status.getPercent())
                end
            end)
        end

        -- Envoi au NUI
        SendNUIMessage({
            action = "updateHUD",
            health = healthPerc,
            armor = armorPerc,
            food = hungerPerc,
            water = thirstPerc
        })
    end
end)
