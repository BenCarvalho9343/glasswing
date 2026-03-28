-- src/entities/enemy.lua

local Enemy = {}
Enemy.__index = Enemy

local PATROL_SPEED = 60
local CHASE_SPEED = 140
local DASH_SPEED = 500
local GRAVITY = 1800
local DETECT_RANGE = 250
local DASH_RANGE = 120
local DASH_COOLDOWN = 2.5
local DASH_DURATION = 0.25

function Enemy.new(x, y, tiles)
    local self = setmetatable({}, Enemy)

    self.x = x
    self.y = y
    self.width = 28
    self.height = 36
    self.vx = PATROL_SPEED
    self.vy = 0
    self.onGround = false
    self.alive = true
    self.isEnemy = true
    self.tiles = tiles

    -- AI state machine
    self.state = "patrol"   -- patrol, chase, dash, cooldown
    self.facingRight = true

    -- Dash
    self.dashTimer = 0
    self.dashCooldownTimer = 0
    self.dashWindupTimer = 0  -- brief pause before dashing
    self.isWindingUp = false

    -- Patrol
    self.patrolTimer = 0
    self.patrolDuration = 2

    -- Drop
    self.dropsShard = true

    return self
end

local function tileOverlap(ex, ey, ew, eh, tile)
    return ex < tile.x + tile.w and
           ex + ew > tile.x and
           ey < tile.y + tile.h and
           ey + eh > tile.y
end

local function distanceTo(self, px, py)
    local dx = (self.x + self.width / 2) - (px)
    local dy = (self.y + self.height / 2) - (py)
    return math.sqrt(dx * dx + dy * dy)
end

function Enemy:update(dt, playerX, playerY)
    if not self.alive then return end

    local dist = distanceTo(self, playerX + 10, playerY + 18)
    local dirToPlayer = (playerX > self.x) and 1 or -1

    -- Gravity
    if not self.onGround then
        self.vy = self.vy + GRAVITY * dt
    end

    -- AI state machine
    if self.state == "patrol" then
        self.vx = self.facingRight and PATROL_SPEED or -PATROL_SPEED

        -- Detect player
        if dist < DETECT_RANGE then
            self.state = "chase"
        end

        -- Patrol timer turn around
        self.patrolTimer = self.patrolTimer + dt
        if self.patrolTimer >= self.patrolDuration then
            self.facingRight = not self.facingRight
            self.patrolTimer = 0
        end

    elseif self.state == "chase" then
        -- Chase player
        self.vx = dirToPlayer * CHASE_SPEED
        self.facingRight = dirToPlayer == 1

        -- Lose player if too far
        if dist > DETECT_RANGE * 1.5 then
            self.state = "patrol"
        end

        -- Dash if close enough and cooled down
        if dist < DASH_RANGE and self.dashCooldownTimer <= 0 then
            self.state = "windup"
            self.dashWindupTimer = 0.4
            self.vx = 0
        end

    elseif self.state == "windup" then
        -- Brief pause before dashing - telegraphs the attack
        self.vx = 0
        self.dashWindupTimer = self.dashWindupTimer - dt
        if self.dashWindupTimer <= 0 then
            self.state = "dash"
            self.dashTimer = DASH_DURATION
            self.dashDirX = dirToPlayer
        end

    elseif self.state == "dash" then
        -- Charge at player
        self.vx = self.dashDirX * DASH_SPEED
        self.vy = 0
        self.dashTimer = self.dashTimer - dt
        if self.dashTimer <= 0 then
            self.state = "cooldown"
            self.dashCooldownTimer = DASH_COOLDOWN
            self.vx = 0
        end

    elseif self.state == "cooldown" then
        -- Recover after dash
        self.vx = 0
        self.dashCooldownTimer = self.dashCooldownTimer - dt
        if self.dashCooldownTimer <= 0 then
            self.state = "chase"
        end
    end

    -- Move horizontally and resolve tile collision
    self.x = self.x + self.vx * dt
    for _, tile in ipairs(self.tiles) do
        if tileOverlap(self.x, self.y, self.width, self.height, tile) then
            if self.vx > 0 then
                self.x = tile.x - self.width
            else
                self.x = tile.x + tile.w
            end
            if self.state == "patrol" then
                self.facingRight = not self.facingRight
            end
            self.vx = 0
        end
    end

    -- Move vertically and resolve tile collision
    self.y = self.y + self.vy * dt
    self.onGround = false
    for _, tile in ipairs(self.tiles) do
        if tileOverlap(self.x, self.y, self.width, self.height, tile) then
            if self.vy > 0 then
                self.y = tile.y - self.height
                self.onGround = true
            else
                self.y = tile.y + tile.h
            end
            self.vy = 0
        end
    end
end

function Enemy:die()
    self.alive = false
end

function Enemy:draw()
    if not self.alive then return end

    -- Colour shifts based on state
    if self.state == "windup" then
        -- Flash red during windup to telegraph
        local flash = math.floor(love.timer.getTime() * 12) % 2 == 0
        love.graphics.setColor(flash and 1 or 0.8, 0.1, 0.1)
    elseif self.state == "dash" then
        love.graphics.setColor(1, 0.2, 0.2)
    else
        love.graphics.setColor(0.8, 0.15, 0.15)
    end

    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(0.5, 0.05, 0.05)
    love.graphics.rectangle("line", self.x, self.y, self.width, self.height)

    -- Eye
    love.graphics.setColor(1, 1, 1)
    local eyeX = self.facingRight and (self.x + self.width - 8) or (self.x + 4)
    love.graphics.rectangle("fill", eyeX, self.y + 8, 5, 5)

    -- Windup indicator bar above enemy
    if self.state == "windup" then
        local pct = 1 - (self.dashWindupTimer / 0.4)
        love.graphics.setColor(1, 0.3, 0.3, 0.8)
        love.graphics.rectangle("fill", self.x, self.y - 10, self.width * pct, 4)
        love.graphics.setColor(0.5, 0.1, 0.1, 0.8)
        love.graphics.rectangle("line", self.x, self.y - 10, self.width, 4)
    end
end

return Enemy