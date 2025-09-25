-- In your ImmediateUI tab––replace the Sensor version with this:

-- state table
_IMUI.checkboxState = _IMUI.checkboxState or {}

-- checkbox(name, x, y, size, initial, callback)
function checkbox(boxName, x, y, size, initial, callback)
    size = size or 24
    
    -- init
    if _IMUI.checkboxState[boxName] == nil then
        _IMUI.checkboxState[boxName] = initial and true or false
    end
    local checked = _IMUI.checkboxState[boxName]
    
    -- draw and handle tap via button()
    -- use a zero-radius rounded rectangle
    button("r", x, y, size, size, function()
        checked = not checked
        _IMUI.checkboxState[boxName] = checked
        if callback then callback(checked) end
    end, 8)
    
    -- overlay check-mark when checked
    -- draw a proper ✓ when checked
    if checked then
        pushStyle()
        strokeWidth(size*0.2)
        local s2 = size * 0.3
        -- down-stroke from left
        line(x - s2,           y, 
        x - s2 * 0.2,     y - s2)
        -- up-stroke to right
        line(x - s2 * 0.2,     y - s2, 
        x + s2,           y + s2)
        popStyle()
    end
    
    return checked
end

function immediateUI(touch)
    -- Record an initial touch‐down location.
    if touch.state == BEGAN then
        _IMUI.lastTouchDownLocation = vec2(touch.x, touch.y)
    end
    -- Record a touch‐up location.
    if touch.state == ENDED then
        _IMUI.lastTouchUpLocation = vec2(touch.x, touch.y)
        -- and lastTapLocation for onTap logic
        _IMUI.lastTapLocation = vec2(touch.x, touch.y)
    end
    
    -- Translate into localTouch (no offsets needed)
    _IMUI.localTouch = {
        x      = touch.x,
        y      = touch.y,
        id     = touch.id,
        state  = touch.state,
        deltaX = touch.deltaX,
        deltaY = touch.deltaY
    }
end

_IMUI.dispatchTouchTo = function(sensor)
    if not _IMUI.localTouch then return end
    -- pick up the raw/synthetic touch
    local t = _IMUI.localTouch
    
    -- if we’re inside a panel, shift into its local coords
    if _IMUI.currentContainerXY then
        t = {
            x      = t.x - _IMUI.currentContainerXY.x,
            y      = t.y - _IMUI.currentContainerXY.y,
            id     = t.id,
            state  = t.state,
            deltaX = t.deltaX,
            deltaY = t.deltaY
        }
    end
    
    sensor:touched(t)
end

function uiPanel(cx, cy, w, h, drawFn)
    -- draw the panel background
    pushStyle()
    rectMode(CENTER)
    roundedRectangle{
        x       = cx, y       = cy,
        w       = w, h       = h,
        corners = 15, radius  = 12
    }
    popStyle()
    
    -- remember the offset for hit-testing
    _IMUI.currentContainerXY = vec2(cx - w/2, cy - h/2)
    
    pushMatrix()
    translate(_IMUI.currentContainerXY.x, _IMUI.currentContainerXY.y)
    
    -- draw whatever widgets you need
    drawFn()
    
    popMatrix()
    
    -- turn gating/off and clear offset
    _IMUI.currentContainerXY = nil
end

function uiPanel(cx, cy, w, h, drawFn)
    -- draw the panel background (same as before)
    pushStyle()
    rectMode(CENTER)
    roundedRectangle{ x=cx, y=cy, w=w, h=h, corners=15, radius=12 }
    popStyle()
    
    -- store the current container spec (offset + size)
    _IMUI.currentContainerSpecs = {
        offset = vec2(cx - w/2, cy - h/2),
        w      = w,
        h      = h
    }
    
    -- draw children in local space
    pushMatrix()
    translate(_IMUI.currentContainerSpecs.offset.x,
    _IMUI.currentContainerSpecs.offset.y)
    drawFn()
    popMatrix()
    
    -- clear
    _IMUI.currentContainerSpecs = nil
end

_IMUI.dispatchTouchTo = function(sensor)
    if not _IMUI.localTouch then return end
    local raw = _IMUI.localTouch
    local spec = _IMUI.currentContainerSpecs
    
    -- 1) If we have a panel spec, gate by its global bounds:
    if spec then
        local ox, oy = spec.offset.x, spec.offset.y
        if raw.x < ox or raw.x > ox + spec.w
        or raw.y < oy or raw.y > oy + spec.h then
            return
        end
    end
    
    -- 2) Offset into local coords (if spec exists)
    local t = raw
    if spec then
        t = {
            x      = raw.x - spec.offset.x,
            y      = raw.y - spec.offset.y,
            id     = raw.id,
            state  = raw.state,
            deltaX = raw.deltaX,
            deltaY = raw.deltaY
        }
    end
    
    -- 3) Deliver to the sensor
    sensor:touched(t)
end

-- In your ImmediateUI tab, replace your old checkbox() with this:

_IMUI.checkboxState = _IMUI.checkboxState or {}

-- checkbox(name, x, y, size, initial, callback)
function checkbox(name, x, y, size, initial, callback)
    assert(name, "checkbox: name is required")
    size = size or 24
    cornerRadius = size * 0.3
    
    -- derive a unique key from the provided name
    local key = name
    
    -- initialize stored state if needed
    if _IMUI.checkboxState[key] == nil then
        _IMUI.checkboxState[key] = initial and true or false
    end
    local checked = _IMUI.checkboxState[key]
    
    -- draw the box via button(), passing our explicit key
    pushStyle()
    strokeWidth(2)
    button(
    "",      -- no label
    x, y,    -- center
    size,    -- w
    size,    -- h
    function()
        -- toggle and store
        checked = not checked
        _IMUI.checkboxState[key] = checked
        if callback then callback(checked) end
    end,
    { radius = cornerRadius, key = key }
    )
    popStyle()
    
    -- draw the check-mark if needed
    if checked then
        pushStyle()
        strokeWidth(size * 0.15)
        local s2 = size * 0.3
        line(x - s2,       y,          x - s2 * 0.2, y - s2)
        line(x - s2 * 0.2, y - s2,     x + s2,       y + s2)
        popStyle()
    end
    
    return checked
end