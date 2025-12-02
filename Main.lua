
-- DEMO PAGE FOR immediateUI BUTTONS
function setup()
    viewer.mode = FULLSCREEN
    speed = 15
    currentScreen = chaosScreen
    currentScreen = menu
    -- currentScreen = segmentTest
    -- currentScreen = concept
    --currentScreen = panelTest
    --currentScreen = gridTest
   -- currentScreen = deadZone
end

function draw()
    background(49, 49, 79)
    currentScreen()
end

function touched(touch)
    immediateUI(touch)
    -- if our draggable button is currently pressed and moving, shift its coords
    if dragButtonKey and _IMUI.buttonPressed[dragButtonKey] then
        if touch.state == MOVING then
            draggableX = draggableX + touch.deltaX
            draggableY = draggableY + touch.deltaY
        end
    end
end

