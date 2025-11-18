-- colorWheel(name, x, y, radius, callback)
function colorWheel(name, x, y, radius, callback)
    assert(name, "colorWheel: name is required")
    
    local instanceKey = name
    
    -- 1) State table
    _IMUI.colorWheelState = _IMUI.colorWheelState or {}
    local state = _IMUI.colorWheelState[instanceKey]
    
    if not state then
        state = {
            h = 0, s = 100, b = 100,
            hueScale = radius * 0.35,
            sbScale  = radius * 0.25
        }
        _IMUI.colorWheelState[instanceKey] = state
        -- once per wheel: stash your GLSL code
        state.sh = shader([[
        uniform mat4 modelViewProjection;
        attribute vec4 position;
        varying highp vec2 vPos;
        void main() {
        vPos = position.xy;
        gl_Position = modelViewProjection * position;
        }
        ]],
        [[
        precision highp float;
        uniform vec2 reso;
        uniform float hue;
        varying highp vec2 vPos;
        
        vec3 hsb2rgb(vec3 c){
        vec4 K = vec4(1.0,2.0/3.0,1.0/3.0,3.0);
        vec3 p = abs(fract(c.xxx+K.xyz)*6.0 - K.www);
        return c.z * mix(K.xxx, clamp(p-K.xxx,0.0,1.0), c.y);
        }
        
        void main(){
            vec2 d = vPos / (reso * 0.5);
            if (length(d) > 1.0) discard;
            
            // expand circle -> full S/B square using sqrt(2)
            const float SQRT2 = 1.41421356237;
            vec2 uv = clamp(d * SQRT2, -1.0, 1.0);
            
            float s = uv.x * 0.5 + 0.5;
            float b = uv.y * 0.5 + 0.5;
            
            vec3 col = hsb2rgb(vec3(hue, s, b));
            gl_FragColor = vec4(col, 1.0);
        }
        ]])
        
    end
    
    -- ensure we have a ringSprite at the current radius
    if not state.ringSprite or state.ringRadius ~= radius then
        state.ringRadius = radius  
        state.ringSprite = buildRingSprite(state.ringRadius)
    end
    
    -- 2) Sensors (create per instance)
    _IMUI.colorWheelSensors = _IMUI.colorWheelSensors or {}
    if not _IMUI.colorWheelSensors[instanceKey] then
        local innerR = radius * (21/31)
        local discR  = radius * (17/31)
        
        state.activeControl = nil
        
        -- unified touch handler, verbatim from your widget version:
        local function cwTouched(t)
            local lp = vec2(t.x - x, t.y - y)
            local d  = lp:len()
            
            -- when the user first puts a finger down in either ring or disc, grab that ID
            -- choose control on first contact or first move
            if (t.state == BEGAN or t.state == MOVING) and not state.activeControl then
                if d >= innerR and d <= radius then
                    state.activeControl = "hue"
                elseif d <= discR then
                    state.activeControl = "sb"
                else
                    state.activeControl = nil
                end
                -- once we’ve claimed this touch for the wheel, block other widgets
                if state.activeControl then
                    _IMUI.activeColorWheelTouches[t.id] = true
                end
            end
            
            if state.activeControl and (t.state == BEGAN or t.state == MOVING) then
                if state.activeControl == "hue" then
                    state.h = (math.deg(math.atan(lp.y, lp.x)) + 360) % 360
                else
                    local rawX, rawY = lp.x, lp.y
                    local dist2 = rawX*rawX + rawY*rawY
                    if dist2 > discR*discR then
                        local len = math.sqrt(dist2)
                        rawX = rawX / len * discR
                        rawY = rawY / len * discR
                    end
                    local dx = rawX / discR
                    local dy = rawY / discR
                    local SQRT2 = math.sqrt(2)
                    
                    local ux = math.max(-1, math.min(1, dx * SQRT2))
                    local uy = math.max(-1, math.min(1, dy * SQRT2))
                    
                    state.s = (ux * 0.5 + 0.5) * 100
                    state.b = (uy * 0.5 + 0.5) * 100
                    end
                    end
                    
                    if t.state == ENDED then
                    state.activeControl = nil
                    end
                    
                    if callback then
                    callback(hsbToColor(state.h, state.s, state.b))
                    end
                    
                    -- once they lift, stop blocking
                    if t.state == ENDED or t.state == CANCELLED then
                    _IMUI.activeColorWheelTouches[t.id] = nil
                    end
                    end
                    
                    -- Hue ring sensor
                    local hueSensor = Sensor{
                        parent   = { x = x, y = y, w = radius, h = radius },
                        xywhMode = RADIUS
                    }      
                    -- SB disc sensor
                    local sbSensor = Sensor{
                        parent   = { x = x, y = y, w = discR, h = discR },
                        xywhMode = RADIUS
                    }      
                    
                    hueSensor:onDrag(function(ev) cwTouched(ev.touch) end)
                    sbSensor:onDrag(function(ev) cwTouched(ev.touch) end)
                    
                    _IMUI.colorWheelSensors[instanceKey] = { hue = hueSensor, sb = sbSensor }
                    end
                    
                    -- 3) Dispatch touches
                    local innerR = radius * (21/31)
                    local discR  = radius * (17/31)
                    
                    local hueSensor = _IMUI.colorWheelSensors[instanceKey].hue
                    hueSensor.parent.x, hueSensor.parent.y = x, y
                    hueSensor.parent.w, hueSensor.parent.h = radius, radius
                    --   hueSensor.parent._inContainer = _IMUI.inContainer == true
                    _IMUI.dispatchTouchTo(hueSensor)
                    
                    local sbSensor = _IMUI.colorWheelSensors[instanceKey].sb
                    sbSensor.parent.x, sbSensor.parent.y = x, y
                    sbSensor.parent.w, sbSensor.parent.h = discR, discR
                    --    sbSensor.parent._inContainer = _IMUI.inContainer == true
                    _IMUI.dispatchTouchTo(sbSensor)
                    
                    -- 4) Draw everything
                    pushMatrix()
                    pushStyle()
                    translate(x, y)
                    
                    -- Hue ring
                    noFill()
                    strokeWidth(radius / 25)
                    lineCapMode(SQUARE)
                    sprite(state.ringSprite, 0, 0)
                    
                    -- SB disc mesh + shader (cached)
                    local sides, area = 64, radius * (17/31)
                    
                    if not state.disc then
                    -- build and cache mesh
                    local verts = {}
                    for i = 1, sides do
                    local ang = math.rad(180 + 180/sides + 360/sides * (i-1))
                    table.insert(verts, vec2(0,0) * area)
                    table.insert(verts, vec2(-math.tan(math.pi/sides), -1):rotate(ang) * area)
                    table.insert(verts, vec2( math.tan(math.pi/sides), -1):rotate(ang) * area)
                    end
                    local discMesh = mesh()
                    discMesh.primitiveType = TRIANGLES
                    discMesh.vertices      = verts
                    state.disc = discMesh
                    end
                    
                    -- draw cached mesh
                    local discMesh = state.disc
                    local sh       = state.sh
                    sh.reso = vec2(area * 2.0, area * 2.0)
                    sh.hue  = (state.h % 360) / 360.0
                    discMesh.shader = sh
                    discMesh:draw()
                    
                    -- SELECTORS w/ grow-shrink via sensors
                    -- compute selector positions
                    local _r, _h, _s, _b = radius, state.h, state.s, state.b
                    local innerR = _r * (21/31)
                    local midR   = (_r + innerR) * 0.5
                    local a      = math.rad(_h)
                    local hx, hy = math.cos(a) * midR, math.sin(a) * midR
                    local circleStrokeW = _r * 0.039
                                    
                    local area = _r * (17/31)
                    local SQRT2 = math.sqrt(2)
                    
                    local ux = (_s/100 * 2 - 1)      -- [-1,1]
                    local uy = (_b/100 * 2 - 1)      -- [-1,1]
                    
                    -- inverse of shader mapping: d = uv / sqrt(2)
                    local dx = (ux / SQRT2) * area
                    local dy = (uy / SQRT2) * area
                    
                    local dlen = math.sqrt(dx*dx + dy*dy)
                    if dlen > area and dlen > 0 then
                        dx = dx / dlen * area
                        dy = dy / dlen * area
                end
                    
                    -- animated sizes
                    -- animated sizes (per-wheel)
                    state.hueScale = state.hueScale or (_r * 0.35)
                    state.sbScale  = state.sbScale  or (_r * 0.25)
                    
                    local SCALE_SPEED = 8.0
                    local sensors     = _IMUI.colorWheelSensors[instanceKey]
                    local hueSensor   = sensors.hue
                    local sbSensor    = sensors.sb
                    
                    -- which thumb is being dragged?
                    local isHueActive = false for _,_ in pairs(hueSensor.touches) do isHueActive = true break end
                    local isSBActive  = false for _,_ in pairs(sbSensor.touches)  do isSBActive  = true break end
                    isHueActive = isHueActive and not isSBActive
                    
                    local targetHue = isHueActive and (_r * 0.7) or (_r * 0.35)
                    local targetSB  = isSBActive  and (_r * 0.7) or (_r * 0.25)
                    
                    local f = math.min(SCALE_SPEED * DeltaTime, 1)
                    state.hueScale = state.hueScale + (targetHue - state.hueScale) * f
                    state.sbScale  = state.sbScale  + (targetSB  - state.sbScale ) * f
                    
                    -- then, when drawing the selectors, use:
                    local hueSize = state.hueScale
                    local sbSize  = state.sbScale
                    
                    -- draw hue thumb + shadow
                    fill(0,128);    noStroke()
                    ellipse(hx + _r*0.02, hy - _r*0.02, hueSize)
                    fill(hsbToColor(_h,100,100)); stroke(255); strokeWidth(circleStrokeW)
                    ellipse(hx, hy, hueSize)
                    
                    -- draw SB thumb + shadow
                    fill(0,128);    noStroke()
                    ellipse(dx + _r*0.015, dy - _r*0.015, sbSize)
                    fill(hsbToColor(_h,_s,_b));   stroke(255); strokeWidth(circleStrokeW)
                    ellipse(dx, dy, sbSize)
                    
                    popStyle()
                    popMatrix()
                    end
                    
                    function getColorWheel(name)
                    _IMUI.colorWheelState = _IMUI.colorWheelState or {}
                    return _IMUI.colorWheelState[name]
                    end
                    
                    -- Sync the wheel’s H/S/B from a Codea color (0–255 channels).
                    -- Requires _rgb2hsv(h, s, v) to exist (as in your LifeUI file).
                    function setColorWheelFromColor(name, c)
                    if not c then return end
                    if not _IMUI or not _IMUI.colorWheelState then return end
                    local st = _IMUI.colorWheelState[name]
                    if not st then return end
                    
                    local h, s, v = _rgb2hsv(c.r or 255, c.g or 255, c.b or 255)
                    st.h = (h or 0) * 360      -- degrees 0–360
                    st.s = (s or 0) * 100      -- percent 0–100
                    st.b = (v or 0) * 100      -- percent 0–100
                    end
                    
                    -- Builds a hue-ring sprite for a given radius, only once per radius, with debug sampling
                    function buildRingSprite(radius)
                    local sw, dia = radius/25, radius*2 + (radius/25)*2
                    local img      = image(dia, dia)
                    
                    pushStyle()
                    -- **wipe out any leftover transforms** so we truly draw into (0,0)-(dia,dia)
                    setContext(img)
                    if resetMatrix then resetMatrix() end  -- reset to identity, if Codea supports it
                    
                    -- clear to transparent
                    background(0,0,0,0)
                    
                    -- center our draw
                    pushMatrix()
                    translate(dia/2, dia/2)
                    noFill()
                    strokeWidth(sw)
                    lineCapMode(SQUARE)
                    -- draw the ring
                    for i = 1, 360 do
                    rotate(1)
                    stroke(hsbToColor(i+90,100,100))
                    line(0, radius*(21/31), 0, radius)
                    end
                    popMatrix()
                    
                    -- return to the screen
                    setContext()
                    popStyle()
                    
                    return img
                    end
                    
                    function hsbToColor(h, s, b)
                    local rgb = hsb2rgb(h, s, b)
                    return color(rgb.x, rgb.y, rgb.z)
                    end
                    
                    function hsb2rgb(h, s, b)
                    h = h % 360
                    s = math.min(math.max(s, 0), 100) / 100
                    b = math.min(math.max(b, 0), 100) / 100
                    
                    local c = b * s
                    local x = c * (1 - math.abs((h / 60) % 2 - 1))
                    local m = b - c
                    
                    local r, g, z
                    if h < 60 then
                    r, g, z = c, x, 0
                    elseif h < 120 then
                    r, g, z = x, c, 0
                    elseif h < 180 then
                    r, g, z = 0, c, x
                    elseif h < 240 then
                    r, g, z = 0, x, c
                    elseif h < 300 then
                    r, g, z = x, 0, c
                    else
                    r, g, z = c, 0, x
                    end
                    
                    return vec3((r + m) * 255, (g + m) * 255, (z + m) * 255)
                end