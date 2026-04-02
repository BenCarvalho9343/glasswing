-- src/states/game.lua

local DialogueEngine = require("src/dialogue/dialogueEngine")
local dialogues = require("src/dialogue/dialogues")
local Player = require("src/entities/player")
local Enemy = require("src/entities/enemy")
local Shard = require("src/entities/shard")
local Map = require("src/world/map")
local Camera = require("src/world/camera")
local Inventory = require("src/ui/inventory")
local RoomManager = require("src/world/roomManager")
local Fonts = require("src/ui/fonts")

local game = {}
local player
local camera
local inventory
local roomManager
local enemies
local shards
local StateManager
local elaraTriggered = false
local titleTriggered = false
local tutorialComplete = false
local bgImage = love.graphics.newImage("assets/sprites/bg_gilded.png")

local function spawnEnemiesForRoom(roomName, tiles)
    if roomName == "room1" then
        return { Enemy.new(1700, 300, tiles) }
    elseif roomName == "room2" then
        return {
            Enemy.new(400, 300, tiles),
            Enemy.new(800, 300, tiles),
        }
    end
    return {}
end

local function checkCombat()
    for _, enemy in ipairs(enemies) do
        if not enemy.alive then goto continue end

        local overlapX = player.x < enemy.x + enemy.width and player.x + player.width > enemy.x
        local overlapY = player.y < enemy.y + enemy.height and player.y + player.height > enemy.y

        if overlapX and overlapY then
            if player.isDashing then
                enemy:die()
                player.canDash = true
                player.vy = -300
                camera:shake(8)
                love.timer.sleep(0.04)
                player:triggerHitStop(0.05)

                if enemy.dropsShard then
                    table.insert(shards, Shard.new(enemy.x, enemy.y))
                end
            else
                local pushLeft = (player.x + player.width) - enemy.x
                local pushRight = (enemy.x + enemy.width) - player.x
                if pushLeft < pushRight then
                    player.x = enemy.x - player.width
                else
                    player.x = enemy.x + enemy.width
                end
                player:takeDamage()
            end
        end

        ::continue::
    end
end

local function checkShards()
    for _, shard in ipairs(shards) do
        if shard:checkCollect(player) then
            inventory:addShard()
        end
    end
end

local function checkElaraProximity()
    if elaraTriggered then return end
    if inventory.shards < 1 then return end
    if not inventory.upgrades.directionalDash then
        if player.x < 200 and roomManager.currentRoomName == "room1" then
            elaraTriggered = true
            DialogueEngine.start(dialogues.elara_upgrade, function()
                inventory.upgrades.directionalDash = true
                player.directionalDash = true
                tutorialComplete = true
                titleTriggered = true
            end)
        end
    end
end

local function changeRoom(roomName, spawnAt)
    local newMap = roomManager:loadRoom(roomName, spawnAt)
    local mapPixelW = newMap.map.width * newMap.map.tilewidth
    camera:setBounds(mapPixelW, newMap.map.height * newMap.map.tileheight)
    enemies = spawnEnemiesForRoom(roomName, newMap.tiles)
    shards = {}

    -- Remove player from old bump world and add to new one
    player.bumpWorld:remove(player)
    player.bumpWorld = newMap.world
    player.x = newMap.spawnX
    player.y = newMap.spawnY
    newMap.world:add(player, player.x, player.y, player.width, player.height)
end

function game.enter()
    StateManager = require("src/stateManager")
    roomManager = RoomManager.new()
    camera = Camera.new()

    if not inventory then
        inventory = Inventory.new()
    end

    shards = {}
    elaraTriggered = not tutorialComplete and false or elaraTriggered

    local startMap = roomManager:loadRoom("room1", nil)
    local mapPixelW = startMap.map.width * startMap.map.tilewidth
    camera:setBounds(mapPixelW, startMap.map.height * startMap.map.tileheight)

    player = Player.new(startMap.spawnX, startMap.spawnY, startMap.world)

    if tutorialComplete then
        player.directionalDash = true
    end

    enemies = spawnEnemiesForRoom("room1", startMap.tiles)

    if not tutorialComplete then
        DialogueEngine.start(dialogues.elara_intro, function()
            print("Intro dialogue done")
        end)
    end
end

function game.update(dt)
    DialogueEngine.update(dt)

    if inventory.open then return end

    if not DialogueEngine.isActive() then
        player:update(dt)

        for _, enemy in ipairs(enemies) do
            enemy:update(dt, player.x, player.y)
        end

        checkCombat()
        checkShards()
        checkElaraProximity()

        -- Check room transitions
        roomManager:checkTransitions(player)
        roomManager:update(dt, player, changeRoom)

        camera:update(dt, player.x + player.width / 2, player.y + player.height / 2)

        if titleTriggered then
            titleTriggered = false
            StateManager.switch("title")
        end

        if player.isDead then
            game.enter()
        end
    end
end

function game.draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(bgImage, 0, 0)

    camera:apply()
        roomManager.currentMap:draw()
        for _, shard in ipairs(shards) do
            shard:draw()
        end
        for _, enemy in ipairs(enemies) do
            enemy:draw()
        end
        player:draw()
    camera:release()

    -- HUD
    love.graphics.setFont(Fonts.ui)
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("HEALTH: " .. player.health .. " / " .. player.maxHealth, 20, 20)
    love.graphics.setColor(0.6, 0.9, 1.0)
    love.graphics.print("SHARDS: " .. inventory.shards, 20, 44)
    love.graphics.setColor(0.8, 0.8, 0.8)
    love.graphics.print("ROOM: " .. roomManager.currentRoomName, 20, 68)

    DialogueEngine.draw()
    inventory:draw()

    -- Draw fade on top of everything
    roomManager:drawFade()
end

function game.keypressed(key)
    if key == "i" then
        if not DialogueEngine.isActive() then
            inventory:toggle()
        end
        return
    end

    if inventory.open then return end

    if DialogueEngine.isActive() then
        if key == "space" then
            DialogueEngine.advance()
        end
        return
    end

    if key == "space" or key == "w" or key == "up" then
        player:jump()
    end
    if key == "x" then
        player:dash()
    end
end

return game