


-- ─────────────────────────────────────────────────────────────
-- Button geometry + pack cache (two meshes per button)
-- ─────────────────────────────────────────────────────────────
_IMUI = _IMUI or {}
_IMUI._btnPacks = _IMUI._btnPacks or {}

function _styleSig(fillCol, strokeCol, sw, hiFill, hiStroke)
    local function comp(c) return table.concat({c.r|0,c.g|0,c.b|0,c.a|0},":") end
    local effSW = math.max(0, sw or 0)
    -- If effSW==0, treat stroke color as fill for the sig, same as we render
    local effStroke = (effSW == 0) and fillCol or strokeCol
    return comp(fillCol).."|"..comp(effStroke).."|"..string.format("%.3f", effSW)
    .."|"..comp(hiFill or effStroke).."|"..comp(hiStroke or fillCol)
end

function _buildButtonPack(w,h,r,corners, fillCol, strokeCol, sw, hiFill, hiStroke)
    local base = _getBaseRRect(w,h,r,corners)
    local sc   = base.shader and base.shader.scale or (0.25 / math.max(2, r))
    
    local function cloneWith(fillC, strokeC, strokeW)
        local c = mesh()
        c.vertices = base.vertices
        c.normals  = base.normals
        c.shader   = shader(rrectshad.vert, rrectshad.frag)
        c.shader.scale = sc
        
        -- 🔧 Mirror old behavior: if stroke is disabled, force stroke=fill and width=0
        if (strokeW or 0) <= 0 then
            strokeC = fillC
            strokeW = 0
        end
        
        c.shader.fillColor   = fillC
        c.shader.strokeColor = strokeC
        c.shader.strokeWidth = math.min(1 - sc*3, (strokeW or 0) * sc)
        return c
    end
    
    -- normal: use provided fill/stroke
    local normal = cloneWith(fillCol, strokeCol, sw)
    
    -- active/pressed:
    -- if hiFill/hiStroke provided, use those; else swap
    local pressedFill   = hiFill   or strokeCol
    local pressedStroke = hiStroke or fillCol
    local active = cloneWith(pressedFill, pressedStroke, sw)
    
    return {
        w=w, h=h, r=r, corners=corners,
        -- include active colors in the sig so we rebuild if they change
        styleSig   = _styleSig(fillCol, strokeCol, sw, pressedFill, pressedStroke),
        normalMesh = normal,
        activeMesh = active
    }
end

-- fetch or rebuild a pack if geometry or style changed
function _getButtonPack(key, w,h,r,corners, fillCol, strokeCol, sw, hiFill, hiStroke)
    local p = _IMUI._btnPacks[key]
    local need = (not p)
    or p.w ~= w or p.h ~= h or p.r ~= r or p.corners ~= corners
    or p.styleSig ~= _styleSig(fillCol, strokeCol, sw, hiFill or strokeCol, hiStroke or fillCol)
    
    if need then
        p = _buildButtonPack(w,h,r,corners, fillCol, strokeCol, sw, hiFill, hiStroke)
        _IMUI._btnPacks[key] = p
    end
    return p
end

function _rrectKey(w,h,r,corners, mode)
    -- this must match roundedRectangle()’s label construction exactly
    return table.concat({
        math.max(w+1, 2*r) + 1,
        math.max(h,  2*r) + 2,
        r, corners,
        CENTER, 0, 0
    }, ",")
end

function _getBaseRRect(w,h,r,corners)
    local key = _rrectKey(w,h,r,corners,CENTER)
    local base = __RRects[key]
    if not base then
        -- Prewarm cache without drawing
        local prevMode = rectMode()
        pushStyle()
        rectMode(CENTER)
        __RRects.__prewarm = true
        roundedRectangle{ x=0, y=0, w=w, h=h, radius=r, corners=corners }
        __RRects.__prewarm = nil
        popStyle()
        rectMode(prevMode)
        base = __RRects[key]
    end
    return base  -- this is the cached mesh with vertices/normals and shader.scale set
end





















-- The refactored button() that owns a 2-mesh pack per button
function button(label, x, y, w, h, callback, cornerRadius)
    -- unique key: explicit key in options or fallback to file:line:label
    local widgetKey
    if type(cornerRadius) == "table" and cornerRadius.key then
        widgetKey = cornerRadius.key
    else
        local info = debug.getinfo(2, "Sl")
        widgetKey = info.short_src .. ":" .. info.currentline .. ":" .. label
    end
    
    pushStyle()
    rectMode(CENTER)
    
    -- Missing dims → compute from text
    if not w or type(w) == "function" then
        callback     = w
        cornerRadius = h
        w, h = _IMUI.getButtonDimensions(label)
    end
    
    _IMUI.resetGridFlag()
    
    -- sensors (unchanged)
    _IMUI.buttonSensors = _IMUI.buttonSensors or {}
    _IMUI.buttonPressed = _IMUI.buttonPressed or {}
    
    local sensor = _IMUI.buttonSensors[widgetKey]
    if not sensor then
        sensor = Sensor{
            parent   = { x=x, y=y, w=w, h=h },
            xywhMode = CENTER
        }
        sensor:onTouch(function(event)
            local isSticky  = type(cornerRadius)=="table" and cornerRadius.stickyState
            local isPressed = _IMUI.buttonPressed[widgetKey] == true
            if isSticky then
                -- sticky tracks “active” in statefulButton; here we only handle press visuals
                if isPressed then _IMUI.buttonPressed[widgetKey] = true
                else              _IMUI.buttonPressed[widgetKey] = false end
                return
            end
            if event.state and event.touch.state == BEGAN then
                _IMUI.buttonPressed[widgetKey] = true
            elseif not event.state and (event.touch.state == ENDED or event.touch.state == CANCELLED) then
                _IMUI.buttonPressed[widgetKey] = false
            end
        end)
        sensor:onTap(function() if callback then callback() end end)
        _IMUI.buttonSensors[widgetKey] = sensor
    end
    
    -- keep sensor in sync with current rect
    sensor.parent.x, sensor.parent.y, sensor.parent.w, sensor.parent.h = x, y, w, h
    _IMUI.dispatchTouchTo(sensor)
    
    local isPressed = _IMUI.buttonPressed[widgetKey] == true
    
    -- quick-reuse cache per button key
    local crTable
    if type(cornerRadius) == "table" then
        crTable = cornerRadius
    else
        crTable = { radius = cornerRadius or 18, corners = 15 }
    end
    local isSticky = (crTable.stickyState == true)
    -- quick-reuse cache per button key
    _IMUI._btnCache = _IMUI._btnCache or {}
    local cache = _IMUI._btnCache[widgetKey]
    
    if cache
    and cache.w == w and cache.h == h
    and cache.label == label
    and cache.fill == color(fill())
    and cache.stroke == color(stroke())
    and cache.strokeW == strokeWidth()
    then
        -- choose mesh based on CURRENT state, not the previously cached mesh
        local pack = _IMUI._btnPacks[widgetKey]
        if pack then
            local drawActive = (isSticky and (crTable.active == true)) or isPressed
            local _, _, txtCol = _IMUI.getButtonColors(isSticky, isPressed, crTable,
            color(fill()), color(stroke()))
            local m = drawActive and pack.activeMesh or pack.normalMesh
            
            pushMatrix(); translate(x, y); m:draw(); popMatrix()
            
            local textX, textY = _IMUI.getButtonTextPosition(x, y, w, h)
            fill(txtCol); textMode(CENTER); textAlign(CENTER)
            text(label, textX, textY)
            popStyle()
            return widgetKey
        end
    end
    
    
    -- capture the caller’s current palette (these drive rebuilds)
    local currentFill     = color(fill())
    local currentStroke   = color(stroke())
    local currentStrokeW  = strokeWidth()
    
    if _IMUI.showCoords then currentFill = color(170,170) end
    
    -- normalize options
    local crTable
    if type(cornerRadius) == "table" then
        crTable = cornerRadius
    else
        crTable = { radius = cornerRadius or 18, corners = 15 }
    end
    local isSticky = (crTable.stickyState == true)
    
    -- resolve normal/active colors (no drawing yet)
    local btnFill, btnStroke, textColor =
    _IMUI.getButtonColors(isSticky, isPressed, crTable, currentFill, currentStroke)
    
    -- build/reuse the two-mesh pack for this button + style
    -- Highlighted (active/pressed) wants swapped palette (hiBG/hiFG); we already computed that in getButtonColors().
    -- For the geometry pack we only care about button fills (normal vs active) and same stroke color.
    -- Use btnFill for "active" and currentFill for "normal" to force a distinct mesh pair.
    local radius  = crTable.radius or 18
    local corners = crTable.corners or 15
    
    -- Normal colors come from current fill/stroke
    local normalFill   = currentFill
    local normalStroke = currentStroke
    
    -- Active/pressed colors:
    -- prefer explicit highlightBG/FG if provided, else swap
    local hiBG = crTable.highlightBG
    local hiFG = crTable.highlightFG
    
    -- use getButtonColors to determine what the pressed state would look like
    local _, pressedStroke, pressedText =
    _IMUI.getButtonColors(isSticky, true, crTable, currentFill, currentStroke)
    
    -- now decide the pressed fill/stroke for the mesh:
    --  • if highlightBG/FG exist → use them
    --  • else → swap fill/stroke, except if getButtonColors
    --    already tells us to keep the stroke unified (segmented control)
    local activeFill   = hiBG or pressedStroke or normalStroke
    local activeStroke = hiFG or currentStroke  -- keep stroke unified if control needs it
    
    local pack = _getButtonPack(
    widgetKey,
    w, h, radius, corners,
    normalFill, normalStroke, currentStrokeW,
    activeFill, activeStroke
    )
    
    -- choose which mesh to draw
    local drawActive = isSticky and (crTable.active == true) or isPressed
    local m = drawActive and pack.activeMesh or pack.normalMesh
    
    -- draw background (mesh) in place
    pushMatrix()
    translate(x, y)
    m:draw()
    popMatrix()
    
    -- draw label (text color chosen earlier)
    local textX, textY = _IMUI.getButtonTextPosition(x, y, w, h)
    fill(textColor)
    textMode(CENTER); textAlign(CENTER)
    text(label, textX, textY)
    _IMUI._btnCache[widgetKey] = {
        w=w, h=h,
        label=label,
        fill=color(fill()),
        stroke=color(stroke()),
        strokeW=strokeWidth()
        -- no mesh here; we select from pack each frame
    }
    popStyle()
    
    -- optional coords overlay
    if _IMUI.showCoords then
        pushStyle()
        noStroke()
        font("AmericanTypewriter-Bold"); fontSize(16)
        fill(60,170); rect(textX, textY, 90, 20)
        fill(60);     text(string.format("(%d, %d)", x//1, y//1), textX+1, textY-1)
        fill(240);    text(string.format("(%d, %d)", x//1, y//1), textX,   textY)
        popStyle()
    end
    
    return widgetKey
end
