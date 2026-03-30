-- src/world/map.lua

local sti = require("sti")
local bump = require("libs/bump")

local Map = {}
Map.__index = Map
local tileSet = {}

function Map.new(mapPath)
    local self = setmetatable({}, Map)

    self.world = bump.newWorld(32)
    self.map = sti(mapPath)
    self.tiles = {}

    -- Calculate vertical offset so map fills the screen
    local offsetY = love.graphics.getHeight() - (self.map.height * self.map.tileheight)
    self.offsetY = offsetY

    if self.map.layers["platforms"] then
        local layer = self.map.layers["platforms"]
        for y = 1, self.map.height do
            for x = 1, self.map.width do
                local tile = layer.data[y][x]
                if tile and tile ~= 0 then
                    local tileX = (x - 1) * self.map.tilewidth
                    local tileY = (y - 1) * self.map.tileheight + offsetY
                    local rect = {
                        x = tileX,
                        y = tileY,
                        w = self.map.tilewidth,
                        h = self.map.tileheight,
                        isTile = true
                    }
                    
self.world:add(rect, tileX, tileY, self.map.tilewidth, self.map.tileheight)
                    tileSet[rect] = true                    table.insert(self.tiles, rect)
                end
            end
        end
    end

    -- Find player spawn point
    self.spawnX = 100
    self.spawnY = 100
    if self.map.layers["objects"] then
        for _, obj in pairs(self.map.layers["objects"].objects) do
            if obj.name == "playerSpawn" then
                self.spawnX = obj.x
                self.spawnY = obj.y + offsetY - 96
            end
        end
    end

    return self
end

function Map:draw()
    for _, tile in ipairs(self.tiles) do
        love.graphics.setColor(0.15, 0.2, 0.3)
        love.graphics.rectangle("fill", tile.x, tile.y, tile.w, tile.h)
        love.graphics.setColor(0.2, 0.28, 0.4)
        love.graphics.rectangle("line", tile.x, tile.y, tile.w, tile.h)
    end
end

return Map