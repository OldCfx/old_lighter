local holdingPetrocan = false
local essenceZones = {}

local function playLighterAnim()
    local ped = PlayerPedId()
    local dict = "anim@mp_snowball"
    local anim = "pickup_snowball"

    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(0)
    end

    TaskPlayAnim(ped, dict, anim, 2.0, -2.0, 1000, 49, 0, false, false, false)

    Citizen.SetTimeout(1500, function()
        ClearPedTasks(ped)
    end)
end

AddEventHandler('ox_inventory:currentWeapon', function(data)
    if data and data.name == 'WEAPON_PETROLCAN' then
        holdingPetrocan = true
    else
        holdingPetrocan = false
    end
end)


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if holdingPetrocan then
            local ped = PlayerPedId()
            if IsPedShooting(ped) then
                local coords = GetEntityCoords(ped)

                if #essenceZones == 0 or #(coords - essenceZones[#essenceZones].coords) > 1.0 then
                    local expireTime = GetGameTimer() + Config.fuelLifeTime
                    table.insert(essenceZones, { coords = coords, expireTime = expireTime })
                    if Config.Notif then
                        lib.notify({
                            id = 'essence',
                            description = 'Tu as versé de l’essence au sol. (disparaissent dans ' ..
                                (Config.fuelLifeTime / 1000) .. 's)',
                            type = 'success',
                            position = 'top'
                        })
                    end
                end
            end
        end
    end
end)


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(5000)
        local now = GetGameTimer()
        for i = #essenceZones, 1, -1 do
            if essenceZones[i].expireTime < now then
                table.remove(essenceZones, i)
                if Config.Notif then
                    lib.notify({
                        id = 'essence',
                        description = 'Une flaque d’essence s’est évaporée...',
                        type = 'error',
                        position = 'top'
                    })
                end
            end
        end
    end
end)


exports('lighter', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
        if data then
            playLighterAnim()
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)
            local forward = GetEntityForwardVector(ped)
            local pos = coords + forward * 1.0
            local now = GetGameTimer()


            for i, zone in ipairs(essenceZones) do
                if #(coords - zone.coords) < 2.0 and zone.expireTime > now then
                    RequestNamedPtfxAsset("core")
                    while not HasNamedPtfxAssetLoaded("core") do
                        Citizen.Wait(10)
                    end

                    UseParticleFxAssetNextCall("core")


                    local fx = StartParticleFxLoopedAtCoord(
                        "ent_ray_meth_fires",
                        pos.x, pos.y, pos.z - 1.0,
                        0.0, 0.0, 0.0,
                        0.01,
                        false, false, false, false
                    )


                    Citizen.SetTimeout(500, function()
                        StopParticleFxLooped(fx, 0)
                    end)


                    table.remove(essenceZones, i)


                    if Config.Notif then
                        lib.notify({
                            id = 'essence',
                            description = 'Tu as allumé l’essence au sol !',
                            type = 'success',
                            position = 'top'
                        })
                    end
                    return
                end
            end

            lib.notify({
                id = 'essence',
                description = 'Il n’y a pas d’essence à proximité.',
                type = 'error',
                position = 'top'
            })
        end
    end)
end)
