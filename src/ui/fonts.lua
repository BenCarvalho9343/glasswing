-- src/ui/fonts.lua
-- Central place to load and access all fonts in the game

local Fonts = {}

function Fonts.load()
    Fonts.ui        = love.graphics.newFont("assets/fonts/oxanium.ttf", 16)
    Fonts.dialogue  = love.graphics.newFont("assets/fonts/oxanium.ttf", 18)
    Fonts.speaker   = love.graphics.newFont("assets/fonts/oxanium.ttf", 14)
    Fonts.echo      = love.graphics.newFont("assets/fonts/share_tech_mono.ttf", 16)
    Fonts.title     = love.graphics.newFont("assets/fonts/oxanium.ttf", 48)
    Fonts.small     = love.graphics.newFont("assets/fonts/oxanium.ttf", 12)
end

return Fonts