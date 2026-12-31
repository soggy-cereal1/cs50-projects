local player = require("player")
local bullets = require("boss_bullets")
local boss = require("boss")
local health = require("player_health")
local shake = require("shake")

--AI was used to help clean original menu and gamestate logic, as it was confusing before.
local main = {}

local gameState = "menu"


local function startGame()
    player.load()
    boss.load()
    health.load()
    gameState = "playing"
end

function love.load()
    main.menuSprites = {
        love.graphics.newImage("sprites/main_menu.png"),
        love.graphics.newImage("sprites/main_menu2.png")
    }
    main.startSprites = {}
    main.changeTimer = 0.5
    main.currentMenuSpriteIndex = 1
end


function love.keypressed(key)
    if key == "space" and gameState == "menu" then
        startGame()
    end
end

function love.update(dt)
    if gameState == "playing" then
        player.update(dt, boss)
        boss.update(dt)
        bullets.update(dt)
        health.update(dt)
        shake.update(dt)


        if player.hp <= 0 or boss.dead then
            gameState = "menu"
        end
    end
    if gameState == "menu" then
        if main.changeTimer > 0 then
            main.changeTimer = main.changeTimer - dt
        end
        if main.changeTimer <= 0 then
            main.currentMenuSpriteIndex = (main.currentMenuSpriteIndex % #main.menuSprites) + 1
            main.changeTimer = 0.5
        end
    end
end

function love.draw()
    local sprite = main.menuSprites[main.currentMenuSpriteIndex]
    love.graphics.clear(0.85, 0.85, 0.85)
    love.graphics.setColor(1, 1, 1)
    local centerX = sprite:getWidth() / 2
    local centerY = sprite:getHeight() / 2
    if gameState == "menu" then
        love.graphics.draw(sprite, 400, 300, 0, 1, 1, centerX, centerY)
    elseif gameState == "playing" then
        health.draw()
        bullets.draw()
        player.draw()
        boss.draw()
    end
end
