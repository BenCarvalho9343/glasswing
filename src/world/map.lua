-- src/world/map.lua

local sti = require("sti")
local bump = require("libs/bump")

local Map = {}
Map.__index = Map

-- Image filenames for each tileset, matched by tileset name
local TILESET_IMAGES = {
    ["tiles"]        = "assets/sprites/tiles.png",
    ["tiles_gilded"] = "assets/sprites/tiles_gilded.png",
}

function Map.new(mapPath)
    local self = setmetatable({}, Map)

    self.world = bump.newWorld(32)
    self.map = sti(mapPath)
    self.tiles = {}

    local offsetY = love.graphics.getHeight() - (self.map.height * self.map.tileheight)
    self.offsetY = offsetY

    local tileW = self.map.tilewidth
    local tileH = self.map.tileheight

    -- Build quad table keyed by GID, one entry per tileset
    self.quads  = {}   -- gid -> quad
    self.images = {}   -- gid -> image

    for _, tsDef in ipairs(self.map.tilesets) do
        local imgPath = TILESET_IMAGES[tsDef.name]
        if not imgPath then
            print("WARNING: no image mapped for tileset:", tsDef.name)
        else
            local img = love.graphics.newImage(imgPath)
            img:setFilter("nearest", "nearest")
            local tsW  = img:getWidth()
            local tsH  = img:getHeight()
            local cols = math.floor(tsW / tileW)
            local rows = math.floor(tsH / tileH)
            for i = 0, cols * rows - 1 do
                local gid = tsDef.firstgid + i
                local qx  = (i % cols) * tileW
                local qy  = math.floor(i / cols) * tileH
                self.quads[gid]  = love.graphics.newQuad(qx, qy, tileW, tileH, tsW, tsH)
                self.images[gid] = img
            end
        end
    end

    if self.map.layers["platforms"] then
        local layer = self.map.layers["platforms"]
        for y = 1, self.map.height do
            for x = 1, self.map.width do
                local rawTile = layer.data[y][x]
                local gid
                if type(rawTile) == "number" then
                    gid = rawTile
                elseif type(rawTile) == "table" then
                    gid = rawTile.gid
                end

                if gid and gid > 0 then
                    local tileX = (x - 1) * tileW
                    local tileY = (y - 1) * tileH + offsetY
                    local rect = {
                        x = tileX,
                        y = tileY,
                        w = tileW,
                        h = tileH,
                        isTile = true,
                        gid = gid,
                    }
                    self.world:add(rect, tileX, tileY, tileW, tileH)
                    table.insert(self.tiles, rect)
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
        local q   = self.quads[tile.gid]
        local img = self.images[tile.gid]
        if q and img then
            love.graphics.setColor(1, 1, 1)
            love.graphics.draw(img, q, tile.x, tile.y)
        else
            love.graphics.setColor(0.15, 0.2, 0.3)
            love.graphics.rectangle("fill", tile.x, tile.y, tile.w, tile.h)
        end
    end
end

return Map
