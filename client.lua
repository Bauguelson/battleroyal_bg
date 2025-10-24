local QBCore = exports['qb-core']:GetCoreObject()

local lobbies
local lobby = Config.defaultPlayerLobbyData

local settings = {
    autoJoinLobby = true,
    notifyLobby = true
}

    DoScreenFadeIn(200)

local refuseLobby = false

local function createZoneBlip(x, y, z, radius)
    if lobby.blip then RemoveBlip(lobby.blip) end
    lobby.blip = AddBlipForRadius(x, y, z, radius)
    SetBlipColour(lobby.blip, 3)
    SetBlipAlpha(lobby.blip, 120)
    SetBlipHighDetail(lobby.blip, true)
end

local function createFlightRoute(start, finish)
    if flightBlip then RemoveBlip(flightBlip) end
    if lobby.startBlip then RemoveBlip(lobby.startBlip) end
    if lobby.finishBlip then RemoveBlip(lobby.finishBlip) end

    lobby.startBlip = AddBlipForCoord(start.x, start.y, start.z)
    SetBlipSprite(lobby.startBlip, 1)
    SetBlipColour(lobby.startBlip, 1)
    SetBlipScale(lobby.startBlip, 0.8)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Plane Start")
    EndTextCommandSetBlipName(lobby.startBlip)

    lobby.finishBlip = AddBlipForCoord(finish.x, finish.y, finish.z)
    SetBlipSprite(lobby.finishBlip, 1)
    SetBlipColour(lobby.finishBlip, 3)
    SetBlipScale(lobby.finishBlip, 0.8)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Plane Destination")
    EndTextCommandSetBlipName(lobby.finishBlip)

    SetBlipRoute(lobby.finishBlip, true)
    SetBlipRouteColour(lobby.finishBlip, 5)
    flightBlip = lobby.finishBlip
end

local function stopSpectatingLocal()
    NetworkSetInSpectatorMode(false, nil)
    FreezeEntityPosition(PlayerPedId(), false)
    SetEntityVisible(PlayerPedId(), true, 0)
    lobby.isSpectating = false
    lobby.spectatedTarget = nil
end

local function tryJumpFromPlane()
    print("HAS JUMPED !")
    local ped = PlayerPedId()
    if not lobby.isSpectating or not DoesEntityExist(lobby.planeEntity) then return end
    if not lobby.canJumpFromPlane then return end
    local playerServerId = GetPlayerServerId(PlayerId())
    if lobby.hasJumped == true then return end
    lobby.hasJumped = true

    stopSpectatingLocal()

    local planeCoords = GetEntityCoords(lobby.planeEntity)
    local forwardVec = GetEntityForwardVector(lobby.planeEntity)
    local offset = GetOffsetFromEntityInWorldCoords(lobby.planeEntity, 0.0, -8.0, -2.5)
    local vx, vy, vz = table.unpack(offset)

    ClearPedTasksImmediately(ped)
    SetEntityCoordsNoOffset(ped, vx, vy, vz, false, false, false, true)

    RemoveAllPedWeapons(ped, true)
    GiveWeaponToPed(ped, GetHashKey("GADGET_PARACHUTE"), 1, false, true)

    local push = vector3(forwardVec.x * 5.0, forwardVec.y * 5.0, -8.0)
    SetEntityVelocity(ped, push.x, push.y, push.z)

    DoScreenFadeIn(200)

    if flightBlip then RemoveBlip(flightBlip) flightBlip = nil end
    if lobby.startBlip then RemoveBlip(lobby.startBlip) lobby.startBlip = nil end
    if lobby.finishBlip then RemoveBlip(lobby.finishBlip) lobby.finishBlip = nil end
    lobby.canJumpFromPlane = false
end

local function startZone()
    local zData = lobby.zoneData
    local fData = lobby.flightData
    lobby.zoneActive = true

    createZoneBlip(lobby.zoneData.x, lobby.zoneData.y, lobby.zoneData.z, lobby.zoneData.radius)
    createFlightRoute(fData.start, fData.finish)

    -- Zone shrink
    CreateThread(function()
        local totalTime = zData.totalTime or 1800
        local startRadius = zData.radius
        local endRadius = zData.endRadius or 5.0
        local startTime = GetGameTimer()
        local elapsed = 0
        local lastDamageTime = 0 -- track damage interval
        while (not lobby.id == nil) and lobby.zoneActive and elapsed < totalTime * 1000 do
            Wait(0)
            elapsed = GetGameTimer() - startTime
            
            local t = math.min(1.0, elapsed / (totalTime * 1000))
            local currentRadius = startRadius + (endRadius - startRadius) * t

            -- Only draw marker if player is close
            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)
            local dist = #(playerCoords - vector3(lobby.zoneData.x, lobby.zoneData.y, lobby.zoneData.z))


            -- Detect if outside the zone
            if dist > currentRadius and lobby.hasJumped == true  then
                -- Player is outside, apply damage
                if GetGameTimer() - lastDamageTime >= 2000 then
                    lastDamageTime = GetGameTimer()
                    local health = GetEntityHealth(playerPed)
                    local damage = 5 -- adjust damage amount
                    SetEntityHealth(playerPed, math.max(health - damage, 1)) -- prevent instant death
                end
                -- Fullscreen red overlay
                DrawRect(0.5, 0.5, 1.0, 1.0, 255, 0, 0, 60)

                SetTextFont(4)
                SetTextProportional(1)
                SetTextScale(0.6, 0.6)
                SetTextColour(255, 255, 255, 255)
                SetTextCentre(true)
                SetTextEntry("STRING")
                AddTextComponentString("YOU ARE OUTSIDE THE BATTLE ZONE, GO BACK FAST LOOSER!")
                DrawText(0.5, 0.5)

            end


            if dist < currentRadius + 100.0 then
                DrawMarker(
                    1,
                    lobby.zoneData.x, lobby.zoneData.y, lobby.zoneData.z,
                    0.0, 0.0, 0.0,
                    0.0, 0.0, 0.0, 
                    currentRadius * 2, currentRadius * 2, 200.0, 
                    255, 0, 0, 100,
                    false, true, 2, true, nil, nil, false
                )
            end

            -- Update blip every second
            if lobby.blip then RemoveBlip(lobby.blip) end
            createZoneBlip(lobby.zoneData.x, lobby.zoneData.y, lobby.zoneData.z, currentRadius)
        end
        print("End of zone shrink")
        
        TriggerServerEvent("battleroyal:exit")
        -- if lobby.blip then RemoveBlip(lobby.blip) lobby.blip = nil end
        lobby.zoneData = nil
        lobby.zoneActive = false
    end)
    -- spawnAndFlyPlane()

end

RegisterNetEvent('battleroyal:play')
AddEventHandler('battleroyal:play', function(lobbysync, handshake)

    if lobby.id == nil or (lobby.id== nil and refuseLobby == false) then
        if settings.autoJoinLobby == true then
            QBCore.Functions.Notify("Accepted lobby.", "success")
            print("Received lobby")
            lobby = lobbysync
            startZone()
            TriggerServerEvent("battleroyal:play", lobby)
            PlaySoundFrontend(-1, "5s", "MP_MISSION_COUNTDOWN_SOUNDSET")
        end
    else
        print("Already in loby")
    end
end)

local code
RegisterNetEvent('battleroyal:playerSync:handshake')
AddEventHandler('battleroyal:playerSync:handshake', function(lobbyId, handshake)
    refuseLobby = boo
end)

RegisterNetEvent('battleroyal:playerSync:nozone')
AddEventHandler('battleroyal:playerSync:nozone', function(boo)
    refuseLobby = boo
end)

RegisterNetEvent('battleroyal:playerSync:exit')
AddEventHandler('battleroyal:playerSync:exit', function(bool)
    QBCore.Functions.Notify("Exiting lobby.", "success")
    DoScreenFadeIn(100)
    stopSpectatingLocal()
    if lobby.blip then RemoveBlip(lobby.blip) end
    lobby = Config.defaultPlayerLobbyData
end)

RegisterNetEvent('battleroyal:playerSync:lobby')
AddEventHandler('battleroyal:playerSync:lobby', function(lobbysync)
    print("Received lobby")
    if not lobby.id == lobbysync.id then
        lobby = lobbysync
    else
        if lobbysync.canJumpFromPlane == true and lobby.jumpWarned == false then
            if DoesEntityExist(lobby.planeEntity) then
                SetVehicleDoorOpen(lobby.planeEntity, 2, false, true)
            end
            QBCore.Functions.Notify("You can now jump !", "success")
            lobby.jumpWarned = true
        end
        lobby.hasJumped = lobbysync.hasJumped
        lobby.canJumpFromPlane = lobbysync.canJumpFromPlane
        lobby.stats = lobbysync.stats
        lobby.player.isDead = lobbysync.player.isDead
    end
end)

AddEventHandler('onClientResourceStop', function(resName)
    if resName == GetCurrentResourceName() then
        if flightBlip then RemoveBlip(flightBlip) flightBlip = nil end
        if lobby.startBlip then RemoveBlip(lobby.startBlip) lobby.startBlip = nil end
        if lobby.finishBlip then RemoveBlip(lobby.finishBlip) lobby.finishBlip = nil end
        if lobby.blip then RemoveBlip(lobby.blip) lobby.blip = nil end
        if DoesEntityExist(lobby.planeEntity) then
            SetEntityAsMissionEntity(lobby.planeEntity, true, true)
            DeleteEntity(lobby.planeEntity)
            lobby.planeEntity = nil
        end
        if DoesEntityExist(lobby.pilotPed) then
            DeletePed(lobby.pilotPed)
            lobby.pilotPed = nil
        end
        stopSpectatingLocal()
    end
end)



RegisterNetEvent("battleroyal:planeSync:setNetId")
AddEventHandler("battleroyal:planeSync:setNetId", function(netId)
    if lobby.id == netId.lobbyId then
        QBCore.Functions.Notify("Received net id.", "error")
        lobby.planeNetId = netId.planeNetId
        lobby.planeEntity = NetworkGetEntityFromNetworkId(netId.planeNetId)
        lobby.pilotNetId = netId.pilotNetId
        lobby.pilotPed = NetworkGetEntityFromNetworkId(netId.pilotNetId)
        local start = lobby.flightData.start
        local finish = lobby.flightData.finish
        local playerPed = PlayerPedId()
        SetEntityVisible(playerPed, false, 0)
        SetEntityCoordsNoOffset(playerPed,start.x, start.y, start.z, false, false, false, true)
        DoScreenFadeOut(100)
        while not DoesEntityExist(lobby.planeEntity) do
            lobby.planeEntity = NetworkGetEntityFromNetworkId(netId.planeNetId)
            print("Waiting for entity plane to exist")
            Citizen.Wait(1000)
        end
        while not DoesEntityExist(lobby.pilotPed) do
            lobby.pilotPed = NetworkGetEntityFromNetworkId(netId.pilotNetId)
            print("Waiting for entity pilote to exist")
            Citizen.Wait(1000)
        end
        DoScreenFadeIn(100)
        print("All entities ok")
        NetworkSetInSpectatorMode(true, lobby.pilotPed)
        lobby.isSpectating = true
        lobby.spectatedTarget = lobby.pilotPed
        --local sx, sy = start.x, start.y
        --local ex, ey = finish.x, finish.y
        --local heading = GetHeadingFromVector_2d(ex - sx, ey - sy)
        -- SetEntityHeading(lobby.planeEntity, heading) -- Already handled by server
        SetVehicleEngineOn(lobby.planeEntity, true, true, true)
        SetEntityInvincible(lobby.planeEntity, true)
        SetVehicleLights(lobby.planeEntity, 2)

        Wait(1000)
        CreateThread(function()
            while DoesEntityExist(lobby.planeEntity) do
                local planeCoord = GetEntityCoords(lobby.planeEntity, true);
                if lobby.hasJumped == true then return 
                else
                    SetEntityCoords(playerPed, planeCoord.x, planeCoord.y, planeCoord.z, false, false, false, true);
                end
                Wait(33) 
            end
        end)
    end
end)


function DrawText2D(x, y, text, scale)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextScale(scale, scale)
    SetTextColour(255, 255, 255, 255)
    SetTextOutline()
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end

local function celebration()
    local particleDictionary = "scr_indep_fireworks"
    local particleName =  "scr_indep_firework_starburst"
    RequestNamedPtfxAsset(particleDictionary)
    while not HasNamedPtfxAssetLoaded(particleDictionary) do
        Wait(0)
    end
    for x=0,10 do
        UseParticleFxAssetNextCall(particleDictionary)
        local y = x * 20
        if x % 2 == 0 then
            y = -x * 20
            StartNetworkedParticleFxNonLoopedOnEntity("scr_indep_firework_fountain", GetPlayerPed(PlayerId()), 0.0, 3.0, -50.0, 0.0, 0.0, 0.0, 3.0, false, false, false)
        end
        Wait(500)
        StartNetworkedParticleFxNonLoopedOnEntity(particleName, GetPlayerPed(PlayerId()), 0.0, y, 0.0, 0.0, 0.0, 0.0, 3.0, false, false, false)
        Wait(500)
    end
end

--- Handle player jumping and leaderboard
CreateThread(function()
    local c = 0
    local celebrated = false
    while true do
        Wait(0)
        if lobby.id == nil then
        else
            if lobby.isSpectating and lobby.hasJumped == false then
                celebrated= false
                if DoesEntityExist(lobby.planeEntity) and lobby.jumpWarned == true then
                    SetVehicleDoorOpen(lobby.planeEntity, 2, false, false)
                end
                if IsControlJustPressed(0, 22) then
                    if lobby.canJumpFromPlane == true then
                        tryJumpFromPlane()
                    else
                        QBCore.Functions.Notify("You cannot jump yet! Wait until the plane is over the zone.", "error")
                    end
                end
            else
                lobby.player.pos = GetEntityCoords(PlayerPedId(), true);
                lobby.player.lastUpdate = GetGameTimer()
                if c >= 50 then
                    TriggerServerEvent("battleroyal:playerSync:lobby", lobby)
                    c = 0
                else c = c +1 end
                -- Get values
                local deaths = lobby.stats.deaths
                local players = lobby.stats.players
                local kills = lobby.stats.kills
                local alive = lobby.stats.alive

                DrawRect(0.90, 0.10, 0.15, 0.08, 0, 0, 0, 160)

                DrawText2D(0.83, 0.07, "Players: " .. alive.." / ".. players, 0.5)
                DrawText2D(0.83, 0.11, "Kills: " .. kills, 0.5)
                if alive == 1 and lobby.player.isDead == false and lobby.hasJumped and celebrated == false then
                    celebration()
                    celebrated = true
                end
            end
        end
    end
end)



/*
AddEventHandler('onClientMapStart', function()
   exports.spawnmanager:setAutoSpawn(true)
   exports.spawnmanager:forceRespawn()
end)*/





AddEventHandler('gameEventTriggered', function(event, data)
    
    if event == "CEventNetworkEntityDamage" then
        local victim, attacker, victimDied, weapon = data[1], data[2], data[4], data[7]
        if not IsEntityAPed(victim) then return end
        if victimDied and NetworkGetPlayerIndexFromPed(victim) == PlayerId() and IsEntityDead(PlayerPedId()) then
            local playerid = NetworkGetPlayerIndexFromPed(victim)
            local killerId=  NetworkGetPlayerIndexFromPed(attacker)
            killerId = GetPlayerServerId(killerId)
            local killerName = GetPlayerName(killerId) .. " " .. "("..GetPlayerServerId(killerId)..")" or Lang:t('info.self_death')
            print(GetPlayerName(playerid).." killed by "..killerName.." "..killerId)
            TriggerServerEvent("battleroyal:playerSync:death", true, killerId)
        end
    end
end)


