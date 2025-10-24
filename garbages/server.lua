local QBCore = exports['qb-core']:GetCoreObject()

local function weightedPick(tbl)
    local sum = 0
    for _, v in ipairs(tbl) do
        sum = sum + (v.weight or 1)
    end
    if sum <= 0 then return nil end
    local rnd = math.random() * sum
    local accum = 0
    for _, v in ipairs(tbl) do
        accum = accum + (v.weight or 1)
        if rnd <= accum then
            return v
        end
    end
    return tbl[#tbl]
end


local function giveLootToPlayer(source, lootEntry)
    
    local Player = QBCore.Functions.GetPlayer(source)
    

    local amount = math.random(lootEntry.min or 1, lootEntry.max or 1)
    if lootEntry.category == "item" then
        local added = Player.Functions.AddItem(lootEntry.name, amount)
        if added then
            TriggerClientEvent('QBCore:Notify', source, "You found x"..amount.." "..lootEntry.name)
        else
            TriggerClientEvent('QBCore:Notify', source, "Inventory full!", "error")
        end
    elseif lootEntry.category == "money" then
        if lootEntry.name == "cash" then
            Player.Functions.AddMoney('cash', amount, "garbage-search")
            TriggerClientEvent('QBCore:Notify', source, "You found $"..amount)
        else
            Player.Functions.AddMoney('cash', amount, "garbage-search")
            TriggerClientEvent('QBCore:Notify', source, "You found $"..amount)
        end
    elseif lootEntry.category == "weapon" then
        if Player.Functions.AddWeapon then
            Player.Functions.AddWeapon(lootEntry.name, 30) 
            TriggerClientEvent('QBCore:Notify', source, "You found a weapon: "..lootEntry.name)
        else
            local added = Player.Functions.AddItem(lootEntry.name, 1)
            if added then
                TriggerClientEvent('QBCore:Notify', source, "You found a weapon item: "..lootEntry.name)
            else
                TriggerClientEvent('QBCore:Notify', source, "Inventory full!", "error")
            end
        end
    else
        local added = Player.Functions.AddItem(lootEntry.name, amount)
        if added then
            TriggerClientEvent('QBCore:Notify', source, "You found x"..amount.." "..lootEntry.name)
        end
    end
end

local objectCooldowns = {} 

RegisterNetEvent(Config.ServerEvents.SearchRequest, function(netId, pos)
    local src = source
    local now = os.time()
    if objectCooldowns[netId] and objectCooldowns[netId] > now then
        TriggerClientEvent('QBCore:Notify', src, "This was recently searched.", "error")
        return
    end


    TriggerClientEvent('QBCore:Notify', src, "Loot given1.", "error")
    local entry = weightedPick(Config.LootTable)
    if not entry then
        TriggerClientEvent('QBCore:Notify', src, "You found nothing.")
        objectCooldowns[netId] = os.time() + Config.ObjectCooldownSeconds
        TriggerClientEvent("garbage:client:setCooldown", -1, netId, Config.ObjectCooldownSeconds)
        return
    end

    giveLootToPlayer(src, entry)

    objectCooldowns[netId] = os.time() + Config.ObjectCooldownSeconds
    TriggerClientEvent("garbage:client:setCooldown", -1, netId, Config.ObjectCooldownSeconds)
end)