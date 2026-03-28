-- Glass Wing - main.lua

local StateManager = require("src/stateManager")
local Fonts = require("src/ui/fonts")

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    Fonts.load()
    StateManager.load()
end

function love.update(dt)
    StateManager.update(dt)
end

function love.draw()
    StateManager.draw()
end

function love.keypressed(key)
    StateManager.keypressed(key)
end