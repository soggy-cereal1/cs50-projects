local boss = {}
local player = require("player")
local utils = require("utils")
local bullets = require("boss_bullets")

boss.sprites = {
    love.graphics.newImage("sprites/boss_normal_1.png"),
    love.graphics.newImage("sprites/boss_normal_2.png"),
    love.graphics.newImage("sprites/boss_normal_3.png")
}
boss.lashSprites = {
    love.graphics.newImage("sprites/boss_lash_1.png"),
    love.graphics.newImage("sprites/boss_lash_2.png")
}

function boss.load()
    boss.currentSpriteIndex = 1
    boss.changeTimer = 0.075
    boss.destinationX = 400
    boss.destinationY = 300
    boss.x = 200
    boss.y = 300
    boss.angle = 0
    boss.dodgeTimer = 0
    boss.moveTimer = 2
    boss.flashTimer = 0.03
    boss.hp = 25000
    boss.maxHp = 25000
    boss.delayedHp = 25000
    boss.lashOutCharge = 0
    boss.attackTimer = 3.75
    boss.teleTimer = 0.5
    boss.changed = false
    boss.deathSound = love.audio.newSource("sounds/mama-mia-thats-a-spicy-meme.mp3", "static")
    boss.dying = false
    boss.dead = false
    boss.exploding = false
    boss.sound = true
    boss.explodeTimer = 2.0
    boss.timerSet = false
    boss.explodeSize = 50
    boss.explodeSoundF = love.audio.newSource("sounds/no-loud-explosion-at-all_VcBSvZ7.mp3", "static")
    boss.explodeSound = true
    boss.speakTimer = 1
end

--boss animation and updates
function boss.update(dt)

    if boss.hp <= 0 then
        boss.dying = true
        if boss.sound == true and boss.speakTimer <= 0 then
            boss.deathSound:clone():play()
            boss.sound = false
            boss.timerSet = true
        end
        if boss.timerSet == true then
            boss.explodeTimer = 2.7
            boss.timerSet = false
        end
        if boss.explodeTimer <= -1.35 then
            boss.dead = true
        end
        if boss.explodeTimer <= 0 then
            if boss.explodeSound then
                boss.explodeSoundF:clone():play()
                boss.explodeSound = false
            end
            boss.exploding = true
            boss.explodeSize = boss.explodeSize + 5
        end
        boss.explodeTimer = boss.explodeTimer - dt
        boss.speakTimer = boss.speakTimer - dt
    end
    if not boss.dying then
    if boss.lashOut then
        boss.currentSprites = boss.lashSprites
    else
        boss.currentSprites = boss.sprites
    end
    if boss.changeTimer > 0 then
        boss.changeTimer = boss.changeTimer - dt
    else
        boss.currentSpriteIndex = (boss.currentSpriteIndex % #boss.currentSprites) + 1
        boss.changeTimer = 0.075
    end

    if player.isSlashing then
        local bladeOffset = 45
        BLADEX = player.x + (bladeOffset * player.facing)
        BLADEY = player.y
    end
    if player.isSlashing and utils.isCloseEnough(BLADEX, BLADEY, boss.x, boss.y, 60) and not player.hasHit then
        player.hasHit = true
        boss.hp = boss.hp - 1000
        if boss.flashTimer <= 0 then
            boss.flashTimer = 0.08
        end
    end
    if boss.delayedHp > boss.hp then
        boss.delayedHp = boss.delayedHp + (boss.hp - boss.delayedHp) * 5 * dt

        if boss.delayedHp - boss.hp < 1 then
            boss.delayedHp = boss.hp
        end
    end
    if boss.flashTimer > 0 then
        boss.flashTimer = boss.flashTimer - dt
    end
    --movement
    local playerdx = player.x - boss.x
    local playerdy = player.y - boss.y

    if boss.dodgeTimer <= 0 and math.sqrt(playerdx * playerdx + playerdy * playerdy) < 175 then
        --AI used to help understand use of trig for calculating trajectory.
        local awayAngle = math.atan2(boss.y - player.y, boss.x - player.x)
        boss.destinationX = utils.clamp(boss.x + math.cos(awayAngle) * 150, 35, love.graphics.getWidth() - 35)
        boss.destinationY = utils.clamp(boss.y + math.sin(awayAngle) * 150, 35, love.graphics.getHeight() - 35)
        if boss.destinationX <= 35 or boss.destinationX >= love.graphics.getWidth() - 35 then
            boss.destinationX = love.math.random(300, 500)
            boss.lashOut = true
            boss.lashOutCharge = 0.5
        end
        if boss.destinationY <= 35 or boss.destinationY >= love.graphics.getHeight() - 35 then
            boss.destinationY = love.math.random(300, 500)
            boss.lashOut = true
            boss.lashOutCharge = 0.5
        end
        boss.dodgeTimer = 1.5
        boss.moveTimer = 2
    else
        boss.dodgeTimer = boss.dodgeTimer - dt
    end
    local dx = boss.destinationX - boss.x
    local dy = boss.destinationY - boss.y

    if math.sqrt(dx * dx + dy * dy) < 20 and boss.moveTimer <= 0 then
        if boss.moveTimer > 0 then
            boss.moveTimer = boss.moveTimer - dt
        else
            boss.destinationX = love.math.random(100, love.graphics.getWidth() - 100)
            boss.destinationY = love.math.random(100, love.graphics.getHeight() - 100)
            boss.moveTimer = 2
        end
    end

    if boss.lashOutCharge <= 0 then
        boss.lashOut = false
        boss.moveTimer = boss.moveTimer - dt
        boss.x = boss.x + dx * 2 * dt
        boss.y = boss.y + dy * 2 * dt

        boss.x = utils.clamp(boss.x, 35, love.graphics.getWidth() - 35)
        boss.y = utils.clamp(boss.y, 35, love.graphics.getHeight() - 35)
    else
        boss.lashOutCharge = boss.lashOutCharge - dt
    end

    --boss shotgun attack (AI assisted with logic)
    if boss.shot then
        boss.teleTimer = boss.teleTimer - dt
        if boss.teleTimer <= 0 then
            local spread = -45
            for _ = 1, 6 do
                local angle = math.atan2(player.y - boss.y, player.x - boss.x)
                bullets.spawn(boss.x, boss.y, angle + math.rad(spread))
                spread = spread + 15
            end
            boss.shot = false
            boss.attackTimer = 4.0
        end
    elseif boss.attackTimer <= 0 and not boss.lashOut then
        if love.math.random(1, 5) == 1 and not utils.isCloseEnough(player.x, player.y, boss.x, boss.y, 250) then
            boss.shot = true
            boss.teleTimer = 0.5
        end
    else
        boss.attackTimer = boss.attackTimer - dt
    end
end
end

function boss.draw()

    local sprite = boss.currentSprites[boss.currentSpriteIndex] or boss.currentSprites[1]
    if not boss.shot then
        love.graphics.setColor(1, 1, 1)
    else
        love.graphics.setColor(0, 1, 1)
    end
    if not boss.exploding then
        love.graphics.draw(sprite, boss.x, boss.y, 0, 1, 1, sprite:getWidth() / 2, sprite:getHeight() / 2)
    else
        love.graphics.setColor(1, 1, 1)
        love.graphics.circle("fill", boss.x, boss.y, boss.explodeSize)
    end
    if boss.flashTimer > 0 then
        love.graphics.setBlendMode("add")
        love.graphics.setColor(1, 1, 1)
        love.graphics.draw(sprite, boss.x, boss.y, 0, 1, 1, sprite:getWidth() / 2, sprite:getHeight() / 2)
        love.graphics.setBlendMode("alpha")
    end
    local screenW = love.graphics.getWidth()
    local barHeight = 28
    local hpPercent = math.max(0, boss.hp) / boss.maxHp
    local delayedPercent = math.max(0, boss.delayedHp) / boss.maxHp

    love.graphics.setColor(0.15, 0.15, 0.15)
    love.graphics.rectangle("fill", 0, 0, screenW, barHeight)

    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", 0, 0, screenW * delayedPercent, barHeight)
    if boss.flashTimer > 0 then
        love.graphics.setColor(1, 1, 1)
    else
        love.graphics.setColor(0.9, 0.15, 0.2)
    end
    love.graphics.rectangle("fill", 0, 0, screenW * hpPercent, barHeight)

    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("line", 0, 0, screenW, barHeight)
    love.graphics.printf("BOSS HP: " .. math.ceil(boss.hp) .. " / " .. boss.maxHp, 0, 6, screenW, "center")
end
return boss
