-- RoundManager.lua (Server)
-- Runs the match: Lobby -> Heist -> Escape -> Results, then loops.
-- Robbers win by cracking every vault. Cops win by stopping them or
-- running the clock out. Vaults report in through OnVaultCracked.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(script.Parent.Parent.Shared.Config)

local RoundManager = {}

local RoundState = {
	Lobby = "Lobby",
	Heist = "Heist",
	Escape = "Escape",
	Results = "Results",
}

local currentState = RoundState.Lobby
local vaultsCracked = 0

local remote = ReplicatedStorage:FindFirstChild("RoundUpdate")
if not remote then
	remote = Instance.new("RemoteEvent")
	remote.Name = "RoundUpdate"
	remote.Parent = ReplicatedStorage
end

local function setState(state, timeLeft)
	currentState = state
	remote:FireAllClients(state, timeLeft)
end

-- Counts down one phase. Returns true if the robbers cracked every vault
-- during the Heist phase.
local function runTimer(seconds)
	for timeLeft = seconds, 0, -1 do
		if currentState == RoundState.Heist and vaultsCracked >= Config.VaultsToWin then
			return true
		end
		setState(currentState, timeLeft)
		task.wait(1)
	end
	return false
end

-- Called by a vault when a robber finishes cracking it.
function RoundManager.OnVaultCracked()
	vaultsCracked += 1
end

function RoundManager.Start()
	while true do
		vaultsCracked = 0

		setState(RoundState.Lobby, Config.Round.LobbyTime)
		runTimer(Config.Round.LobbyTime)

		setState(RoundState.Heist, Config.Round.HeistTime)
		local crackedAll = runTimer(Config.Round.HeistTime)

		local winner = "Cops"
		if crackedAll then
			setState(RoundState.Escape, Config.Round.EscapeTime)
			runTimer(Config.Round.EscapeTime)
			winner = "Robbers"
		end

		remote:FireAllClients(RoundState.Results, winner)
		task.wait(Config.Round.ResultsTime)
	end
end

return RoundManager
