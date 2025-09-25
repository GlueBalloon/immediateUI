chaosScreen = function()
    background(209, 208, 224)
    
   rectMode(CENTER)
    stroke(90, 146, 210)
    fill(255)
    strokeWidth(3)
    font("Helvetica")
    fontSize(20)
    
    button("This is immediateUI!", WIDTH*0.35, HEIGHT - 70, function()
        print("button 1 pressed")
    end)

    button("X", WIDTH*0.9, HEIGHT*0.94, 10, 10, function() 
        currentScreen = menu
    end, 29)

    button("use it like this:", WIDTH*0.38, HEIGHT - 120, function()
        print("button 2 pressed")
    end)
    
    button("'button(text, x, y, callback)'", WIDTH*0.48, HEIGHT - 170, function()
        print("button 3 pressed")
    end)
    
    button("...call it in draw()", WIDTH*0.28, HEIGHT - 245, function()
        print("button 4 pressed")
    end)

    textWrapWidth(265) -- global wrap width
    button("it automatically sets the button size to fit the text, "..
    "even blocks of text like this.",  195, HEIGHT - 317, function()
        print("multiline button pressed")
    end)
    textWrapWidth(0) -- reset it
    
    pushStyle()
    fill(150, 255, 150)
    if not draggableX then
        draggableX = 233
        draggableY = HEIGHT - 390
    end
    dragButtonKey = button("Easy to make draggable!", draggableX, draggableY, function()
        print("draggable button pressed. did you try dragging it?")
    end)
    popStyle()
    
    pushStyle()
    fontSize(16)
    segmentedControl(WIDTH/2, HEIGHT - 465, "also", function() end, "segmented", function() end, "controls!", function() end)
    popStyle()
    
    pushStyle()
    imuiText("also sliders!", 143, HEIGHT - 510)
    fontSize(16)
    slider("Intensity", 200, HEIGHT - 565, 200, 10, 20, 11, function(value) print("Intensity slider: "..value) end)
    popStyle()

    imuiText("also color wheels!", WIDTH/2, HEIGHT - 605)
    colorWheel("main", WIDTH/2, HEIGHT - 705, WIDTH*0.20, function(col)
        pushStyle()
        fill(col) 
        ellipse(WIDTH/5,HEIGHT - 715,50)
        popStyle()
    end)
    
    -- draw the checkbox at (100,200), size 30px, initial false
    checkbox("opt1", 70, 200, 30, showOption, function(v)
        showOption = v
        print("showOption is now", v)
    end)
    checkState = showOption or false
    imuiText(tostring(checkState), 70, 230)
    
    pushStyle()
    fill(165, 201, 223)
    stroke(255)
    fontSize(15)
    button("show\npopup", WIDTH*0.84, HEIGHT * 0.155, function() showThePopup = true end)
    popStyle()
    
    if showThePopup then
        showPopup("I'm\na\npopup",
        function () showThePopup = false end)
    end
    
    pushStyle()
    fill(165, 201, 223)
    stroke(255)
    fontSize(15)
    button("show\npopup\nContainer", WIDTH*0.82, HEIGHT * 0.07, function() showContainer = true end)
    popStyle()
    
    if showContainer then
        pushStyle()
        fill(41, 185)
        stroke(80,249,30)
        local containerWidth = WIDTH/1.25
        local containerHeight = 460
        showPopupContainer(WIDTH/2, HEIGHT/2, containerWidth, containerHeight, function()
            pushStyle()
            fontSize(20)
            imuiText("Aggression", 60, containerHeight - 20)
            fontSize(16)
            slider("AggressionSlider", containerWidth/2, containerHeight - 75, containerWidth - 40, 0, 10, 5, 
            function(v) aggression = v end)
            fontSize(20)
            imuiText("Speed", 40, containerHeight - 110)
            fontSize(16)
            slider("SpeedSlider", containerWidth/2, containerHeight - 165, containerWidth - 40, 0, 10, 2, 
            function(v) speed = v end)        
            segmentedControl(containerWidth/2, containerHeight - 220, containerWidth - 30, 40, "this", function() end, "that", function() end, "the other", function() end)
            colorWheel("main", containerWidth/2, containerHeight - 320, WIDTH*0.16, function(col)
                fill(col) 
                ellipse(40,containerHeight-300,50)
            end)
            stroke(105, 132)
            fill(80,249,30)
            button("Close", containerWidth/2, 30, function() showContainer = false end)
            popStyle()
            end) 
        popStyle()
end


    
end
