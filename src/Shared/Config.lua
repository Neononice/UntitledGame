-- Config.lua
-- Central settings for UntitledGame. Tune the game by changing the
-- numbers here, no other file needs to change.

local Config = {}

Config.Teams = {
	Cops = {
		Name = "Cops",
		Color = BrickColor.new("Bright blue"),
		MaxPlayers = 6,
	},
	Robbers = {
		Name = "Robbers",
		Color = BrickColor.new("Bright red"),
		MaxPlayers = 6,
	},
}

Config.Round = {
	LobbyTime = 20,
	HeistTime = 300,
	EscapeTime = 120,
	ResultsTime = 10,
}

-- How many vaults the robbers must crack to win the round.
Config.VaultsToWin = 3

return Config
