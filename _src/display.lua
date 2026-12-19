-- frontend code

--local vars
local monitor = peripheral.find("monitor")
local width, height = monitor.getSize() -- {w, h}
local oldTerm = term.redirect(monitor)

local relay = peripheral.find("redstone_relay") --redstone relay showing clutch engagement

function getControlRodStatus()
    if relay.getOutput("back") then
        return true
    else
        return false
    end
end

-- ux
monitor.setBackgroundColor(colors.black)
monitor.clear()

monitor.setCursorPos(1, 1)
paintutils.drawFilledBox(width/2 - 10, height/2 - 5, width/2 + 10, height/2 + 5, colors.red)

term.redirect(oldTerm)
