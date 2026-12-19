-- code will run on startup

local monitor = peripheral.find("monitor")
monitor.setCursorPos(1, 1)
monitor.write("[name] ROD DISPLAY")
monitor.setCursorPos(1, 2)
monitor.swrite("V0.0.1 BETA")