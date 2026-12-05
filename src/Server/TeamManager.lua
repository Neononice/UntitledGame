-- TeamManager.lua (Server)
-- Puts every joining player on a team and keeps the teams balanced.
-- Cops and Robbers are real Teams in the Teams service, so the
-- leaderboard and team colors work for free.

local Players = game:GetService("Players")
local Teams = game:GetService("Teams")

local Config = require(script.Parent.Parent.Shared.Config)

local TeamManager = {}

local function getOrCreateTeam(teamData)
	local team = Teams:FindFirstChild(teamData.Name)
	if not team then
		team = Instance.new("Team")
		team.Name = teamData.Name
		team.TeamColor = teamData.Color
		team.AutoAssignable = false
		team.Parent = Teams
	end
	return team
end

local CopsTeam = getOrCreateTeam(Config.Teams.Cops)
local RobbersTeam = getOrCreateTeam(Config.Teams.Robbers)

-- Picks the team with fewer players so the sides stay even.
local function pickTeam()
	if #CopsTeam:GetPlayers() <= #RobbersTeam:GetPlayers() then
		return CopsTeam
	else
		return RobbersTeam
	end
end

function TeamManager.AssignPlayer(player)
	player.Team = pickTeam()
end

Players.PlayerAdded:Connect(function(player)
	TeamManager.AssignPlayer(player)
end)

for _, player in ipairs(Players:GetPlayers()) do
	TeamManager.AssignPlayer(player)
end

return TeamManager
