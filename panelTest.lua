

panelTest = function()
    -- full‐screen clear
    background(190, 190, 222)
    pushStyle()
    rectMode(CENTER)
    -- panel dimensions
    local pw, ph = WIDTH * 0.45, HEIGHT * 0.27
    local cy     = HEIGHT * 0.5
    local lx, rx = WIDTH * 0.25, WIDTH * 0.75
    fill(234, 236, 67)
    stroke(47, 70, 30)
    strokeWidth(4)
    -- LEFT panel
    uiPanel(lx, cy, pw, ph, function()
        local y = ph - 30
        
        -- 1) a button
        button("Left Btn", pw/2, y, function()
            print("left button tapped")
        end)
        
        -- 2) segmentedControl
        y = y - 50
        segmentedControl(
        pw/2, y, pw * 0.8, 40,
        "One",   function() print("L→One")   end,
        "Two",   function() print("L→Two")   end,
        "Three", function() print("L→Three") end
        )
        
        -- 3) slider
        y = y - 60
        slider(
        "leftSlider",
        pw/2, y, pw * 0.8,
        0, 10, 5,
        function(v) print("L slider:", v) end
        )
        pushStyle()
        fill(72, 67, 236)
        stroke(170, 223, 222)
        -- 4) checkbox
        y = y - 60
        checkbox(
        "leftCheck",
        pw/2, y, 24, false,
        function(v) print("L check:", v) end
        )
        popStyle()
    end)
    
    -- RIGHT panel
    uiPanel(rx, cy, pw, ph, function()
        local y = ph - 30
        
        button("Right Btn", pw/2, y, function()
            print("right button tapped")
        end)


        
        y = y - 50
        segmentedControl(
        pw/2, y, pw * 0.8, 40,
        "A", function() print("R→A") end,
        "B", function() print("R→B") end,
        "C", function() print("R→C") end
        )
        
        y = y - 60
        slider(
        "rightSlider",
        pw/2, y, pw * 0.8,
        0, 20, 10,
        function(v) print("R slider:", v) end
        )
        
        y = y - 60
        pushStyle()
        fill(236, 67, 179)
        stroke(76, 36, 31)
        checkbox(
        "rightCheck",
        pw/2, y, 24, true,
        function(v) print("R check:", v) end
        )
        popStyle()
    end)
    popStyle()
    
    button("test", WIDTH/2, HEIGHT/8)
end

