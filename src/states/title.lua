-- src/states/title.lua

local Fonts = require("src/ui/fonts")
local title = {}
local timer = 0
local alpha = 0
local phase = "fadein"
local StateManager

function title.enter()
    StateManager = require("src/stateManager")
    timer = 0
    alpha = 0
    phase = "fadein"
end

function title.update(dt)
    timer = timer + dt

    if phase == "fadein" then
        alpha = math.min(1, timer / 1.5)
        if alpha >= 1 then phase = "hold" end

    elseif phase == "hold" then
        if timer > 4.5 then phase = "fadeout" end

    elseif phase == "fadeout" then
        alpha = math.max(0, 1 - (timer - 4.5) / 1.5)
        if alpha <= 0 then
            StateManager.switch("game")
        end
    end
end

function title.draw()
    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()

    love.graphics.setColor(0, 0, 0)
    love.graphics.rectangle("fill", 0, 0, screenW, screenH)

    -- Main title
    love.graphics.setFont(Fonts.title)
    love.graphics.setColor(1, 1, 1, alpha)
    local titleText = "GLASS WING"
    local titleW = Fonts.title:getWidth(titleText)
    love.graphics.print(titleText, screenW / 2 - titleW / 2, screenH / 2 - 40)

    -- Subtitle
    love.graphics.setFont(Fonts.ui)
    love.graphics.setColor(0.5, 0.8, 1.0, alpha * 0.8)
    local subText = "The Drowned Silence"
    local subW = Fonts.ui:getWidth(subText)
    love.graphics.print(subText, screenW / 2 - subW / 2, screenH / 2 + 20)
end

function title.keypressed(key)
    if key == "space" or key == "return" then
        StateManager.switch("game")
    end
end

return title