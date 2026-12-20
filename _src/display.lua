-- frontend code
-- monitor left display.lua

--local vars
local monitor = peripheral.find("monitor")
local width, height = monitor.getSize() -- {w, h}
-- local oldTerm = term.redirect(monitor)

-- control rod vars
local relay = peripheral.find("redstone_relay") --redstone relay showing clutch engagement
local color = colors.white -- init guard/default color for diengaged


function getControlRodStatus(side)
    if relay.getInput(side) then
        color = colors.white -- clutch on/not selected(create clutch turns on w/ redstone input)
    else
        color = colors.yellow -- clutch off/selected
    end
end

-- ux
monitor.setBackgroundColor(colors.black)
monitor.clear()

monitor.setCursorPos(1, 1)
paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 - 5, height/2 + 5, colors.white) -- reverted back to colors.white for testing purposes 
paintutils.drawFilledBox(width/2 + 5, height/2 - 5, width/2 - 10, height/2 + 10, colors.white)
-- paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back"))
-- paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back"))
-- paintutils.drawFilledBox(width/2 -10, height/2 - 5, width/2 + 10, height/2 + 5, getControlRodStatus("back"))

-- term.redirect(oldTerm)