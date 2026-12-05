-- HUD.client.lua (Client)
-- Shows the player their team, the current phase, and the timer.
-- Listens to the RoundUpdate RemoteEvent the server fires.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GameHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local label = Instance.new("TextLabel")
label.Size = UDim2.new(0, 400, 0, 50)
label.Position = UDim2.new(0.5, -200, 0, 10)
label.BackgroundTransparency = 1
label.TextScaled = true
label.Font = Enum.Font.SourceSansBold
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextStrokeTransparency = 0.5
label.Text = "Waiting for the round to start..."
label.Parent = screenGui

local remote = ReplicatedStorage:WaitForChild("RoundUpdate")

remote.OnClientEvent:Connect(function(state, value)
	if state == "Results" then
		label.Text = value .. " win the round!"
	elseif typeof(value) == "number" then
		label.Text = state .. "  |  " .. tostring(value) .. "s left"
	else
		label.Text = state
	end
end)
