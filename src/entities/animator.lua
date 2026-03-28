-- src/entities/animator.lua
-- Handles sprite animation for any entity

local Animator = {}
Animator.__index = Animator

function Animator.new(animations, defaultAnim)
    local self = setmetatable({}, Animator)
    self.animations = animations
    self.currentAnim = defaultAnim
    self.currentFrame = 1
    self.timer = 0
    return self
end

function Animator:update(dt)
    local anim = self.animations[self.currentAnim]
    if not anim then return end

    self.timer = self.timer + dt
    if self.timer >= anim.speed then
        self.timer = 0
        self.currentFrame = self.currentFrame + 1
        if self.currentFrame > anim.frames then
            self.currentFrame = 1
        end
    end
end

function Animator:switch(animName)
    if self.currentAnim == animName then return end
    self.currentAnim = animName
    self.currentFrame = 1
    self.timer = 0
end

function Animator:draw(x, y, facingRight, frameW, frameH)
    local anim = self.animations[self.currentAnim]
    if not anim then return end

    local scale = 2
    local scaleX = facingRight and -scale or scale

    local quad = love.graphics.newQuad(
        (self.currentFrame - 1) * frameW,
        0,
        frameW,
        frameH,
        anim.image:getWidth(),
        anim.image:getHeight()
    )

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(
        anim.image,
        quad,
        facingRight and x + frameW * scale or x,
        y,
        0,
        scaleX,
        scale
    )
end

return Animator