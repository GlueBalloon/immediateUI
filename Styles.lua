styles = function()
    -- 1) Background & encapsulate styles
    background(20, 20, 60)
    pushStyle()
    
    -- 2) Page title
    font("Menlo-Bold")
    fontSize(HEIGHT * 0.08)
    fill(255, 215, 0)
    textAlign(CENTER)
    textFitToRect("Button Styling", WIDTH/2, HEIGHT * 0.90, WIDTH * 0.9, HEIGHT * 0.12)
    
    -- 3) Explanatory paragraph
    local desc = "Every drawing style you set—fill(), stroke(), strokeWidth(), font(), fontSize(), even textWrapWidth()—applies seamlessly to buttons."
    font("HelveticaNeue")
    fontSize(HEIGHT * 0.035)
    fill(200, 200, 255)
    textWrapWidth(WIDTH * 0.8)
    textFitToRect(desc, WIDTH/2, HEIGHT * 0.80, WIDTH * 0.9, HEIGHT * 0.16)
    textWrapWidth(0)  -- reset
    
    -- 4) Examples row 1: default, custom fill+stroke, semi-transparent
    -- 4a) Default
    button("Default", WIDTH*0.20, HEIGHT*0.60, function() end)
    
    -- 4b) Custom fill & stroke
    pushStyle()
    fill(100, 250, 150)        -- button background
    stroke(50, 100, 200)       -- border color
    strokeWidth(4)             -- border thickness
    button("Filled & Stroked", WIDTH*0.50, HEIGHT*0.60, function() end)
    popStyle()
    
    -- 4c) Semi-transparent
    pushStyle()
    fill(255,  50,  50, 120)    -- RGBA: translucent red
    stroke(255)                
    strokeWidth(2)
    button("Semi-Transparent", WIDTH*0.80, HEIGHT*0.60, function() end)
    popStyle()
    
    -- 5) Examples row 2: custom font, wrapped multiline button
    -- 5a) Custom font + size
    pushStyle()
    font("AmericanTypewriter-Bold")
    fontSize(20)
    fill(240, 240, 100)
    stroke(0)
    strokeWidth(2)
    button("Custom Font", WIDTH*0.35, HEIGHT*0.45, function() end)
    popStyle()
    
    -- 5b) Wrapped, manually sized
    textWrapWidth(100)
    pushStyle()
    fill(200)
    stroke(100)
    strokeWidth(3)
    -- manually give it width=140, height=80
    button("Wrapped\nButton", WIDTH*0.75, HEIGHT*0.45, 140, 80, function() end)
    popStyle()
    textWrapWidth(0)
    
    -- 6) Back button
    pushStyle()
    font("HelveticaNeue-Bold")
    fontSize(18)
    fill(255)
    stroke(255, 100, 100)
    strokeWidth(3)
    button("back to menu", WIDTH/2, HEIGHT * 0.15, function()
        currentScreen = menu
    end)
    popStyle()
    
    popStyle()
end