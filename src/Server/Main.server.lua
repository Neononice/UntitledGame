-- Main.server.lua (Server)
-- Entry point. Wires the server up and starts the round loop.

local TeamManager = require(script.Parent.TeamManager)
local RoundManager = require(script.Parent.RoundManager)

-- TeamManager assigns players as they join, just by being required.
-- The round loop runs until the server shuts down.
RoundManager.Start()
