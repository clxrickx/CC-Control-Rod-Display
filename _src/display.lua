-- frontend code

--local vars
local monitor = peripheral.find("monitor")
local width, height = monitor.getSize() -- {w, h}
local oldTerm = term.redirect(monitor)

-- control rod vars
local relay = peripheral.find("redstone_relay") --redstone relay showing clutch engagement
local color = colors.white -- init guard/default color for diengaged


function getControlRodStatus(side)
    if relay.getInput(side) then
        color = colors.white -- clutch disengaged
    else
        color = colors.yellow -- clutch engaged
    end
end

-- ux
monitor.setBackgroundColor(colors.black)
monitor.clear()

monitor.setCursorPos(1, 1)
paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back")) -- sets color dependent on back input of relay
paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 - 5, height/2 + 5, getControlRodStatus("back"))
paintutils.drawFilledBox(width/2 + 5, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back"))
-- paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back"))
-- paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back"))
-- paintutils.drawFilledBox(width/2 -10, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back"))

term.redirect(oldTerm)
