-- src/entities/shard.lua

local Shard = {}
Shard.__index = Shard

function Shard.new(x, y)
    local self = setmetatable({}, Shard)
    self.x = x
    self.y = y
    self.width = 16
    self.height = 16
    self.collected = false
    self.bobTimer = 0
    return self
end

function Shard:update(dt)
    if self.collected then return end
    self.bobTimer = self.bobTimer + dt
end

function Shard:checkCollect(player)
    if self.collected then return false end
    local overlapX = player.x < self.x + self.width and player.x + player.width > self.x
    local overlapY = player.y < self.y + self.height and player.y + player.height > self.y
    if overlapX and overlapY then
        self.collected = true
        return true
    end
    return false
end

function Shard:draw()
    if self.collected then return end
    local bob = math.sin(self.bobTimer * 3) * 4

    love.graphics.setColor(0.4, 0.8, 1.0, 0.3)
    love.graphics.rectangle("fill", self.x - 4, self.y - 4 + bob, self.width + 8, self.height + 8, 4, 4)

    love.graphics.setColor(0.6, 0.9, 1.0, 0.8)
    love.graphics.rectangle("fill", self.x, self.y + bob, self.width, self.height, 2, 2)

    love.graphics.setColor(1, 1, 1, 0.9)
    love.graphics.rectangle("fill", self.x + 4, self.y + 2 + bob, 4, 4)
end

return Shard