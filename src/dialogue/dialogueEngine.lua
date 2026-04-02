-- src/dialogue/dialogueEngine.lua

local DialogueEngine = {}
local Fonts = require("src/ui/fonts")
local TYPEWRITER_SPEED = 0.03
local BOX_PADDING = 20
local BOX_HEIGHT = 160
local BOX_Y_OFFSET = 40
local PORTRAIT_SIZE = 120

local active = false
local lines = {}
local currentLine = 0
local displayedText = ""
local charTimer = 0
local charIndex = 0
local onCompleteCallback = nil
local fullTextShown = false

-- Load portraits keyed by speaker name
local portraits = {}
local portraitPaths = {
    ["Elara"]  = "assets/sprites/elaraPortrait.png",
    ["Caelum"] = "assets/sprites/caelumPortrait.png",
}
for speaker, path in pairs(portraitPaths) do
    local ok, img = pcall(love.graphics.newImage, path)
    if ok then portraits[speaker] = img end
end

function DialogueEngine.start(dialogueLines, onComplete)
    active = true
    lines = dialogueLines
    currentLine = 1
    onCompleteCallback = onComplete
    DialogueEngine._loadLine(currentLine)
end

function DialogueEngine._loadLine(index)
    displayedText = ""
    charIndex = 0
    charTimer = 0
    fullTextShown = false
end

function DialogueEngine.update(dt)
    if not active then return end

    local line = lines[currentLine]
    if not line then return end

    local fullText = line.text

    if not fullTextShown then
        charTimer = charTimer + dt
        if charTimer >= TYPEWRITER_SPEED then
            charTimer = 0
            charIndex = charIndex + 1
            displayedText = string.sub(fullText, 1, charIndex)
            if charIndex >= #fullText then
                fullTextShown = true
            end
        end
    end
end

function DialogueEngine.draw()
    if not active then return end

    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()
    local boxX = BOX_PADDING
    local boxY = screenH - BOX_HEIGHT - BOX_Y_OFFSET
    local boxW = screenW - (BOX_PADDING * 2)

    -- Draw box background and border
    love.graphics.setColor(0.05, 0.05, 0.1, 0.92)
    love.graphics.rectangle("fill", boxX, boxY, boxW, BOX_HEIGHT, 8, 8)
    love.graphics.setColor(0.4, 0.6, 0.9, 0.8)
    love.graphics.rectangle("line", boxX, boxY, boxW, BOX_HEIGHT, 8, 8)

    local line = lines[currentLine]
    if not line then return end

    -- Portrait
    local portrait = portraits[line.speaker]
    local textX = boxX + BOX_PADDING
    if portrait then
        local pw = portrait:getWidth()
        local ph = portrait:getHeight()
        local scale = PORTRAIT_SIZE / math.max(pw, ph)
        local portraitX = boxX + BOX_PADDING
        local portraitY = boxY + (BOX_HEIGHT - PORTRAIT_SIZE) / 2
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.draw(portrait, portraitX, portraitY, 0, scale, scale)
        -- Divider line between portrait and text
        love.graphics.setColor(0.4, 0.6, 0.9, 0.4)
        local divX = portraitX + PORTRAIT_SIZE + BOX_PADDING
        love.graphics.line(divX, boxY + 16, divX, boxY + BOX_HEIGHT - 16)
        textX = divX + BOX_PADDING
    end

    -- Use echo font for echo logs, dialogue font for everything else
    local textFont = (line.speaker == "ECHO 01") and Fonts.echo or Fonts.dialogue
    local speakerFont = (line.speaker == "ECHO 01") and Fonts.echo or Fonts.speaker
    local textW = boxX + boxW - textX - BOX_PADDING

    love.graphics.setFont(speakerFont)
    love.graphics.setColor(0.5, 0.8, 1.0, 1)
    love.graphics.print(line.speaker, textX, boxY + BOX_PADDING)

    love.graphics.setFont(textFont)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf(displayedText, textX, boxY + BOX_PADDING + 30, textW, "left")

    if fullTextShown then
        love.graphics.setFont(Fonts.small)
        love.graphics.setColor(0.5, 0.8, 1.0, 0.7)
        love.graphics.print("[ Press Space ]", boxX + boxW - 160, boxY + BOX_HEIGHT - 35)
    end
end

function DialogueEngine.advance()
    if not active then return end

    if not fullTextShown then
        displayedText = lines[currentLine].text
        charIndex = #lines[currentLine].text
        fullTextShown = true
        return
    end

    currentLine = currentLine + 1
    if currentLine > #lines then
        active = false
        if onCompleteCallback then
            onCompleteCallback()
        end
    else
        DialogueEngine._loadLine(currentLine)
    end
end

function DialogueEngine.isActive()
    return active
end

return DialogueEngine
