runningInIMUIMain = true
-- DEMO PAGE FOR immediateUI BUTTONS
function setup()
--test2
    viewer.mode = FULLSCREEN
    speed = 15
    currentScreen = deadZone
end

function draw()
  _IMUI.frame = _IMUI.frame + 1
    background(49, 49, 79)
    currentScreen()
  touchCaptureProof()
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

