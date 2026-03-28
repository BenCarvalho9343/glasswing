-- src/world/camera.lua

local Camera = {}
Camera.__index = Camera

function Camera.new()
    local self = setmetatable({}, Camera)
    self.x = 0
    self.y = 0
    self.smoothing = 5
    self.shakeIntensity = 0
    self.shakeX = 0
    self.shakeY = 0
    return self
end

function Camera:shake(intensity)
    self.shakeIntensity = intensity
end

function Camera:update(dt, targetX, targetY)
    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()

    local goalX = targetX - screenW / 2
    local goalY = targetY - screenH / 2

    self.x = self.x + (goalX - self.x) * self.smoothing * dt
    self.y = self.y + (goalY - self.y) * self.smoothing * dt

    -- Decay shake
    self.shakeIntensity = self.shakeIntensity * 0.9
    if self.shakeIntensity < 0.5 then self.shakeIntensity = 0 end
    self.shakeX = (math.random() * 2 - 1) * self.shakeIntensity
    self.shakeY = (math.random() * 2 - 1) * self.shakeIntensity
end

function Camera:apply()
    love.graphics.push()
    love.graphics.translate(
        -math.floor(self.x) + math.floor(self.shakeX),
        -math.floor(self.y) + math.floor(self.shakeY)
    )
end

function Camera:release()
    love.graphics.pop()
end

return Camera