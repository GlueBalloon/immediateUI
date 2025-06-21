concept = function()
    local title, info, randomizer
    title = "Concept"
    info = "The whole idea behind immediateUI is 'What if Codea had a built-in UI that worked just like its other 2D drwwing tools?"
    --then two columns
    --right column:
    --the text 'text'
    --an ellipse
    --a rect
    --a button
    --left column shows the commands used to draw those things:
    --text(etc$
    --ellipse(etc)
    --rect(etc)
    --button(etc)
    randomizer = "tap here to randomize stroke, fill, strokeWidth, and font"
end

-- persistent table for our demo style
    conceptStyle = {
        font         = "HelveticaNeue",
        fontSize     = 24,
        fonts        = {"Helvetica", "AmericanTypewriter", "TrebuchetMS-Italic", "Menlo-Bold"},
        fillColor    = color(255,255,255,255),
        strokeColor  = color(200,200,200,255),
        strokeWidth  = 2
    }

-- keep your existing conceptStyle table with its fonts array, etc.

function concept()
    background(30, 30, 40)
    pushStyle()
    
    ----------------------------------------------------------------
    -- 1) Title
    ----------------------------------------------------------------
    font("Menlo-Bold")
    fontSize(HEIGHT * 0.08)
    fill(255, 215, 100)
    textAlign(CENTER)
    textFitToRect("Concept", WIDTH/2, HEIGHT * 0.90, WIDTH * 0.9, HEIGHT * 0.12)
    
    ----------------------------------------------------------------
    -- 2) Info
    ----------------------------------------------------------------
    font("HelveticaNeue")
    fontSize(HEIGHT * 0.035)
    fill(200, 200, 255)
    textWrapWidth(WIDTH * 0.8)
    textFitToRect(
    "The whole idea behind immediateUI is: “What if Codea had a built-in UI that worked just like its other 2D drawing tools?” That's why it uses the same stroke, fill, and strokeWidth settings",
    WIDTH/2, HEIGHT * 0.78, WIDTH * 0.9, HEIGHT * 0.12
    )
    textWrapWidth(0)
    
    ----------------------------------------------------------------
    -- 3) Current style readout
    ----------------------------------------------------------------
    local sx, sy = 40, HEIGHT * 0.65
    font("Menlo")
    fontSize(18)
    textAlign(LEFT)
    fill(255)
    stroke(0)
    strokeWidth(1)
    
    local r,g,b,a  = conceptStyle.fillColor.r,   conceptStyle.fillColor.g,   conceptStyle.fillColor.b,   conceptStyle.fillColor.a
    local sr,sg,sb,sa = conceptStyle.strokeColor.r, conceptStyle.strokeColor.g, conceptStyle.strokeColor.b, conceptStyle.strokeColor.a
    
    text("Current style:",     sx, sy)
    text("font:        " .. conceptStyle.font,     sx, sy -  25)
    text("fontSize:    " .. conceptStyle.fontSize, sx, sy -  50)
    text(string.format("fill:        (%d,%d,%d,%d)",   r, g, b, a),     sx, sy -  75)
    text(string.format("stroke:      (%d,%d,%d,%d)", sr,sg,sb,sa),     sx, sy - 100)
    text("strokeWidth: " .. conceptStyle.strokeWidth, sx, sy - 125)
    
    ----------------------------------------------------------------
    -- 4) Two-column demo
    ----------------------------------------------------------------
    -- pick fixed, font-based line spacing rather than HEIGHT*0.12
    local codeFontSize = 16
    font("SourceCodePro-Regular")
    fontSize(codeFontSize)
    local lineH    = codeFontSize * 1.4
    local startY   = HEIGHT * 0.52
    local leftX    = WIDTH  * 0.22
    local rightX   = WIDTH  * 0.78
    
    fill(150, 255, 150)
    textAlign(LEFT)
    -- left column: the literal calls
    text("font(\""       .. conceptStyle.font         .. "\")", leftX,               startY)
    text("fontSize("    .. conceptStyle.fontSize     .. ")",  leftX,               startY - lineH)
    text(string.format("fill(%d,%d,%d,%d)",   r, g, b, a),     leftX, startY - 2*lineH)
    text(string.format("stroke(%d,%d,%d,%d)", sr,sg,sb,sa),     leftX, startY - 3*lineH)
    text("strokeWidth(" .. conceptStyle.strokeWidth    .. ")", leftX, startY - 4*lineH)
    
    -- right column: apply the style then draw
    font(conceptStyle.font)
    fontSize(conceptStyle.fontSize)
    fill(conceptStyle.fillColor)
    stroke(conceptStyle.strokeColor)
    strokeWidth(conceptStyle.strokeWidth)
    textAlign(CENTER)
    
    -- keep the same vertical positions
    text   ("Hello",   rightX, startY)
    ellipse(rightX,    startY - lineH,     60)
    rect   (rightX,    startY - 2*lineH,   80, 40)
    
    -- demo button inherits the same style
    button("Tap Me", rightX, startY - 3*lineH, function()
        print("Demo button tapped!")
    end)
    
    ----------------------------------------------------------------
    -- 5) Randomize Styles & Back
    ----------------------------------------------------------------
    pushStyle()
    fill(200, 100, 240)
    stroke(255)
    strokeWidth(3)
    font("HelveticaNeue-Bold")
    fontSize(18)
    button("Randomize Styles", WIDTH/2, HEIGHT * 0.12, function()
        -- pick from your fonts array
        conceptStyle.font        = conceptStyle.fonts[math.random(#conceptStyle.fonts)]
        conceptStyle.fontSize    = math.random(16, 36)
        conceptStyle.fillColor   = color(math.random(255), math.random(255), math.random(255), 255)
        conceptStyle.strokeColor = color(math.random(255), math.random(255), math.random(255), 255)
        conceptStyle.strokeWidth = math.random(1, 10)
    end)
    popStyle()
    
    pushStyle()
    fill(100, 200, 150)
    stroke(50, 50, 200)
    strokeWidth(3)
    font("Menlo")
    fontSize(18)
    button("Back", WIDTH/2, HEIGHT * 0.05, function()
        currentScreen = menu
    end)
    popStyle()
    
    popStyle()
end

-- keep your existing conceptStyle table with its fonts array, etc.

function concept()
    background(30, 30, 40)
    pushStyle()
    
    ----------------------------------------------------------------
    -- 1) Title
    ----------------------------------------------------------------
    font("Menlo-Bold")
    fontSize(HEIGHT * 0.08)
    fill(255, 215, 100)
    textAlign(CENTER)
    textFitToRect("Concept", WIDTH/2, HEIGHT * 0.90, WIDTH * 0.9, HEIGHT * 0.12)
    
    ----------------------------------------------------------------
    -- 2) Info
    ----------------------------------------------------------------
    font("HelveticaNeue")
    fontSize(HEIGHT * 0.035)
    fill(200, 200, 255)
    textWrapWidth(WIDTH * 0.8)
    textFitToRect(
    "The whole idea behind immediateUI is: “What if Codea had a built-in UI that worked just like its other 2D drawing tools?”",
    WIDTH/2, HEIGHT * 0.78, WIDTH * 0.9, HEIGHT * 0.12
    )
    textWrapWidth(0)
    
    ----------------------------------------------------------------
    -- 3) Current style readout
    ----------------------------------------------------------------
    local sx, sy = 40, HEIGHT * 0.65
    font("Menlo")
    fontSize(18)
    textAlign(LEFT)
    fill(255)
    stroke(0)
    strokeWidth(1)
    
    local r,g,b,a  = conceptStyle.fillColor.r,   conceptStyle.fillColor.g,   conceptStyle.fillColor.b,   conceptStyle.fillColor.a
    local sr,sg,sb,sa = conceptStyle.strokeColor.r, conceptStyle.strokeColor.g, conceptStyle.strokeColor.b, conceptStyle.strokeColor.a
    
    text("Current style:",     sx, sy)
    text("font:        " .. conceptStyle.font,     sx, sy -  25)
    text("fontSize:    " .. conceptStyle.fontSize, sx, sy -  50)
    text(string.format("fill:        (%d,%d,%d,%d)",   r, g, b, a),     sx, sy -  75)
    text(string.format("stroke:      (%d,%d,%d,%d)", sr,sg,sb,sa),     sx, sy - 100)
    text("strokeWidth: " .. conceptStyle.strokeWidth, sx, sy - 125)
    
    ----------------------------------------------------------------
    -- 4) Two-column demo
    ----------------------------------------------------------------
    -- pick fixed, font-based line spacing rather than HEIGHT*0.12
    local codeFontSize = 16
    font("SourceCodePro-Regular")
    fontSize(codeFontSize)
    local lineH    = codeFontSize * 1.4
    local startY   = HEIGHT * 0.52
    local leftX    = WIDTH  * 0.22
    local rightX   = WIDTH  * 0.78
    
    fill(150, 255, 150)
    textAlign(LEFT)
    -- left column: the literal calls
    text("font(\""       .. conceptStyle.font         .. "\")", leftX,               startY)
    text("fontSize("    .. conceptStyle.fontSize     .. ")",  leftX,               startY - lineH)
    text(string.format("fill(%d,%d,%d,%d)",   r, g, b, a),     leftX, startY - 2*lineH)
    text(string.format("stroke(%d,%d,%d,%d)", sr,sg,sb,sa),     leftX, startY - 3*lineH)
    text("strokeWidth(" .. conceptStyle.strokeWidth    .. ")", leftX, startY - 4*lineH)
    
    -- right column: apply the style then draw
    font(conceptStyle.font)
    fontSize(conceptStyle.fontSize)
    fill(conceptStyle.fillColor)
    stroke(conceptStyle.strokeColor)
    strokeWidth(conceptStyle.strokeWidth)
    textAlign(CENTER)
    
    -- keep the same vertical positions
    text   ("Hello",   rightX, startY)
    ellipse(rightX,    startY - lineH,     60)
    rect   (rightX,    startY - 2*lineH,   80, 40)
    
    -- demo button inherits the same style
    button("Tap Me", rightX, startY - 3*lineH, function()
        print("Demo button tapped!")
    end)
    
    ----------------------------------------------------------------
    -- 5) Randomize Styles & Back
    ----------------------------------------------------------------
    pushStyle()
    fill(200, 100, 240)
    stroke(255)
    strokeWidth(3)
    font("HelveticaNeue-Bold")
    fontSize(18)
    button("Randomize Styles", WIDTH/2, HEIGHT * 0.12, function()
        -- pick from your fonts array
        conceptStyle.font        = conceptStyle.fonts[math.random(#conceptStyle.fonts)]
        conceptStyle.fontSize    = math.random(16, 36)
        conceptStyle.fillColor   = color(math.random(255), math.random(255), math.random(255), 255)
        conceptStyle.strokeColor = color(math.random(255), math.random(255), math.random(255), 255)
        conceptStyle.strokeWidth = math.random(1, 10)
    end)
    popStyle()
    
    pushStyle()
    fill(100, 200, 150)
    stroke(50, 50, 200)
    strokeWidth(3)
    font("Menlo")
    fontSize(18)
    button("Back", WIDTH/2, HEIGHT * 0.05, function()
        currentScreen = welcomeMenu
    end)
    popStyle()
    
    popStyle()
end



function concept()
    
    
    -- ──────────────── Tweakable layout variables ────────────────
    local column1CenterX     = WIDTH * 0.22    -- center X of the “code” column
    local column2CenterX     = WIDTH * 0.78    -- center X of the “shapes” column
    local spaceBetweenItems  = 40              -- vertical spacing between each item
    local rectForStyleInfo   = {               -- background rect for the style-info block
        x = WIDTH * 0.05,
        y = HEIGHT * 0.7, 
        w = WIDTH * 0.9,
        h = HEIGHT * 0.18
    }
    local backButtonPosition = {               -- where your “Back” button lives
        x = WIDTH * 0.50,
        y = HEIGHT * 0.05
    }
    
    
    background(30, 30, 40)
    pushStyle()
    
    ----------------------------------------------------------------
    -- 1) Title
    ----------------------------------------------------------------
    font("Menlo-Bold")
    fontSize(HEIGHT * 0.08)
    fill(255, 215, 100)
    textAlign(CENTER)
    textFitToRect(
    "Concept",
    WIDTH/2, HEIGHT * 0.90,
    WIDTH * 0.9, HEIGHT * 0.12
    )
    
    ----------------------------------------------------------------
    -- 2) Intro info
    ----------------------------------------------------------------
    font("HelveticaNeue")
    fontSize(HEIGHT * 0.035)
    fill(200, 200, 255)
    textWrapWidth(WIDTH * 0.8)
    textFitToRect(
    "The whole idea behind immediateUI is: “What if Codea had a built-in UI that worked just like its other 2D drawing tools?” Well now it does.",
    WIDTH/2, HEIGHT * 0.78,
    WIDTH * 0.9, HEIGHT * 0.12
    )
    textWrapWidth(0)
    
    ----------------------------------------------------------------
    -- 3) Style-info background
    ----------------------------------------------------------------
    pushStyle()
    fill(47)
    noStroke()
    rectMode(CORNER)
    rect(
    rectForStyleInfo.x,
    rectForStyleInfo.y - rectForStyleInfo.h,
    rectForStyleInfo.w,
    rectForStyleInfo.h
    )
    popStyle()
    
    ----------------------------------------------------------------
    -- 4) Style-info text
    ----------------------------------------------------------------
    local sx, sy = rectForStyleInfo.x + 10, rectForStyleInfo.y - 20
    local styleLineH = 25
    font("Menlo")
    fontSize(18)
    textAlign(LEFT)
    fill(255)    
    stroke(0)
    strokeWidth(1)
    
    text("Current style:",                         sx, sy)
    text("font:        " .. conceptStyle.font,    sx, sy - 1*styleLineH)
    text("fontSize:    " .. conceptStyle.fontSize,sx, sy - 2*styleLineH)
    local r,g,b,a   = table.unpack{conceptStyle.fillColor.r, conceptStyle.fillColor.g, conceptStyle.fillColor.b, conceptStyle.fillColor.a}
    text(string.format("fill:        (%d,%d,%d,%d)", r,g,b,a),           sx, sy - 3*styleLineH)
    local sr,sg,sb,sa = table.unpack{conceptStyle.strokeColor.r, conceptStyle.strokeColor.g, conceptStyle.strokeColor.b, conceptStyle.strokeColor.a}
    text(string.format("stroke:      (%d,%d,%d,%d)", sr,sg,sb,sa),       sx, sy - 4*styleLineH)
    text("strokeWidth: " .. conceptStyle.strokeWidth,                 sx, sy - 5*styleLineH)
    
    ----------------------------------------------------------------
    -- 5) Two-column demo (code ↔ shapes)
    ----------------------------------------------------------------
    local startY = rectForStyleInfo.y - rectForStyleInfo.h - spaceBetweenItems
    local lineH  = spaceBetweenItems
    local codeFontSize = 18
    
    -- 5a) Left: the code
    font("SourceCodePro-Regular")
    fontSize(codeFontSize)
    fill(150, 255, 150)
    textAlign(LEFT)
    text('text("Hello", x, y)',         column1CenterX, startY)
    text('ellipse(x, y, diameter)',     column1CenterX, startY -   lineH)
    text('rect(x, y, w, h)',            column1CenterX, startY - 2*lineH)
    text('button("Tap Me", x, y)',      column1CenterX, startY - 3*lineH)
    
    -- 5b) Right: actual shapes
    font(conceptStyle.font)
    fontSize(conceptStyle.fontSize)
    fill(conceptStyle.fillColor)
    stroke(conceptStyle.strokeColor)
    strokeWidth(conceptStyle.strokeWidth)
    textAlign(CENTER)
    
    -- line 1 → text
    text("Hello", column2CenterX, startY)
    -- line 2 → ellipse
    ellipse(column2CenterX, startY -   lineH, 60)
    -- line 3 → rect
    rect(   column2CenterX, startY - 2*lineH, 80, 40)
    -- line 4 → button
    button("Tap Me", column2CenterX, startY - 3*lineH, function()
        print("Demo button tapped!")
    end)
    
    ----------------------------------------------------------------
    -- 6) Randomize Styles
    ----------------------------------------------------------------
    pushStyle()
    fill(200, 100, 240)
    stroke(255)
    strokeWidth(3)
    font("HelveticaNeue-Bold")
    fontSize(18)
    button("Randomize Styles", WIDTH/2, HEIGHT * 0.12, function()
        conceptStyle.font        = conceptStyle.fonts[math.random(#conceptStyle.fonts)]
        conceptStyle.fontSize    = math.random(16, 36)
        conceptStyle.fillColor   = color(math.random(255), math.random(255), math.random(255), 255)
        conceptStyle.strokeColor = color(math.random(255), math.random(255), math.random(255), 255)
        conceptStyle.strokeWidth = math.random(1, 10)
    end)
    popStyle()
    
    ----------------------------------------------------------------
    -- 7) Back button
    ----------------------------------------------------------------
    pushStyle()
    fill(100, 200, 150)
    stroke(50, 50, 200)
    strokeWidth(3)
    font("Menlo")
    fontSize(18)
    button("Back", backButtonPosition.x, backButtonPosition.y, function()
        currentScreen = welcomeMenu
    end)
    popStyle()
    
    popStyle()
end