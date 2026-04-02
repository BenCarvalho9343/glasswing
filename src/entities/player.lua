-- src/entities/player.lua

local Player = {}
local Animator = require("src/entities/animator")
Player.__index = Player

local GRAVITY = 1800
local MOVE_SPEED = 220
local JUMP_FORCE = -580
local DASH_SPEED = 600
local DASH_DURATION = 0.22
local DASH_COOLDOWN = 0.4
local COYOTE_TIME = 0.08

function Player.new(x, y, bumpWorld)
    local self = setmetatable({}, Player)

    self.x = x
    self.y = y
    self.width = 64
    self.height = 96
    self.vx = 0
    self.vy = 0

    self.onGround = false
    self.facingRight = true
    self.isDashing = false
    self.canDash = true
    self.directionalDash = false
    self.dashDirX = 1
    self.dashDirY = 0

    self.dashTimer = 0
    self.dashCooldownTimer = 0
    self.coyoteTimer = 0

    -- Health
    self.maxHealth = 3
    self.health = 3
    self.isInvincible = false
    self.invincibleTimer = 0
    self.invincibleDuration = 1.2
    self.isDead = false

    -- Ghost trail
    self.ghosts = {}
    self.ghostTimer = 0
    self.ghostInterval = 0.02

    -- Hit-stop
    self.hitStop = 0

    self.bumpWorld = bumpWorld
    -- Load sprites
    local idleImage = love.graphics.newImage("assets/sprites/caelum_idle.png")
    local runImage = love.graphics.newImage("assets/sprites/caelum_run.png")
    local dashImage = love.graphics.newImage("assets/sprites/caelum_dash.png")
    local jumpImage = love.graphics.newImage("assets/sprites/caelum_jump.png")

    self.frameW = 32
    self.frameH = 48

    self.animator = Animator.new({
        idle = { image = idleImage, frames = 4, speed = 0.15 },
        run  = { image = runImage,  frames = 4, speed = 0.1  },
        dash = { image = dashImage, frames = 4, speed = 0.05 },
        jump = { image = jumpImage, frames = 5, speed = 0.1  },
    }, "idle", 32, 48)
    bumpWorld:add(self, x, y, self.width, self.height)

    return self
end

function Player:update(dt)
    -- Hit-stop freezes all movement
    if self.hitStop > 0 then
        self.hitStop = self.hitStop - dt
        return
    end
    -- Update animation state
if self.isDashing then
        self.animator:switch("dash")
    elseif not self.onGround and math.abs(self.vy) > 10 then
        self.animator:switch("jump")
    elseif math.abs(self.vx) > 0 then
        self.animator:switch("run")
    else
        self.animator:switch("idle")
    end
    self.animator:update(dt)

-- Horizontal movement (skip if dashing)
    if not self.isDashing then
        self.vx = 0
        if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
            self.vx = -MOVE_SPEED
            self.facingRight = false
        end
        if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
            self.vx = MOVE_SPEED
            self.facingRight = true
        end
    end

    -- Dash
if self.isDashing then
        self.dashTimer = self.dashTimer - dt
        self.vx = self.dashDirX * DASH_SPEED
        self.vy = self.dashDirY * DASH_SPEED
        if self.dashTimer <= 0 then
            self.isDashing = false
            self.dashCooldownTimer = DASH_COOLDOWN
            self.vy = 0
        end
    end

    if self.dashCooldownTimer > 0 then
        self.dashCooldownTimer = self.dashCooldownTimer - dt
        if self.dashCooldownTimer <= 0 then
            self.canDash = true
        end
    end

-- Gravity (disabled during dash)
    if not self.onGround and not self.isDashing then
        self.vy = self.vy + GRAVITY * dt
    end

    -- Coyote time
    if self.onGround then
        self.coyoteTimer = COYOTE_TIME
    else
        self.coyoteTimer = self.coyoteTimer - dt
    end

    -- Ghost trail (only while dashing)
    if self.isDashing then
        self.ghostTimer = self.ghostTimer + dt
        if self.ghostTimer >= self.ghostInterval then
            self.ghostTimer = 0
            table.insert(self.ghosts, {
                x = self.x,
                y = self.y,
                alpha = 0.6,
                width = self.width,
                height = self.height
            })
        end
    end

    -- Fade and remove ghosts
    for i = #self.ghosts, 1, -1 do
        local ghost = self.ghosts[i]
        ghost.alpha = ghost.alpha - dt * 4
        if ghost.alpha <= 0 then
            table.remove(self.ghosts, i)
        end
    end

    -- Invincibility timer
    if self.isInvincible then
        self.invincibleTimer = self.invincibleTimer - dt
        if self.invincibleTimer <= 0 then
            self.isInvincible = false
        end
    end

    -- Move with bump collision
    local goalX = self.x + self.vx * dt
    local goalY = self.y + self.vy * dt

local actualX, actualY, cols, len = self.bumpWorld:move(self, goalX, goalY, function(item, other)
        if other.isEnemy then return "cross" end
        return "slide"
    end)

self.onGround = false
    for i = 1, len do
        local col = cols[i]
        if col.normal.y < 0 and not self.isDashing then
            self.onGround = true
            self.vy = 0
            self.canDash = true
        end
        if col.normal.y > 0 and not self.isDashing then
            self.vy = 0
        end
        if col.normal.x ~= 0 and not self.isDashing then
            self.vx = 0
        end
    end    

    self.x = actualX
    self.y = actualY
    self.bumpWorld:update(self, self.x, self.y)
end

function Player:jump()
    if self.coyoteTimer > 0 then
        self.vy = JUMP_FORCE
        self.coyoteTimer = 0
        self.onGround = false
    end
end

function Player:dash()
    if self.canDash and not self.isDashing then
        self.isDashing = true
        self.dashTimer = DASH_DURATION
        self.canDash = false
        print("Dashing, directionalDash:", self.directionalDash)

        if self.directionalDash then
            -- Read direction from held keys
            local dx = 0
            local dy = 0
            if love.keyboard.isDown("a") or love.keyboard.isDown("left") then dx = -1 end
            if love.keyboard.isDown("d") or love.keyboard.isDown("right") then dx = 1 end
            if love.keyboard.isDown("w") or love.keyboard.isDown("up") then dy = -1 end
            if love.keyboard.isDown("s") or love.keyboard.isDown("down") then dy = 1 end

            -- Default to facing direction if no key held
            if dx == 0 and dy == 0 then
                dx = self.facingRight and 1 or -1
            end

            -- Normalize diagonal so it isn't faster
            if dx ~= 0 and dy ~= 0 then
                local len = math.sqrt(dx * dx + dy * dy)
                dx = dx / len
                dy = dy / len
            end

            self.dashDirX = dx
            self.dashDirY = dy
            print("Dash direction:", self.dashDirX, self.dashDirY)
        else
            self.dashDirX = self.facingRight and 1 or -1
            self.dashDirY = 0
        end

        self.vy = 0
    end
end

function Player:takeDamage()
    if self.isInvincible or self.isDead then return end
    self.health = self.health - 1
    if self.health <= 0 then
        self.isDead = true
    else
        self.isInvincible = true
        self.invincibleTimer = self.invincibleDuration
    end
end

function Player:triggerHitStop(duration)
    self.hitStop = duration or 0.08
end

function Player:draw()
    self.animator:draw(self.x, self.y, self.facingRight)
    -- Draw ghost trail
    for _, ghost in ipairs(self.ghosts) do
        love.graphics.setColor(0.4, 0.7, 1.0, ghost.alpha)
        love.graphics.rectangle("fill", ghost.x, ghost.y, ghost.width, ghost.height)
    end

    -- Flicker when invincible
    local alpha = 1
    if self.isInvincible then
        alpha = (math.floor(love.timer.getTime() * 10) % 2 == 0) and 0.3 or 1
    end

    love.graphics.setColor(1, 1, 1, alpha)
    self.animator:draw(self.x, self.y, self.facingRight, self.frameW, self.frameH)
end

return Player