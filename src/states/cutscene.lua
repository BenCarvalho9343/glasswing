-- src/states/cutscene.lua

local Fonts = require("src/ui/fonts")

local cutscene = {}

-- Narration lines with delays
local narration = {
    { text = "200 years ago, the fog came.", time = 1.0 },
    { text = "It rose from the oceans. Silent. Hungry.", time = 3.5 },
    { text = "It consumed everything it touched.", time = 6.5 },
    { text = "Humanity fled upward. Into the Spires.", time = 9.5 },
    { text = "They built higher. And higher. And higher.", time = 13.0 },
    { text = "I was one of the few who still went below.", time = 17.0 },
    { text = "A Courier. A scavenger. A Glass Wing pilot.", time = 20.0 },
    { text = "Until today.", time = 23.5 },
}

local timer = 0
local phase = "falling"  -- falling, crash, fade
local fadeAlpha = 0
local fogY = 0
local playerY = -60
local playerX = 0
local crashY = 0
local shakeX = 0
local shakeTimer = 0
local done = false
local StateManager

-- Fog particles
local fogParticles = {}

local function initFog(screenW, screenH)
    fogY = screenH * 0.72
    crashY = screenH * 0.68 - 36
    for i = 1, 40 do
        table.insert(fogParticles, {
            x = math.random(0, screenW),
            y = fogY + math.random(0, 80),
            w = math.random(80, 200),
            h = math.random(20, 50),
            speed = math.random(10, 30),
            alpha = math.random(3, 7) / 10,
        })
    end
end

function cutscene.enter()
    StateManager = require("src/stateManager")
    timer = 0
    phase = "falling"
    fadeAlpha = 0
    playerY = -60
    done = false
    shakeX = 0
    shakeTimer = 0
    fogParticles = {}

    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()
    playerX = screenW / 2 - 10
    initFog(screenW, screenH)
end

function cutscene.update(dt)
    if done then return end
    timer = timer + dt

    local screenH = love.graphics.getHeight()

    -- Animate fog rising slowly
    fogY = fogY - 2 * dt
    for _, p in ipairs(fogParticles) do
        p.x = p.x + p.speed * dt
        if p.x > love.graphics.getWidth() + 200 then
            p.x = -200
        end
        p.y = p.y - 1.5 * dt
    end

    -- Phase: Caelum falling
    if phase == "falling" then
        playerY = playerY + 280 * dt
        if playerY >= crashY then
            playerY = crashY
            phase = "crash"
            shakeTimer = 0.4
        end
    end

    -- Phase: crash shake
    if phase == "crash" then
        shakeTimer = shakeTimer - dt
        shakeX = (math.random() * 2 - 1) * 10 * (shakeTimer / 0.4)
        if shakeTimer <= 0 then
            shakeX = 0
            phase = "narration"
        end
    end

    -- Phase: fade out at the end
    if timer > 26.5 then
        phase = "fade"
    end

    if phase == "fade" then
        fadeAlpha = fadeAlpha + dt * 1.2
        if fadeAlpha >= 1 then
            fadeAlpha = 1
            if not done then
                done = true
                StateManager.switch("game")
            end
        end
    end
end

function cutscene.draw()
    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()

    -- Background - dark spire city
    love.graphics.setColor(0.04, 0.06, 0.1)
    love.graphics.rectangle("fill", 0, 0, screenW, screenH)

    -- Draw some spire silhouettes in the background
    love.graphics.setColor(0.07, 0.09, 0.14)
    local spires = {
        {x=50, w=60, h=300}, {x=150, w=40, h=200}, {x=250, w=80, h=400},
        {x=400, w=50, h=250}, {x=500, w=90, h=350}, {x=650, w=45, h=280},
        {x=750, w=70, h=320}, {x=900, w=55, h=380}, {x=1000, w=85, h=240},
        {x=1150, w=60, h=300},
    }
    for _, s in ipairs(spires) do
        love.graphics.rectangle("fill", s.x, screenH - s.h, s.w, s.h)
    end

    -- Draw fog layers
    for _, p in ipairs(fogParticles) do
        love.graphics.setColor(0.1, 0.25, 0.2, p.alpha)
        love.graphics.rectangle("fill", p.x, p.y, p.w, p.h)
    end

    -- Solid fog base
    love.graphics.setColor(0.08, 0.18, 0.15, 0.85)
    love.graphics.rectangle("fill", 0, fogY + 40, screenW, screenH)

    -- Draw Caelum falling
    love.graphics.push()
    love.graphics.translate(shakeX, 0)
    love.graphics.setColor(0.9, 0.9, 1.0)
    love.graphics.rectangle("fill", playerX, playerY, 20, 36)
    -- Wings (broken, tilted)
    love.graphics.setColor(0.5, 0.8, 1.0, 0.6)
    love.graphics.polygon("fill",
        playerX - 20, playerY + 10,
        playerX, playerY + 8,
        playerX - 5, playerY + 28
    )
    love.graphics.polygon("fill",
        playerX + 20 + 20, playerY + 10,
        playerX + 20, playerY + 8,
        playerX + 20 + 5, playerY + 28
    )
    love.graphics.pop()

    -- Narration text
    love.graphics.setFont(Fonts.dialogue)
    for _, line in ipairs(narration) do
        if timer >= line.time and timer < line.time + 3.0 then
            local alpha = 1
            local age = timer - line.time
            if age < 0.5 then
                alpha = age / 0.5
            elseif age > 2.5 then
                alpha = 1 - (age - 2.5) / 0.5
            end
            love.graphics.setColor(1, 1, 1, alpha)
            local textW = Fonts.dialogue:getWidth(line.text)
            love.graphics.print(line.text, screenW / 2 - textW / 2, screenH - 160)
        end
    end

    -- Skip prompt
    love.graphics.setFont(Fonts.small)
    love.graphics.setColor(1, 1, 1, 0.3)
    love.graphics.print("Press Escape to skip", 20, screenH - 30)

    -- Fade overlay
    if fadeAlpha > 0 then
        love.graphics.setColor(0, 0, 0, fadeAlpha)
        love.graphics.rectangle("fill", 0, 0, screenW, screenH)
    end
end

function cutscene.keypressed(key)
    if key == "escape" then
        done = true
        StateManager.switch("game")
    end
end

return cutscene