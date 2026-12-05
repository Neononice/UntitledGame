-- Roles.lua
-- Every playable role in the game. Roles are just data, so adding a new
-- role means adding one entry here. The server and client read this file.

local Roles = {}

Roles.Cops = {
	Patrol = {
		Name = "Patrol Officer",
		Description = "Fast on foot and quick to respond.",
		WalkSpeed = 18,
		Health = 100,
		Ability = "Sprint",
	},
	Detective = {
		Name = "Detective",
		Description = "Spots robber tracks and recent activity.",
		WalkSpeed = 16,
		Health = 100,
		Ability = "Track",
	},
}

Roles.Robbers = {
	Hacker = {
		Name = "Hacker",
		Description = "Cracks vaults twice as fast.",
		WalkSpeed = 16,
		Health = 100,
		Ability = "Fast Hack",
		CrackMultiplier = 2,
	},
	Driver = {
		Name = "Driver",
		Description = "Always has the getaway ready.",
		WalkSpeed = 18,
		Health = 100,
		Ability = "Getaway",
	},
}

-- Returns the role for a team and role name, or nil if there is none.
function Roles.GetRole(teamName, roleName)
	local teamRoles = Roles[teamName]
	if not teamRoles then
		return nil
	end
	return teamRoles[roleName]
end

return Roles
