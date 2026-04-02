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

function Camera:setBounds(mapPixelW, mapPixelH)
    self.mapPixelW = mapPixelW
    self.mapPixelH = mapPixelH
end

function Camera:update(dt, targetX, targetY)
    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()

    -- Horizontal: follow player, clamp to map bounds
    if self.mapPixelW and self.mapPixelW > screenW then
        local desiredX = targetX - screenW / 2
        self.x = math.max(0, math.min(desiredX, self.mapPixelW - screenW))
    else
        self.x = 0
    end

    -- Vertical: always locked (map height <= screen height)
    self.y = 0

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