local menu = {}
local Fonts = require("src/ui/fonts")
local StateManager

function menu.enter()
    -- Lazy load to avoid circular dependency
    StateManager = require("src/stateManager")
end

function menu.update(dt) end

function menu.draw()
    love.graphics.setColor(0.05, 0.08, 0.12)
    love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())

    love.graphics.setFont(Fonts.title)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("GLASS WING", 460, 280)

    love.graphics.setFont(Fonts.ui)
    love.graphics.setColor(0.5, 0.8, 1.0, 0.8)
    love.graphics.print("Press Enter to Start", 530, 360)
end

local switched = false
function menu.keypressed(key)
if key == "return" and not switched then
        switched = true
        StateManager.switch("cutscene")
    end
end

return menu