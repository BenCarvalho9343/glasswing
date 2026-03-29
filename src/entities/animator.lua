-- src/entities/animator.lua

local Animator = {}
Animator.__index = Animator

function Animator.new(animations, defaultAnim, frameW, frameH)
    local self = setmetatable({}, Animator)
    self.animations = animations
    self.currentAnim = defaultAnim
    self.currentFrame = 1
    self.timer = 0
    self.frameW = frameW
    self.frameH = frameH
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

function Animator:draw(x, y, facingRight)
    local anim = self.animations[self.currentAnim]
    if not anim then return end

    local imgW = anim.image:getWidth()
    local imgH = anim.image:getHeight()

    print(self.currentAnim, "frame:", self.currentFrame, "frameW:", self.frameW, "imgW:", imgW, "quadX:", (self.currentFrame - 1) * self.frameW)

    local scale = 2
    local scaleX = facingRight and -scale or scale

    local quad = love.graphics.newQuad(
        (self.currentFrame - 1) * self.frameW,
        0,
        self.frameW,
        self.frameH,
        anim.image:getWidth(),
        anim.image:getHeight()
    )

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(
        anim.image,
        quad,
        facingRight and x + self.frameW * scale or x,
        y,
        0,
        scaleX,
        scale
    )
end

return Animator