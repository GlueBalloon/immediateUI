menu = function()
    background(0)
    pushStyle()
    local welcomeText = "welcome to immediateUI!"
    local introText = "Codea might be the simplest, fastest, and easiest IDE there is. So it needs a simple, fast, and easy UI!"
    
    fill(254, 186, 4)
    textAlign(CENTER)
    fontSize(HEIGHT * 0.08)
    font("FixedsysExcelsiorIIIb")
    textFitToRect(welcomeText, WIDTH/2, HEIGHT * 0.9, WIDTH*0.98, HEIGHT*0.2 )
    
    fill(25, 254, 4)
    font("TrebuchetMS-Italic")
    fontSize(fontSize()*0.6)
    textWrapWidth(WIDTH * 0.8)
    textFitToRect(introText, WIDTH/2, HEIGHT*0.73, WIDTH * 0.98, HEIGHT * 0.15)

    fill(204, 183, 181)
    stroke(156, 50, 181)
    strokeWidth(8)
    font("AmericanTypewriter")
    fontSize(12)
    button("CHAOS", WIDTH*0.85, HEIGHT*0.65, function()
        currentScreen = chaosScreen
    end)
    popStyle()
    
    fill(0)
    stroke(255, 0, 141)
    strokeWidth(8)
    font("AmericanTypewriter")
    fontSize(20)
    button("basics", WIDTH*0.25, HEIGHT*0.56, function()
        currentScreen = basics
    end)
    
    fill(0)
    stroke(0, 255, 0)
    strokeWidth(8)
    font("AmericanTypewriter")
    fontSize(20)
    button("styles", WIDTH*0.25, HEIGHT*0.48, function()
        currentScreen = styles
    end)
    popStyle()
    
    --more buttons to come
end
