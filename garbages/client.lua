local QBCore = exports['qb-core']:GetCoreObject()
local lastPlayerSearch = 0
local objectCooldowns = {}

local function Draw3DText(coords, text)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    DrawText(0.0, 0.0)
    ClearDrawOrigin()
end


local function modelIsGarbage(entity)
    if not entity or entity == 0 then return false end
    local modelHash = GetEntityModel(entity)
    for _, name in ipairs(Config.GarbageModelNames) do
        if modelHash == GetHashKey(name) then
            return true
        end
    end
    return false
end

local isSearching = false


local function trySearch(entity)
    if isSearching then 
        QBCore.Functions.Notify("Search already in progress...", "primary")
        return end
    local now = GetGameTimer()
    /*if now - lastPlayerSearch < (Config.PlayerCooldownSeconds * 1000) then
        return
    end*/
    lastPlayerSearch = now

    if not entity or entity == 0 then
        QBCore.Functions.Notify("No object found to search.", "primary")
        return
    end

    if not modelIsGarbage(entity) then
        QBCore.Functions.Notify("That doesn't look like garbage.", "primary")
        return
    end

    local netId = NetworkGetNetworkIdFromEntity(entity)
    if objectCooldowns[netId] then
        local ts = objectCooldowns[netId]
        local remain = ts - (GetGameTimer() / 1000)
        if remain > 0 then
            QBCore.Functions.Notify("This bin was searched recently. Try later.", "primary")
            return
        else
            objectCooldowns[netId] = nil
        end
    end
    local ped = PlayerPedId()
    TaskStartScenarioInPlace(ped, "PROP_HUMAN_BUM_BIN", 0, true)


    local ped = PlayerPedId()
    TaskStartScenarioInPlace(ped, "PROP_HUMAN_BUM_BIN", 0, true)

    QBCore.Functions.Notify("Searching in the trash...", "primary")

    isSearching = true
    Wait(5000)

    ClearPedTasks(ped)
    isSearching = false
    local pos = GetEntityCoords(entity)
    TriggerServerEvent(Config.ServerEvents.SearchRequest, netId, pos)
    objectCooldowns[netId] = (GetGameTimer() / 1000) + Config.ObjectCooldownSeconds
end


Citizen.CreateThread(function()
    local entity
    while true do
        Citizen.Wait(1)
        local pos = GetEntityCoords(PlayerPedId())
        for _, name in ipairs(Config.GarbageModelNames) do
            entity = GetClosestObjectOfType(pos, Config.RaycastDistance, GetHashKey(name), true, 0, 1)
            if DoesEntityExist(entity) then
                local coords = GetEntityCoords(entity)
                local netId = NetworkGetNetworkIdFromEntity(entity)
                local canSearch = not objectCooldowns[netId] or GetGameTimer() > objectCooldowns[netId]
                if canSearch then
                    Draw3DText(coords + vector3(0, 0, 1.0), "[E] Search Trash")
                    if IsControlJustReleased(0, 38) then
                        print(entity)
                        print(netId)
                        trySearch(entity)
                    end
                else
                    Draw3DText(coords + vector3(0, 0, 1.0), "Already searched")
                end
            end
        end
    end
end)


RegisterNetEvent("garbage:client:setCooldown", function(netId, seconds)
    objectCooldowns[netId] = (GetGameTimer() / 1000) + seconds
end)


RegisterNetEvent(Config.ServerEvents.GiveLoot, function(item)
    QBCore.Functions.Notify("You found: " .. item, "success")
end)
