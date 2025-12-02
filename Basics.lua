basics = function()
    
    local longSide = math.max(WIDTH, HEIGHT)
    local shortSide = math.min(WIDTH, HEIGHT)
    
    background(30, 30, 40)
    pushStyle()
    
    -- 1) Page title up top
    local pageTitle = "basics"
    font("Menlo-Bold")
    fontSize(shortSide * 0.08)
    fill(255, 215, 0)
    textAlign(CENTER)
    text(pageTitle, WIDTH/2, HEIGHT * 0.9)
    
    -- 2) Intro paragraph
    local basicsTextA = 
    "The most basic use of immediateUI is for buttons, and the syntax is " ..
    "simple as can be:"
    font("HelveticaNeue-Light")
    fontSize(longSide * 0.035)
    fill(200, 200, 255)
    textWrapWidth(WIDTH * 0.8)
    text(basicsTextA, WIDTH/2, HEIGHT * 0.65)
    
    -- 3) Syntax example in code-style
    local syntaxText = "button(label, x, y, callback)"
    font("Courier")
    fontSize(shortSide * 0.05)
    fill(100, 255, 150)
    textAlign(CENTER)
    textWrapWidth(0)
    text(syntaxText, WIDTH/2, HEIGHT * 0.5)
    
    -- 4) Closing remark
    local basicsTextB = 
    "And that’s all! Call it inside `draw()` just like you would call ellipse(...) or rect(...)."
    font("HelveticaNeue-LightItalic")
    fontSize(longSide * 0.032)
    fill(255, 180, 180)
    textWrapWidth(WIDTH * 0.8)
    text(basicsTextB, WIDTH/2, HEIGHT * 0.35)
    
    -- 5) Back button at bottom
    font("AmericanTypewriter")
    fontSize(18)
    fill(50)
    stroke(255, 100, 100)
    strokeWidth(4)
    button("back to menu", WIDTH/2, HEIGHT * 0.1, function()
        currentScreen = menu
    end)
    
    popStyle()
end