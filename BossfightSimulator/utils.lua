local utils = {}
local bullets = require("boss_bullets")

utils.shakeDuration = 0
utils.shakeMagnitude = 0
utils.origX, utils.origY = 0, 0

function utils.clamp(value, min, max)
    return math.max(min, math.min(max, value))
end
function utils.isCloseEnough(playerX, playerY, bossX, bossY, threshold)  
    local dx = bossX - playerX
    local dy = bossY - playerY
    local distance = math.sqrt(dx * dx + dy * dy)
    return distance <= threshold
end
function utils.playerBulletCollision(playerX, playerY)
    for i = #bullets, 1, -1 do
        local bullet = bullets[i]
        if utils.isCloseEnough(playerX, playerY, bullet.x, bullet.y, 40) then
            table.remove(bullets, i)
            return true  
        end
    end
    return false
end
return utils


