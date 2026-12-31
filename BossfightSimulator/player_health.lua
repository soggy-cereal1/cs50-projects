
local health = {}


--load hearts table
function health.load()
    heartlist = {}
    health.breakSprites = {
        love.graphics.newImage("sprites/health/player_heart_2.png"),
        love.graphics.newImage("sprites/health/player_heart_4.png"),
        love.graphics.newImage("sprites/health/player_heart_5.png"),
        love.graphics.newImage("sprites/health/player_heart_6.png")
    }
    health.full = love.graphics.newImage("sprites/health/player_heart_1.png")
    health.broken = love.graphics.newImage("sprites/health/player_heart_7.png")
    health.x = 10
    health.y = love.graphics.getHeight() - health.full:getHeight() - 10
    health.max = 5
    for i = 1, health.max do
        table.insert(heartlist, {
            state = "full",
            frame = 1,
            timer = 0
        })
    end
end

function health.update(dt)
    for i, heart in ipairs(heartlist) do
        if heart.state == "full" then
            heart.sprite = heart.full
        end
        if heart.state == "breaking" then
            heart.timer = heart.timer - dt
            if heart.timer <= 0 then
                if heart.frame > #health.breakSprites then
                    heart.state = "broken"
                else
                    heart.sprite = health.breakSprites[heart.frame]
                    heart.frame = heart.frame + 1
                    heart.timer = 0.09             
                end
            end
        if heart.state == "broken" then
            heart.sprite = health.broken
        end
    end
    end
end

function health.lose(amount)
    amount = amount or 1
    for hit = 1, amount do
        for i = #heartlist, 1, -1 do
            if heartlist[i].state == "full" then
                heartlist[i].state = "breaking"
                heartlist[i].frame = 1
                heartlist[i].timer = 0.09
                break
            end
        end
    end
end

function health.draw()
    love.graphics.setColor(1, 1, 1)
    local spacing = health.full:getWidth() + 6
    for i, heart in ipairs(heartlist) do
        local drawX = health.x + (i - 1) * spacing
        local sprite = heart.sprite or health.full
        love.graphics.draw(sprite, drawX, health.y)
    end
end

return health