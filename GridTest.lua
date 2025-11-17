-- demo state (optional)
local lastR, lastC, lastCX, lastCY, lastCW, lastCH

gridTest = function()

        background(0)                -- your choice
        rectMode(CENTER)             -- try CORNER or RADIUS too
        
        -- draw the grid with your current style
        stroke(252, 255, 0); strokeWidth(5); fill(0, 255, 217, 232) -- fill is not used by grid; you control it here
        grid("editorGrid", WIDTH*0.5, HEIGHT*0.5, 320, 320, 8, 8, function(r, c, cx, cy, cw, ch)
            -- “paint” behavior lives in the callback: just remember what was tapped
            lastR, lastC, lastCX, lastCY, lastCW, lastCH = r, c, cx, cy, cw, ch
            -- …and do any scenario edits here (cycle cell, place units, etc.)
            -- cycleCell(r, c)
        end)
        
        -- optional: draw a highlight from the last tap (demo only; not in widget)
    local strokeOffset = strokeWidth() - 2
        if lastCX then
            pushStyle()
            strokeWidth(0)
            fill(184, 54, 47)
            rect(lastCX, lastCY, lastCW-strokeOffset, lastCH-strokeOffset)
            popStyle()
        end
end
