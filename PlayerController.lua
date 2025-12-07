-- PlayerController.lua - FIXED ALL POWER-UPS
-- 📍 LOCATION: StarterPlayer → StarterCharacterScripts → PlayerController (LocalScript)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

print("🎮 Player Controller initialized")

-- Power-ups
local PowerUps = {
	SpeedBoost = {
		Active = false,
		Duration = 5,
		Multiplier = 2.0,
		Cooldown = 10,
		LastUsed = 0,
		Key = Enum.KeyCode.Q,
		Name = "Speed Boost",
		Icon = "🏃"
	},
	Shield = {
		Active = false,
		Duration = 7,
		Cooldown = 15,
		LastUsed = 0,
		Key = Enum.KeyCode.E,
		Name = "Shield",
		Icon = "🛡️"
	},
	JunkFreeze = {
		Active = false,
		Duration = 6,
		Cooldown = 12,
		LastUsed = 0,
		Key = Enum.KeyCode.R,
		Name = "Junk Freeze",
		Icon = "❄️"
	}
}

local normalWalkSpeed = 18
local normalJumpPower = 50

humanoid.WalkSpeed = normalWalkSpeed
humanoid.JumpPower = normalJumpPower

local gameStarted = false
local powerFrame = nil
local buttons = {}

-- Wait for game start
local startGameEvent = ReplicatedStorage:WaitForChild("StartGame", 10)
if startGameEvent then
	startGameEvent.OnClientEvent:Connect(function(levelName)
		print("🎮 Game started, creating power-up UI...")
		gameStarted = true
		CreatePowerUpUI()
	end)
else
	warn("⚠️ StartGame event not found!")
	task.wait(3)
	gameStarted = true
	CreatePowerUpUI()
end

-- Create Power-up UI
function CreatePowerUpUI()
	local playerGui = player:WaitForChild("PlayerGui")
	local gameUI = playerGui:WaitForChild("GameUI", 5)
	if not gameUI then
		warn("⚠️ GameUI not found!")
		return
	end

	powerFrame = Instance.new("Frame")
	powerFrame.Name = "PowerFrame"
	powerFrame.Size = UDim2.new(0, 450, 0, 100)
	powerFrame.Position = UDim2.new(0.5, -225, 1, -120)
	powerFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
	powerFrame.BackgroundTransparency = 0.2
	powerFrame.BorderSizePixel = 0
	powerFrame.Parent = gameUI

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 15)
	corner.Parent = powerFrame

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(100, 200, 255)
	stroke.Thickness = 2
	stroke.Parent = powerFrame

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 25)
	title.Position = UDim2.new(0, 0, 0, 5)
	title.Text = "⚡ POWER-UPS ⚡"
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.TextSize = 16
	title.Font = Enum.Font.GothamBold
	title.BackgroundTransparency = 1
	title.Parent = powerFrame

	local buttonData = {
		{power = "SpeedBoost", pos = 0.08, color = Color3.fromRGB(0, 150, 255)},
		{power = "Shield", pos = 0.38, color = Color3.fromRGB(0, 200, 100)},
		{power = "JunkFreeze", pos = 0.68, color = Color3.fromRGB(150, 100, 255)}
	}

	for _, data in ipairs(buttonData) do
		local btn = Instance.new("TextButton")
		btn.Name = data.power
		btn.Size = UDim2.new(0.26, 0, 0, 50)
		btn.Position = UDim2.new(data.pos, 0, 0, 35)
		btn.BackgroundColor3 = data.color
		btn.BorderSizePixel = 0
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 14
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.AutoButtonColor = false
		btn.Parent = powerFrame

		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 10)
		btnCorner.Parent = btn

		local cooldownOverlay = Instance.new("Frame")
		cooldownOverlay.Name = "Cooldown"
		cooldownOverlay.Size = UDim2.new(1, 0, 0, 0)
		cooldownOverlay.Position = UDim2.new(0, 0, 1, 0)
		cooldownOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		cooldownOverlay.BackgroundTransparency = 0.5
		cooldownOverlay.BorderSizePixel = 0
		cooldownOverlay.ZIndex = 2
		cooldownOverlay.Visible = false
		cooldownOverlay.Parent = btn

		local cooldownCorner = Instance.new("UICorner")
		cooldownCorner.CornerRadius = UDim.new(0, 10)
		cooldownCorner.Parent = cooldownOverlay

		local cooldownText = Instance.new("TextLabel")
		cooldownText.Name = "CooldownText"
		cooldownText.Size = UDim2.new(1, 0, 1, 0)
		cooldownText.BackgroundTransparency = 1
		cooldownText.TextColor3 = Color3.fromRGB(255, 255, 255)
		cooldownText.TextSize = 18
		cooldownText.Font = Enum.Font.GothamBold
		cooldownText.ZIndex = 3
		cooldownText.Parent = cooldownOverlay

		buttons[data.power] = {button = btn, overlay = cooldownOverlay, text = cooldownText, color = data.color}

		local powerInfo = PowerUps[data.power]
		btn.Text = string.format("%s %s\n[%s]", powerInfo.Icon, powerInfo.Name, powerInfo.Key.Name)

		btn.MouseButton1Click:Connect(function()
			if data.power == "SpeedBoost" then
				ActivateSpeedBoost()
			elseif data.power == "Shield" then
				ActivateShield()
			elseif data.power == "JunkFreeze" then
				ActivateJunkFreeze()
			end
		end)
	end

	print("✅ Power-up UI created")
end

-- Update Cooldown
local function UpdateButtonCooldown(powerName)
	if not gameStarted or not buttons[powerName] then return end

	local btnData = buttons[powerName]
	local power = PowerUps[powerName]
	if not btnData or not power then return end

	local currentTime = tick()
	local timeSinceUse = currentTime - power.LastUsed
	local remaining = power.Cooldown - timeSinceUse

	if remaining > 0 then
		btnData.overlay.Visible = true
		btnData.text.Text = string.format("%.1f", remaining)
		local progress = timeSinceUse / power.Cooldown
		btnData.overlay.Size = UDim2.new(1, 0, 1 - progress, 0)
		btnData.button.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	else
		btnData.overlay.Visible = false
		btnData.button.BackgroundColor3 = btnData.color
	end
end

-- Speed Boost - FIXED
function ActivateSpeedBoost()
	if not gameStarted then 
		print("⚠️ Game not started")
		return 
	end

	local power = PowerUps.SpeedBoost
	local currentTime = tick()

	if power.Active then 
		print("⚠️ Speed Boost already active")
		return 
	end

	if currentTime - power.LastUsed < power.Cooldown then 
		print("⚠️ Speed Boost on cooldown")
		return 
	end

	power.Active = true
	power.LastUsed = currentTime

	-- Ensure character exists
	if not character or not humanoid or not rootPart then
		character = player.Character
		if character then
			humanoid = character:FindFirstChild("Humanoid")
			rootPart = character:FindFirstChild("HumanoidRootPart")
		end
		if not humanoid or not rootPart then
			print("⚠️ Character not found for Speed Boost")
			power.Active = false
			return
		end
	end

	humanoid.WalkSpeed = normalWalkSpeed * power.Multiplier

	local trail = Instance.new("Trail")
	local attachment0 = Instance.new("Attachment")
	attachment0.Position = Vector3.new(-1, 0, 0)
	attachment0.Parent = rootPart
	local attachment1 = Instance.new("Attachment")
	attachment1.Position = Vector3.new(1, 0, 0)
	attachment1.Parent = rootPart

	trail.Attachment0 = attachment0
	trail.Attachment1 = attachment1
	trail.Color = ColorSequence.new(Color3.fromRGB(0, 200, 255))
	trail.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.3),
		NumberSequenceKeypoint.new(1, 1)
	})
	trail.Lifetime = 0.8
	trail.Parent = rootPart

	print("🏃 Speed Boost ACTIVATED!")

	if buttons.SpeedBoost then
		buttons.SpeedBoost.button.BackgroundColor3 = Color3.fromRGB(100, 255, 255)
	end

	task.wait(power.Duration)
	power.Active = false

	-- Safely restore speed
	if humanoid and humanoid.Parent then
		humanoid.WalkSpeed = normalWalkSpeed
	end

	-- Clean up visual effects
	if trail and trail.Parent then trail:Destroy() end
	if attachment0 and attachment0.Parent then attachment0:Destroy() end
	if attachment1 and attachment1.Parent then attachment1:Destroy() end

	print("✅ Speed Boost ended")
end

-- Shield - FIXED
function ActivateShield()
	if not gameStarted then 
		print("⚠️ Game not started")
		return 
	end

	local power = PowerUps.Shield
	local currentTime = tick()

	if power.Active then 
		print("⚠️ Shield already active")
		return 
	end

	if currentTime - power.LastUsed < power.Cooldown then 
		print("⚠️ Shield on cooldown")
		return 
	end

	power.Active = true
	power.LastUsed = currentTime

	-- Ensure character exists
	if not character or not rootPart then
		character = player.Character
		if character then
			rootPart = character:FindFirstChild("HumanoidRootPart")
		end
		if not rootPart then
			print("⚠️ Character not found for Shield")
			power.Active = false
			return
		end
	end

	local shieldEvent = ReplicatedStorage:FindFirstChild("ShieldStatus")
	if shieldEvent then
		shieldEvent:FireServer(true)
		print("✅ Shield status sent to server")
	else
		warn("⚠️ ShieldStatus event not found!")
	end

	local shield = Instance.new("Part")
	shield.Name = "Shield"
	shield.Size = Vector3.new(8, 8, 8)
	shield.Shape = Enum.PartType.Ball
	shield.Material = Enum.Material.ForceField
	shield.Color = Color3.fromRGB(0, 255, 150)
	shield.Transparency = 0.6
	shield.CanCollide = false
	shield.Anchored = false
	shield.CFrame = rootPart.CFrame
	shield.Parent = character

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = rootPart
	weld.Part1 = shield
	weld.Parent = shield

	print("🛡️ Shield ACTIVATED!")

	if buttons.Shield then
		buttons.Shield.button.BackgroundColor3 = Color3.fromRGB(100, 255, 200)
	end

	task.wait(power.Duration)
	power.Active = false

	if shieldEvent then
		shieldEvent:FireServer(false)
		print("✅ Shield deactivated on server")
	end

	if shield and shield.Parent then
		shield:Destroy()
	end

	print("✅ Shield ended")
end

-- Junk Freeze - FIXED
function ActivateJunkFreeze()
	if not gameStarted then 
		print("⚠️ Game not started")
		return 
	end

	local power = PowerUps.JunkFreeze
	local currentTime = tick()

	if power.Active then 
		print("⚠️ Junk Freeze already active")
		return 
	end

	if currentTime - power.LastUsed < power.Cooldown then 
		print("⚠️ Junk Freeze on cooldown")
		return 
	end

	power.Active = true
	power.LastUsed = currentTime

	-- Ensure character exists
	if not character or not rootPart then
		character = player.Character
		if character then
			rootPart = character:FindFirstChild("HumanoidRootPart")
		end
		if not rootPart then
			print("⚠️ Character not found for Junk Freeze")
			power.Active = false
			return
		end
	end

	local wave = Instance.new("Part")
	wave.Size = Vector3.new(1, 0.5, 1)
	wave.Position = rootPart.Position
	wave.Anchored = true
	wave.CanCollide = false
	wave.Material = Enum.Material.Neon
	wave.Color = Color3.fromRGB(150, 200, 255)
	wave.Transparency = 0.5
	wave.Shape = Enum.PartType.Cylinder
	wave.Orientation = Vector3.new(0, 0, 90)
	wave.Parent = workspace

	TweenService:Create(wave, TweenInfo.new(1), {
		Size = Vector3.new(1, 100, 100),
		Transparency = 1
	}):Play()

	local frozenCount = 0
	local foodSpawns = workspace:FindFirstChild("FoodSpawns")
	if foodSpawns then
		for _, food in pairs(foodSpawns:GetChildren()) do
			if food:IsA("BasePart") then
				local foodType = food:GetAttribute("FoodType")

				-- ✅ ONLY freeze JUNK food
				if foodType == "Junk" and not food:GetAttribute("Frozen") then
					frozenCount = frozenCount + 1
					print("❄️ Freezing JUNK:", food.Name)

					food:SetAttribute("Frozen", true)
					food:SetAttribute("OriginalColor", food.Color)
					food:SetAttribute("OriginalMaterial", food.Material.Name)

					food.Color = Color3.fromRGB(150, 200, 255)
					food.Material = Enum.Material.Ice

					local frozenLabel = Instance.new("BillboardGui")
					frozenLabel.Name = "FrozenLabel"
					frozenLabel.Size = UDim2.new(0, 100, 0, 30)
					frozenLabel.StudsOffset = Vector3.new(0, 5, 0)
					frozenLabel.AlwaysOnTop = true
					frozenLabel.Parent = food

					local frozenText = Instance.new("TextLabel")
					frozenText.Size = UDim2.new(1, 0, 1, 0)
					frozenText.Text = "❄️ FROZEN"
					frozenText.TextColor3 = Color3.fromRGB(150, 220, 255)
					frozenText.TextSize = 18
					frozenText.Font = Enum.Font.GothamBold
					frozenText.BackgroundTransparency = 1
					frozenText.TextStrokeTransparency = 0
					frozenText.Parent = frozenLabel
				end
			end
		end
	end

	print("❄️ Junk Freeze ACTIVATED! Frozen", frozenCount, "junk foods")

	if buttons.JunkFreeze then
		buttons.JunkFreeze.button.BackgroundColor3 = Color3.fromRGB(200, 150, 255)
	end

	task.wait(1)
	if wave and wave.Parent then wave:Destroy() end

	task.wait(power.Duration - 1)
	power.Active = false

	-- Unfreeze junk food
	if foodSpawns then
		for _, food in pairs(foodSpawns:GetChildren()) do
			if food:IsA("BasePart") and food:GetAttribute("Frozen") then
				print("🔓 Unfreezing:", food.Name)

				food:SetAttribute("Frozen", false)

				local origMaterial = food:GetAttribute("OriginalMaterial")
				if origMaterial then
					food.Material = Enum.Material[origMaterial]
				end

				local origColor = food:GetAttribute("OriginalColor")
				if origColor then
					food.Color = origColor
				end

				local frozenLabel = food:FindFirstChild("FrozenLabel")
				if frozenLabel then
					frozenLabel:Destroy()
				end

				food:SetAttribute("OriginalColor", nil)
				food:SetAttribute("OriginalMaterial", nil)
			end
		end
	end

	print("✅ Junk Freeze ended")
end

-- Input Handler
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or not gameStarted then return end

	if input.KeyCode == Enum.KeyCode.Q then
		ActivateSpeedBoost()
	elseif input.KeyCode == Enum.KeyCode.E then
		ActivateShield()
	elseif input.KeyCode == Enum.KeyCode.R then
		ActivateJunkFreeze()
	end
end)

-- Update Cooldowns
RunService.Heartbeat:Connect(function()
	if not gameStarted then return end

	for powerName, _ in pairs(PowerUps) do
		UpdateButtonCooldown(powerName)
	end
end)

-- Handle character respawn
player.CharacterAdded:Connect(function(newChar)
	character = newChar
	humanoid = newChar:WaitForChild("Humanoid")
	rootPart = newChar:WaitForChild("HumanoidRootPart")

	humanoid.WalkSpeed = normalWalkSpeed
	humanoid.JumpPower = normalJumpPower

	print("✅ Character respawned, controller updated")
end)

print("✅ Player Controller ready with FIXED power-ups!")