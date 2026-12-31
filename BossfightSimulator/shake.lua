local shake = {}
shake.duration = 0
shake.magnitude = 0
shake.origX, shake.origY = 0, 0


function shake.shake(duration, magnitude)
    if shake.duration <= 0 then
        shake.origX, shake.origY = love.window.getPosition()
    end
    shake.duration = duration
    shake.magnitude = magnitude
    
end

function shake.update(dt)
    if shake.duration > 0 then
        shake.duration = shake.duration - dt
    
        if shake.duration <= 0 then
            love.window.setPosition(shake.origX, shake.origY)
        else
            local dx = love.math.random(-shake.magnitude, shake.magnitude)
            local dy = love.math.random(-shake.magnitude, shake.magnitude)
            love.window.setPosition(shake.origX + dx, shake.origY + dy)
        end
    end
end

return shake