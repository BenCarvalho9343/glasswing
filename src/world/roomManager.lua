-- src/world/roomManager.lua

local Map = require("src/world/map")

local RoomManager = {}
RoomManager.__index = RoomManager

-- Define all rooms and their connections
local roomData = {
    room1 = {
        path = "assets/maps/room1.lua",
        exits = {
            exitRight = { room = "room2", spawnAt = "exitLeft" },
        }
    },
    room2 = {
        path = "assets/maps/room2.lua",
        exits = {
            exitLeft = { room = "room1", spawnAt = "exitRight" },
        }
    },
}

function RoomManager.new()
    local self = setmetatable({}, RoomManager)
    self.currentRoomName = nil
    self.currentMap = nil
    self.triggerZones = {}
    self.pendingTransition = nil
    self.fadeAlpha = 0
    self.fading = false
    self.fadeDirection = "out"  -- "out" = fading to black, "in" = fading from black
    self.fadeSpeed = 2.0
    self.onTransitionComplete = nil
    self.transitionLockTimer = 0
    return self
end

function RoomManager:loadRoom(roomName, spawnPointName)
    local data = roomData[roomName]
    if not data then
        print("ERROR: Room not found:", roomName)
        return
    end

    self.currentRoomName = roomName
    self.currentMap = Map.new(data.path)
    self.triggerZones = {}

    -- Load exit trigger zones from the map's object layer
    if self.currentMap.map.layers["objects"] then
        for _, obj in pairs(self.currentMap.map.layers["objects"].objects) do
            -- Check for exit zones (rectangles)
            if obj.shape == "rectangle" and roomData[roomName].exits[obj.name] then
                table.insert(self.triggerZones, {
                    name = obj.name,
                    x = obj.x,
                    y = obj.y + self.currentMap.offsetY,
                    width = obj.width,
                    height = obj.height,
                    exit = roomData[roomName].exits[obj.name]
                })
            end

            -- Override spawn point if specified
            if spawnPointName and obj.name == spawnPointName then
                -- If we are spawning from an exit rectangle, nudge inward so we do not
                -- instantly overlap the transition zone and bounce back.
                if obj.shape == "rectangle" then
                    local spawnBuffer = 80
                    if obj.name == "exitLeft" then
                        self.currentMap.spawnX = obj.x + obj.width + spawnBuffer
                        self.currentMap.spawnY = obj.y + self.currentMap.offsetY
                    elseif obj.name == "exitRight" then
                        self.currentMap.spawnX = obj.x - spawnBuffer
                        self.currentMap.spawnY = obj.y + self.currentMap.offsetY
                    else
                        self.currentMap.spawnX = obj.x
                        self.currentMap.spawnY = obj.y + self.currentMap.offsetY
                    end
                else
                    self.currentMap.spawnX = obj.x
                    self.currentMap.spawnY = obj.y + self.currentMap.offsetY
                end
            end
        end
    end

    if spawnPointName then
        self.transitionLockTimer = 0.25
    end

    return self.currentMap
end

function RoomManager:checkTransitions(player)
    if self.fading or self.transitionLockTimer > 0 then return end

    for _, zone in ipairs(self.triggerZones) do
        local overlapX = player.x < zone.x + zone.width and player.x + player.width > zone.x
        local overlapY = player.y < zone.y + zone.height and player.y + player.height > zone.y

        if overlapX and overlapY then
            self.pendingTransition = zone.exit
            self:startFade("out")
            return
        end
    end
end

function RoomManager:startFade(direction)
    self.fading = true
    self.fadeDirection = direction
    if direction == "out" then
        self.fadeAlpha = 0
    else
        self.fadeAlpha = 1
    end
end

function RoomManager:update(dt, player, onRoomChange)
    if self.transitionLockTimer > 0 then
        self.transitionLockTimer = math.max(0, self.transitionLockTimer - dt)
    end

    if not self.fading then return end

    if self.fadeDirection == "out" then
        self.fadeAlpha = self.fadeAlpha + dt * self.fadeSpeed
        if self.fadeAlpha >= 1 then
            self.fadeAlpha = 1
            -- Transition is complete, load new room
            if self.pendingTransition and onRoomChange then
                onRoomChange(self.pendingTransition.room, self.pendingTransition.spawnAt)
            end
            self.pendingTransition = nil
            self:startFade("in")
        end
    elseif self.fadeDirection == "in" then
        self.fadeAlpha = self.fadeAlpha - dt * self.fadeSpeed
        if self.fadeAlpha <= 0 then
            self.fadeAlpha = 0
            self.fading = false
        end
    end
end

function RoomManager:drawFade()
    if self.fadeAlpha <= 0 then return end
    love.graphics.setColor(0, 0, 0, self.fadeAlpha)
    love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
end

return RoomManager