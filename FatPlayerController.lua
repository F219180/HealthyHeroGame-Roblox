-- FatPlayerController.lua - ENHANCED (OPTIONAL)
-- 📍 StarterPlayer → StarterCharacterScripts → FatPlayerController (LocalScript)
-- ⚠️ THIS IS OPTIONAL - Your current version works fine!

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")

print("🍔 Fat Player Controller loaded (Enhanced)")

local currentEnergy = 100
local currentHealth = 100

-- ⚠️ Body-related warnings ONLY
local warnings = {
	"⚠️ I feel bloated… too much junk food!",
	"⚠️ Oh no… my body is getting FAT!",
	"⚠️ I shouldn't have eaten all that junk!",
	"⚠️ My belly feels heavy… not good!",
	"⚠️ Too many calories… I'm expanding!",
	"⚠️ I need to stop overeating!",
	"⚠️ My body feels stuffed… I'm getting bigger!",
}

-- 🛑 Prevent spam
local isShowingWarning = false
local lastWarningTime = 0
local WARNING_COOLDOWN = 3  -- seconds between warnings

----------------------------------------------------------
-- 🔊 SOUND EFFECTS
----------------------------------------------------------
local fatSound = Instance.new("Sound")
fatSound.SoundId = "rbxassetid://9118822724"  -- Bloating sound
fatSound.Volume = 0.7
fatSound.Parent = player:WaitForChild("PlayerGui")

local stumblingSound = Instance.new("Sound")
stumblingSound.SoundId = "rbxassetid://9120404876"  -- Stumbling/heavy footsteps
stumblingSound.Volume = 0.5
stumblingSound.Parent = player:WaitForChild("PlayerGui")

----------------------------------------------------------
-- 📌 SHOW POPUP (WITH COOLDOWN)
----------------------------------------------------------
local function ShowWarningPopup()
	local currentTime = tick()

	-- Check cooldown
	if isShowingWarning or (currentTime - lastWarningTime) < WARNING_COOLDOWN then
		return
	end

	isShowingWarning = true
	lastWarningTime = currentTime

	local gui = Instance.new("ScreenGui")
	gui.Name = "FatWarningPopup"
	gui.ResetOnSpawn = false
	gui.Parent = player:WaitForChild("PlayerGui")

	fatSound:Play()

	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(0.45, 0.12)
	frame.Position = UDim2.fromScale(0.5, -0.2)
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
	frame.BorderSizePixel = 0
	frame.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 15)
	corner.Parent = frame

	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.TextColor3 = Color3.fromRGB(255, 0, 0)
	text.Text = warnings[math.random(1, #warnings)]
	text.Parent = frame

	-- Slide down animation
	TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
		Position = UDim2.fromScale(0.5, 0.05)
	}):Play()

	-- Shake effect
	task.delay(0.3, function()
		for i = 1, 5 do
			local offset = (i % 2 == 0) and 6 or -6
			frame.Position = UDim2.fromScale(0.5 + offset/600, 0.05)
			task.wait(0.03)
		end
		frame.Position = UDim2.fromScale(0.5, 0.05)
	end)

	-- Remove after 2 seconds
	task.delay(2.5, function()
		if gui then
			TweenService:Create(frame, TweenInfo.new(0.3), {
				Position = UDim2.fromScale(0.5, -0.2),
				BackgroundTransparency = 1
			}):Play()
			TweenService:Create(text, TweenInfo.new(0.3), {
				TextTransparency = 1
			}):Play()
			task.wait(0.3)
			gui:Destroy()
		end
		isShowingWarning = false
	end)
end

----------------------------------------------------------
-- 📌 UPDATE BODY SIZE WITH WALK SPEED PENALTY
----------------------------------------------------------
local normalWalkSpeed = 16
local function UpdateBodySize(energy, health)
	currentEnergy = energy
	currentHealth = health

	local lowestStat = math.min(energy, health)
	print("Lowest stat:", lowestStat)

	if lowestStat < 50 then
		local fatScale = 1 + ((50 - lowestStat) / 50)

		-- Update body proportions
		humanoid.BodyDepthScale.Value = fatScale
		humanoid.BodyWidthScale.Value = fatScale
		humanoid.BodyHeightScale.Value = math.max(0.8, 1 - ((fatScale - 1) * 0.3))

		-- Slow down player when fat
		local speedPenalty = 1 - ((fatScale - 1) * 0.4)  -- Up to 40% slower
		humanoid.WalkSpeed = normalWalkSpeed * math.max(0.6, speedPenalty)

		-- Play stumbling sound occasionally when very fat
		if lowestStat < 30 and not stumblingSound.IsPlaying then
			stumblingSound:Play()
		end

		-- Show warning popup
		ShowWarningPopup()

	else
		-- Normal body size and speed
		humanoid.BodyDepthScale.Value = 1
		humanoid.BodyWidthScale.Value = 1
		humanoid.BodyHeightScale.Value = 1
		humanoid.WalkSpeed = normalWalkSpeed
	end
end

----------------------------------------------------------
-- 📌 EVENTS
----------------------------------------------------------
local updateEvent = ReplicatedStorage:WaitForChild("UpdatePlayerUI", 10)
if updateEvent then
	updateEvent.OnClientEvent:Connect(function(energy, health)
		UpdateBodySize(energy, health)
	end)
end

local startGameEvent = ReplicatedStorage:WaitForChild("StartGame", 10)
if startGameEvent then
	startGameEvent.OnClientEvent:Connect(function()
		UpdateBodySize(100, 100)
	end)
end

print("✅ Enhanced Fat Player Controller ready!")