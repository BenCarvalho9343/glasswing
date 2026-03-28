-- src/ui/inventory.lua

local Fonts = require("src/ui/fonts")

local Inventory = {}
Inventory.__index = Inventory

function Inventory.new()
    local self = setmetatable({}, Inventory)
    self.open = false
    self.shards = 0
    self.upgrades = {
        directionalDash = false,
    }
    return self
end

function Inventory:addShard()
    self.shards = self.shards + 1
end

function Inventory:toggle()
    self.open = not self.open
end

function Inventory:draw()
    if not self.open then return end

    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()

    -- Dim background
    love.graphics.setColor(0, 0, 0, 0.75)
    love.graphics.rectangle("fill", 0, 0, screenW, screenH)

    -- Inventory panel
    local panelW = 500
    local panelH = 400
    local panelX = screenW / 2 - panelW / 2
    local panelY = screenH / 2 - panelH / 2

    love.graphics.setColor(0.05, 0.08, 0.14)
    love.graphics.rectangle("fill", panelX, panelY, panelW, panelH, 8, 8)
    love.graphics.setColor(0.4, 0.6, 0.9, 0.8)
    love.graphics.rectangle("line", panelX, panelY, panelW, panelH, 8, 8)

    -- Title
    love.graphics.setFont(Fonts.title)
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("INVENTORY", panelX + 20, panelY + 20)

    -- Divider
    love.graphics.setColor(0.4, 0.6, 0.9, 0.4)
    love.graphics.rectangle("fill", panelX + 20, panelY + 80, panelW - 40, 1)

    -- Prismatic Shards
    love.graphics.setFont(Fonts.ui)
    love.graphics.setColor(0.6, 0.9, 1.0)
    love.graphics.print("PRISMATIC SHARDS", panelX + 20, panelY + 100)

    -- Draw shard icons
    for i = 1, self.shards do
        local sx = panelX + 20 + (i - 1) * 28
        local sy = panelY + 130
        love.graphics.setColor(0.4, 0.8, 1.0, 0.3)
        love.graphics.rectangle("fill", sx - 4, sy - 4, 24, 24, 4, 4)
        love.graphics.setColor(0.6, 0.9, 1.0, 0.8)
        love.graphics.rectangle("fill", sx, sy, 16, 16, 2, 2)
        love.graphics.setColor(1, 1, 1)
        love.graphics.rectangle("fill", sx + 4, sy + 2, 4, 4)
    end

    if self.shards == 0 then
        love.graphics.setColor(0.5, 0.5, 0.5)
        love.graphics.print("None", panelX + 20, panelY + 130)
    end

    -- Upgrades section
    love.graphics.setColor(0.4, 0.6, 0.9, 0.4)
    love.graphics.rectangle("fill", panelX + 20, panelY + 200, panelW - 40, 1)

    love.graphics.setFont(Fonts.ui)
    love.graphics.setColor(0.6, 0.9, 1.0)
    love.graphics.print("WING UPGRADES", panelX + 20, panelY + 220)

    -- Directional dash upgrade
    local unlocked = self.upgrades.directionalDash
    love.graphics.setColor(unlocked and 0.4 or 0.3, unlocked and 0.9 or 0.3, unlocked and 1.0 or 0.3)
    love.graphics.rectangle("fill", panelX + 20, panelY + 255, 12, 12, 2, 2)
    love.graphics.setColor(unlocked and 1 or 0.5, unlocked and 1 or 0.5, unlocked and 1 or 0.5)
    love.graphics.print("Directional Dash  [1 Shard]", panelX + 40, panelY + 252)

    if unlocked then
        love.graphics.setColor(0.4, 0.9, 0.4)
        love.graphics.print("UNLOCKED", panelX + 340, panelY + 252)
    end

    -- Close hint
    love.graphics.setFont(Fonts.small)
    love.graphics.setColor(1, 1, 1, 0.4)
    love.graphics.print("Press I to close", panelX + panelW - 120, panelY + panelH - 30)
end

return Inventory