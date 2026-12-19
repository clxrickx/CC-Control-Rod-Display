-- code will run on startup

local monitor = peripheral.find("monitor")
local backend = require("backend")
local frontend = require("frontend")

monitor.setCursorPos(1, 1)
monitor.write("[name] ROD DISPLAY")
monitor.setCursorPos(1, 2)
monitor.write("V0.0.1 BETA")
monitor.setCursorPos(1, 4)
monitor.write(peripheral.getNames())