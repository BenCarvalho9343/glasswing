-- src/stateManager.lua
-- Controls which state (menu, game, dialogue etc) is active

local StateManager = {}

-- Import your states
local states = {
    menu = require("src/states/menu"),
    game = require("src/states/game"),
    cutscene = require("src/states/cutscene"),
    title = require("src/states/title"),
}

local currentState = nil

function StateManager.load()
    -- Start on the menu
    StateManager.switch("menu")
end

function StateManager.switch(stateName)
    if currentState and currentState.leave then
        currentState.leave()
    end
    currentState = states[stateName]
    if currentState.enter then
        currentState.enter()
    end
end

function StateManager.update(dt)
    if currentState and currentState.update then
        currentState.update(dt)
    end
end

function StateManager.draw()
    if currentState and currentState.draw then
        currentState.draw()
    end
end

function StateManager.keypressed(key)
    if currentState and currentState.keypressed then
        currentState.keypressed(key)
    end
end

return StateManager