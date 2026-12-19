-- frontend code

--local vars
local monitor = peripheral.find("monitor")
local width, height = monitor.getSize()
local oldTerm = term.redirect(monitor)

-- ux
monitor.setCursorPos(1, 1)
paintutils.drawFilledBox(15, 20, 20, 15, colors.red)
term.redirect(oldTerm)
