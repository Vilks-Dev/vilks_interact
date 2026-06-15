local InteractPoints = {}
local EntityInteracts = {}
local isUIVisible = false
local currentInteract = nil
local activeInteract = nil

local detectedData = nil
local detectedWorldPos = nil
local detectedEntity = nil 

local function GetKeyName(key)
    if Config and Config.KeyNames and Config.KeyNames[key] then
        return Config.KeyNames[key]
    end
    return "E"
end

local function ShowUI(data, screenX, screenY)
    SendNUIMessage({
        action = "show",
        key = GetKeyName(data.key or 38),
        label = data.label or "Interagir",
        theme = data.theme or "red",
        x = screenX,
        y = screenY
    })

    isUIVisible = true
    currentInteract = data
end

local function UpdateUIPosition(screenX, screenY)
    SendNUIMessage({
        action = "updatePosition",
        x = screenX,
        y = screenY
    })
end

local function HideUI()
    if not isUIVisible then return end

    SendNUIMessage({
        action = "hide"
    })

    isUIVisible = false
    currentInteract = nil
end

local function PlayInteractSound()
    PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
end

function AddInteractPoint(data)
    if not data then return nil end
    if not data.coords then return nil end

    local id = data.id or ("interact_" .. GetGameTimer() .. "_" .. math.random(1000, 9999))

    InteractPoints[id] = {
        id = id,
        coords = data.coords,
        label = data.label or "Interagir",
        key = data.key or 38,
        distance = data.distance or 2.5,
        theme = data.theme or "red",
        onInteract = data.onInteract,
        canInteract = data.canInteract,
        offset = data.offset or vector3(0, 0, 0.0)
    }

    return id
end

function RemoveInteractPoint(id)
    if id then
        InteractPoints[id] = nil
    end
    if currentInteract and currentInteract.id == id then
        HideUI()
        detectedData = nil
        detectedWorldPos = nil
        detectedEntity = nil
        activeInteract = nil
    end
end

function AddEntityInteract(data)
    if not data then return nil end
    if not data.entity then return nil end
    if not DoesEntityExist(data.entity) then return nil end

    local id = data.id or ("entity_" .. data.entity .. "_" .. math.random(1000, 9999))

    EntityInteracts[id] = {
        id = id,
        entity = data.entity,
        label = data.label or "Interagir",
        key = data.key or 38,
        distance = data.distance or 2.5,
        theme = data.theme or "red",
        onInteract = data.onInteract,
        canInteract = data.canInteract,
        offset = data.offset or vector3(0, 0, 0.0)
    }

    return id
end

function RemoveEntityInteract(id)
    if id then
        EntityInteracts[id] = nil
    end
    if currentInteract and currentInteract.id == id then
        HideUI()
        detectedData = nil
        detectedWorldPos = nil
        detectedEntity = nil
        activeInteract = nil
    end
end

exports('AddInteractPoint', AddInteractPoint)
exports('RemoveInteractPoint', RemoveInteractPoint)
exports('AddEntityInteract', AddEntityInteract)
exports('RemoveEntityInteract', RemoveEntityInteract)

CreateThread(function()
    while true do
        if activeInteract then
            if IsControlJustPressed(0, activeInteract.key or 38) then
                PlayInteractSound()
                if activeInteract.onInteract then
                    pcall(activeInteract.onInteract)
                end
            end
        end
        Wait(0)
    end
end)

CreateThread(function()
    while true do
        local sleep = 250
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        local closestData = nil
        local closestDist = 999999.0
        local closestWorldPos = nil
        local closestEntity = nil

        for _, data in pairs(InteractPoints) do
            if data and data.coords then
                local dist = #(playerCoords - data.coords)
                if dist < (data.distance or 2.5) and dist < closestDist then
                    local canInteract = true
                    if data.canInteract then
                        local ok, result = pcall(data.canInteract)
                        if ok then canInteract = result end
                    end
                    if canInteract ~= false then
                        closestDist = dist
                        closestData = data
                        local offset = data.offset or vector3(0, 0, 0.0)
                        closestWorldPos = data.coords + offset
                        closestEntity = nil
                    end
                end
            end
        end

        for _, data in pairs(EntityInteracts) do
            if data and data.entity and DoesEntityExist(data.entity) then
                local entityCoords = GetEntityCoords(data.entity)
                local dist = #(playerCoords - entityCoords)
                if dist < (data.distance or 2.5) and dist < closestDist then
                    local canInteract = true
                    if data.canInteract then
                        local ok, result = pcall(data.canInteract)
                        if ok then canInteract = result end
                    end
                    if canInteract ~= false then
                        closestDist = dist
                        closestData = data
                        local offset = data.offset or vector3(0, 0, 0.0)
                        closestWorldPos = entityCoords + offset
                        closestEntity = data.entity
                    end
                end
            end
        end

        detectedData = closestData
        detectedWorldPos = closestWorldPos
        detectedEntity = closestEntity

        if closestData then
            sleep = 80 
        end

        Wait(sleep)
    end
end)


CreateThread(function()
    while true do
        if detectedData and detectedWorldPos then
            local worldPos = detectedWorldPos
            if detectedEntity and DoesEntityExist(detectedEntity) then
                local offset = detectedData.offset or vector3(0, 0, 0.0)
                worldPos = GetEntityCoords(detectedEntity) + offset
            end

            local onScreen, screenX, screenY = World3dToScreen2d(worldPos.x, worldPos.y, worldPos.z)

            if onScreen then
                activeInteract = detectedData

                if not isUIVisible or (currentInteract and currentInteract.id ~= detectedData.id) then
                    ShowUI(detectedData, screenX, screenY)
                else
                    UpdateUIPosition(screenX, screenY)
                end
            else
                activeInteract = nil
                HideUI()
            end

            Wait(0) 
        else
            activeInteract = nil
            HideUI()
            Wait(100) 
        end
    end
end)

RegisterNUICallback('closeUI', function(data, cb)
    HideUI()
    cb('ok')
end)
