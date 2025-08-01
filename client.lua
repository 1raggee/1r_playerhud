local hudVisible = true

-- Disable default HUD elements if needed
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        -- Example: DisplayRadar(false)
    end
end)

RegisterNetEvent("esx_status:onTick")
AddEventHandler("esx_status:onTick", function(status)
    local hunger, thirst = 0, 0
    for i = 1, #status do
        if status[i].name == 'hunger' then hunger = status[i].percent end
        if status[i].name == 'thirst' then thirst = status[i].percent end
    end

    SendNUIMessage({
        action = "updateStatus",
        hunger = hunger,
        thirst = thirst,
        health = GetEntityHealth(PlayerPedId()) - 100
    })
end)

local ESX = exports["es_extended"]:getSharedObject()