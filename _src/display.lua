-- frontend code

local monitor = peripheral.find("monitor")
local oldTerm = term.redirect(monitor)
monitor.setCursorPos(1, 1)
paintutils.drawFilledBox(15, 20, 20, 15, colors.red)
term.redirect(oldTerm)