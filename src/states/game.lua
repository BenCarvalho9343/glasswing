-- src/states/game.lua

local DialogueEngine = require("src/dialogue/dialogueEngine")
local dialogues = require("src/dialogue/dialogues")
local Player = require("src/entities/player")
local Enemy = require("src/entities/enemy")
local Shard = require("src/entities/shard")
local Map = require("src/world/map")
local Camera = require("src/world/camera")
local Inventory = require("src/ui/inventory")
local Fonts = require("src/ui/fonts")

local game = {}
local player
local map
local camera
local enemies
local shards
local inventory
local StateManager
local elaraTriggered = false
local titleTriggered = false
local tutorialComplete = false

local function checkCombat()
    for i, enemy in ipairs(enemies) do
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

                -- Drop shard where enemy died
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
    -- Trigger Elara upgrade dialogue when player has a shard
    -- and is near the start of the map (where Elara is)
    if elaraTriggered then return end
    if inventory.shards < 1 then return end
    if not inventory.upgrades.directionalDash then
        if player.x < 200 then
            elaraTriggered = true
DialogueEngine.start(dialogues.elara_upgrade, function()
                inventory.upgrades.directionalDash = true
                player.directionalDash = true
                tutorialComplete = true
                titleTriggered = true
                print("Upgrade applied, directionalDash:", player.directionalDash)
            end)
        end
    end
end

function game.enter()
    StateManager = require("src/stateManager")
    map = Map.new("assets/maps/map1.lua")
    player = Player.new(map.spawnX, map.spawnY, map.world)
    camera = Camera.new()

    -- Restore upgrades to new player object
    if tutorialComplete then
        player.directionalDash = true
    end

    if not inventory then
        inventory = Inventory.new()
    end
    shards = {}

    if not tutorialComplete then
        elaraTriggered = false
        titleTriggered = false
    end

    enemies = {
        Enemy.new(600, 300, map.tiles),
    }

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
        camera:update(dt, player.x + player.width / 2, player.y + player.height / 2)

        -- Title card trigger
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
    love.graphics.setColor(0.05, 0.08, 0.12)
    love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())

    camera:apply()
        map:draw()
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

    DialogueEngine.draw()
    inventory:draw()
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