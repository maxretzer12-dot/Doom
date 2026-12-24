local Rayfield = loadstring(game:HttpGet("https://sirius.menu"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local currentWalkSpeed = 16
local currentJumpPower = 50
local noclipEnabled = false

local function applyStats(character)
	local humanoid = character:WaitForChild("Humanoid", 5)
	if humanoid then
		humanoid.WalkSpeed = currentWalkSpeed
		humanoid.UseJumpPower = true
		humanoid.JumpPower = currentJumpPower
	end
end

LocalPlayer.CharacterAdded:Connect(function(character)
	task.wait(0.1)
	applyStats(character)
end)

RunService.Stepped:Connect(function()
	if noclipEnabled and LocalPlayer.Character then
		for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
			if part:IsA("BasePart") and part.CanCollide then
				part.CanCollide = false
			end
		end
	end
end)

local Window = Rayfield:CreateWindow({
	Name = "DoomHub",
	Theme = "Green",
	KeySystem = true,
	KeySettings = {
		Title = "Doom Access",
		Note = "Join Discord",
		FileName = "DoomHubKey1",
		SaveKey = true,
		GrabKeyFromSite = false,
		Key = { "DOOMSDAY" },
	},
})

local PlayerTab = Window:CreateTab("Player", 4483362458)

PlayerTab:CreateSlider({
	Name = "WalkSpeed",
	Range = { 16, 250 },
	Increment = 1,
	Suffix = "Speed",
	CurrentValue = 16,
	Flag = "WalkSpeedSlider",
	Callback = function(Value)
		currentWalkSpeed = Value
		if LocalPlayer.Character then
			applyStats(LocalPlayer.Character)
		end
	end,
})

PlayerTab:CreateSlider({
	Name = "JumpPower",
	Range = { 50, 350 },
	Increment = 1,
	Suffix = "Jump",
	CurrentValue = 50,
	Flag = "JumpPowerSlider",
	Callback = function(Value)
		currentJumpPower = Value
		if LocalPlayer.Character then
			applyStats(LocalPlayer.Character)
		end
	end,
})

PlayerTab:CreateToggle({
	Name = "Noclip",
	CurrentValue = false,
	Flag = "NoclipToggle",
	Callback = function(Value)
		noclipEnabled = Value
		if not Value and LocalPlayer.Character then
			for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = true
				end
			end
		end
	end,
})
