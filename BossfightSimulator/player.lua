--initialize variables
local player = {}
local utils = require("utils")
local health = require("player_health")
local shake = require("shake")
player.shootSounds = {
    love.audio.newSource("sounds/laserShoot1.wav", "static"),
    love.audio.newSource("sounds/laserShoot2.wav", "static"),
    love.audio.newSource("sounds/laserShoot3.wav", "static"),
    love.audio.newSource("sounds/laserShoot4.wav", "static")
}
player.hurtSounds = {
    love.audio.newSource("sounds/hitHurt1.wav", "static"),
    love.audio.newSource("sounds/hitHurt2.wav", "static"),
    love.audio.newSource("sounds/hitHurt3.wav", "static")
}
player.bodySprite = love.graphics.newImage("sprites/player/player_normal.png")
player.hurtSprite = love.graphics.newImage("sprites/player/player_hit.png")
player.eyesSprite = love.graphics.newImage("sprites/player/player_eyes.png")
player.eyesClosedSprite = love.graphics.newImage("sprites/player/player_eyes_closed.png")
player.eyesHurt = love.graphics.newImage("sprites/player/player_eyes_hurt.png")
player.slashSprites = {
    love.graphics.newImage("sprites/player/player_slash_1.png"),
    love.graphics.newImage("sprites/player/player_slash_2.png"),
    love.graphics.newImage("sprites/player/player_slash_3.png"),
    love.graphics.newImage("sprites/player/player_slash_4.png"),
    love.graphics.newImage("sprites/player/player_slash_5.png")
}
function player.load()
    player.x = 600
    player.y = 300
    player.speedX = 0
    player.speedY = 0
    player.friction = 0.85
    player.scale = 0.8
    player.angle = 0
    player.eyeX = 0
    player.eyeY = 0
    player.isBlinking = false
    player.blinkTimer = 3
    player.currentEyes = player.eyesSprite
    player.shotTimer = 1
    player.isSlashing = false
    player.currentSprite = player.bodySprite
    player.dizzyTimer = 0
    player.hp = 5
    player.maxHp = 5
end

function player.update(dt, boss)
    local moveX = 0
    local moveY = 0

    --movement script
    if player.dizzyTimer <= 0 then 
        if love.keyboard.isDown("d", "right") then
            moveX = moveX + 1
        end
        if love.keyboard.isDown("a", "left") then
            moveX = moveX - 1
        end
        if love.keyboard.isDown("s", "down") then
            moveY = moveY + 1
        end
        if love.keyboard.isDown("w", "up") then
            moveY = moveY - 1
        end
    end
    --mouse calculation and angles
    local mouseX, mouseY = love.mouse.getPosition()
    local dx = mouseX - player.x
    local dy = mouseY - player.y
    player.angle = math.atan2(dy, dx)


    --eye movement and blinking calculation
    local distance = math.sqrt(dx * dx + dy * dy)
    local maxMove = 3
    local shift = math.min(distance * 0.05, maxMove)
    player.eyeX = math.cos(player.angle) * shift
    player.eyeY = math.sin(player.angle) * shift
    local frameScale = dt * 60
    player.blinkTimer = player.blinkTimer - dt
    if player.blinkTimer <= 0 then
        if player.isBlinking then
            --open eyes for 1-5 sec
            player.isBlinking = false
            player.currentEyes = player.eyesSprite
            player.blinkTimer = love.math.random(1, 5)
        else
            --close for 0.15 sec.
            player.isBlinking = true
            player.currentEyes = player.eyesClosedSprite
            player.blinkTimer = 0.15
        end
    end

    if player.dizzyTimer > 0 then
        player.friction = 0.92
        player.currentEyes = player.eyesHurt
        player.currentSprite = player.hurtSprite
    else 
        player.friction = 0.85
        if not player.isSlashing then
            player.currentSprite = player.bodySprite
        end
        if not player.isBlinking then
            player.currentEyes = player.eyesSprite
        else
            player.currentEyes = player.eyesClosedSprite
        end
    end
    --friction and acceleration calculations
    player.speedX = (player.speedX + moveX * frameScale) * (player.friction ^ frameScale)
    player.speedY = (player.speedY + moveY * frameScale) * (player.friction ^ frameScale)
    player.x = player.x + player.speedX * frameScale
    player.y = player.y + player.speedY * frameScale

    --facing
    if mouseX - player.x > 0 then
        player.facing = 1
    else
        player.facing = -1
    end

    --slashing 
    player.shotTimer = math.max(0, player.shotTimer - dt)
    if (love.mouse.isDown(1) and player.shotTimer <= 0) then
        player.isSlashing = true
        player.hasHit = false
        player.slashIndex = 1
        player.slashFrameTimer = 0.05
        player.currentSprite = player.slashSprites[1]
        player.shotTimer = 1
        if player.facing == 1 then
            player.speedX = player.speedX + 7
        else
            player.speedX = player.speedX - 7
        end
        local soundIndex = love.math.random(1, 4)
        player.shootSounds[soundIndex]:clone():play()
    end
    --if slashing do aninmation
    if player.isSlashing then
    player.slashFrameTimer = player.slashFrameTimer - dt
        if player.slashFrameTimer <= 0 then
            player.slashIndex = player.slashIndex + 1

            if player.slashIndex <= #player.slashSprites then
                player.currentSprite = player.slashSprites[player.slashIndex]
                player.slashFrameTimer = 0.075
            else
                player.isSlashing = false
                player.currentSprite = player.bodySprite
            end
        end
    end

    if utils.isCloseEnough(player.x, player.y, boss.x, boss.y, 40) and not player.isSlashing or utils.playerBulletCollision(player.x, player.y) then
        if player.dizzyTimer <= 0 then
            player.isClose = true
            local awayAngle = math.atan2(player.y - boss.y, player.x - boss.x)
            local knockbackForce = 15
            health.lose()
            shake.shake(0.2, 5)
            local soundIndex = love.math.random(1, 3)
            player.hurtSounds[soundIndex]:clone():play()
            player.hp = player.hp - 1
            player.speedX = player.speedX + math.cos(awayAngle) * knockbackForce
            player.speedY = player.speedY + math.sin(awayAngle) * knockbackForce
            player.dizzyTimer = 0.5
        end
    elseif player.dizzyTimer > 0 then
        player.dizzyTimer = player.dizzyTimer - dt
    else
        player.isClose = false
    end

    --keep player within window boundaries
    local halfWidth = (player.bodySprite:getWidth() * player.scale) / 2
    local halfHeight = (player.bodySprite:getHeight() * player.scale) / 2
    player.x = utils.clamp(player.x, halfWidth, love.graphics.getWidth() - halfWidth)
    player.y = utils.clamp(player.y, halfHeight, love.graphics.getHeight() - halfHeight)
end

function player.draw()
    --keep center for rotation and scaling
    if player.isSlashing == true then 
        CENTERX = player.currentSprite:getWidth() * 0.75
        CENTERY = player.currentSprite:getHeight() / 2
        scaleX = player.scale * (-player.facing)
    else
        CENTERX = player.currentSprite:getWidth() / 2
        CENTERY = player.currentSprite:getHeight() / 2
        scaleX = player.scale * player.facing
    end
    
    local eyecenterX = player.eyesSprite:getWidth() / 2
    local eyecenterY = player.eyesSprite:getHeight() / 2
    local eyesScaleX = 1
    if player.isClose == true then
        love.graphics.setColor(1, 0, 0)
    else
        love.graphics.setColor(1, 1, 1)
    end

    --draw body
    love.graphics.draw(player.currentSprite, player.x, player.y, 0, scaleX, player.scale, CENTERX, CENTERY)

    --draw eyes
    love.graphics.draw(player.currentEyes, player.x + player.eyeX, player.y + player.eyeY, 0, player.scale * player.facing, player.scale, eyecenterX, eyecenterY)
end

--return all player stats
return player