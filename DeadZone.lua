

-- Probe a rectangular tap area using the global _IMUI.lastTapLocation path.
-- This does NOT use Sensor at all.
function imuiTapProbe(tag, x, y, w, h)
    _IMUI.handleButtonTouch(x, y, w, h, function()
        local tl = _IMUI.lastTapLocation
        if tl then
            print("PROBE", tag, "tap at", tl.x, tl.y)
        else
            print("PROBE", tag, "tap (no lastTapLocation?)")
        end
    end)
    --print("end of imuiTapProbe firing------------")
end

function deadZone()
    pushStyle()
    rectMode(CENTER)
    fontSize(20)
    fill(81, 236, 67, 75)
    -- Centre control: should work perfectly, both BUTTON + PROBE.
    button("C", WIDTH/2, HEIGHT/2, 80, 80, function()
        print("BUTTON C fired")
    end)
    imuiTapProbe("C", WIDTH/2, HEIGHT/2, 80, 80)
    
    -- LEFT EDGE
    button("L", 10, HEIGHT/2, 40, HEIGHT, function()
        print("BUTTON L fired")
    end)
    imuiTapProbe("L", 10, HEIGHT/2, 40, HEIGHT)
    
    -- RIGHT EDGE
    button("R", WIDTH-10, HEIGHT/2, 40, HEIGHT, function()
        print("BUTTON R fired")
    end)
    imuiTapProbe("R", WIDTH-10, HEIGHT/2, 40, HEIGHT)
    
    -- BOTTOM EDGE
    button("B", WIDTH/2, 10, WIDTH, 40, function()
        print("BUTTON B fired")
    end)
    imuiTapProbe("B", WIDTH/2, 10, WIDTH, 40)
    
    -- TOP EDGE
    button("T", WIDTH/2, HEIGHT-10, WIDTH, 40, function()
        print("BUTTON T fired")
    end)
    imuiTapProbe("T", WIDTH/2, HEIGHT-10, WIDTH, 40)
    
    popStyle()
end

function Sensor.tapUpdateX(event, sensor, t)
    if t.state == BEGAN then
        local inside = sensor:inbox(t)
        local alreadyDown = sensor.touches[t.id] == true
        
        print(
        "TAPDBG BEGAN",
        inside and "IN" or "OUT",
        alreadyDown and "(already down)" or "",
        "id", t.id, "at", t.x, t.y
        )
        
        -- Only initialize once per id while it’s down, and only if inside
        if inside and not alreadyDown then
            sensor.touches[t.id] = true
            event.totalMove = 0
            event.t0 = ElapsedTime
        end
        
    elseif t.state == MOVING and sensor.touches[t.id] then
        event.totalMove = (event.totalMove or 0)
        + abs(t.deltaX) + abs(t.deltaY)
        
    elseif t.state == ENDED then
        if not sensor.touches[t.id] then
            print("TAPDBG ENDED but NO BEGAN for this id",
            t.id, t.x, t.y)
        end
        
        if sensor.touches[t.id] then
            sensor.touches[t.id] = nil
            local duration = ElapsedTime - (event.t0 or 0)
            local movement = event.totalMove or 9999
            
            if duration < 0.5 and movement < 20 then
                event.touch = t
                event:callback()
            end
        end
    end
end