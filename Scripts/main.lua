-- Movement Mod: stamina, sprinting, jumping and WASD for Minecraft Dungeons. Everything is on from the start.
local util = require("util")
local stamina = require("stamina")
require("controls")                    -- WASD, and a left click that does not walk you
require("jump")                        -- Space jumps
require("ultimate")                    -- enchantments that cost extra are shown as Ultimate

stamina.start()
util.say("ready")
