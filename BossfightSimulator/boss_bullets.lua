local bullets = {}


--load in bullets
function bullets.spawn(x, y, angle)
    local bullet = {
        x = x,
        y = y,
        angle = angle,
        speed = 500,
        radius = 5
    }
    table.insert(bullets, bullet)
end

--update bullet physics
function bullets.update(dt)
    for i = #bullets, 1, -1 do
        local bullet = bullets[i]
        bullet.x = bullet.x + math.cos(bullet.angle) * bullet.speed * dt
        bullet.y = bullet.y + math.sin(bullet.angle) * bullet.speed * dt

        -- Remove bullets that go off-screen
        if bullet.x < 0 or bullet.x > love.graphics.getWidth() or bullet.y < 0 or bullet.y > love.graphics.getHeight() then
            table.remove(bullets, i)
        end
    end
end

function bullets.draw()
    love.graphics.setColor(1, 0, 0) 
    for _, bullet in ipairs(bullets) do
        love.graphics.circle("fill", bullet.x, bullet.y, bullet.radius)
    end
end
return bullets