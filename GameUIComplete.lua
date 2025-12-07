-- GameUIComplete.lua - FIXED RESTART LOGIC
-- 📍 LOCATION: StarterPlayer → StarterPlayerScripts → GameUIComplete (LocalScript)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

print("🎨 Initializing Perfect Game UI with Fixed Restart...")

-- Wait for events
local updateUIEvent = ReplicatedStorage:WaitForChild("UpdatePlayerUI", 10)
local gameOverEvent = ReplicatedStorage:WaitForChild("GameOver", 10)
local startGameEvent = ReplicatedStorage:WaitForChild("StartGame", 10)
local updateTaskEvent = ReplicatedStorage:WaitForChild("UpdateTask", 10)
local taskCompleteEvent = ReplicatedStorage:WaitForChild("TaskComplete", 10)
local showNutritionEvent = ReplicatedStorage:WaitForChild("ShowNutritionInfo", 10)
local updateTimerEvent = ReplicatedStorage:WaitForChild("UpdateTimer", 10)

-- Create Main UI
local gameUI = Instance.new("ScreenGui")
gameUI.Name = "GameUI"
gameUI.ResetOnSpawn = false
gameUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gameUI.Enabled = false
gameUI.Parent = playerGui

-- ===== LEFT: STATS (Energy + Health) =====
local statsFrame = Instance.new("Frame")
statsFrame.Name = "StatsFrame"
statsFrame.Size = UDim2.new(0, 240, 0, 130)
statsFrame.Position = UDim2.new(0, 15, 0, 15)
statsFrame.BackgroundColor3 = Color3.fromRGB(25, 30, 40)
statsFrame.BackgroundTransparency = 0.2
statsFrame.BorderSizePixel = 0
statsFrame.Parent = gameUI

local statsCorner = Instance.new("UICorner")
statsCorner.CornerRadius = UDim.new(0, 15)
statsCorner.Parent = statsFrame

local statsStroke = Instance.new("UIStroke")
statsStroke.Color = Color3.fromRGB(100, 200, 255)
statsStroke.Thickness = 3
statsStroke.Parent = statsFrame

-- Energy Label
local energyLabel = Instance.new("TextLabel")
energyLabel.Size = UDim2.new(1, -16, 0, 18)
energyLabel.Position = UDim2.new(0, 8, 0, 6)
energyLabel.Text = "⚡ ENERGY"
energyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
energyLabel.TextSize = 14
energyLabel.Font = Enum.Font.GothamBold
energyLabel.BackgroundTransparency = 1
energyLabel.TextXAlignment = Enum.TextXAlignment.Left
energyLabel.Parent = statsFrame

-- Energy Bar
local energyBar = Instance.new("Frame")
energyBar.Size = UDim2.new(1, -16, 0, 24)
energyBar.Position = UDim2.new(0, 8, 0, 28)
energyBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
energyBar.BorderSizePixel = 0
energyBar.Parent = statsFrame

local energyBarCorner = Instance.new("UICorner")
energyBarCorner.CornerRadius = UDim.new(0, 8)
energyBarCorner.Parent = energyBar

local energyFill = Instance.new("Frame")
energyFill.Name = "Fill"
energyFill.Size = UDim2.new(1, 0, 1, 0)
energyFill.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
energyFill.BorderSizePixel = 0
energyFill.Parent = energyBar

local energyFillCorner = Instance.new("UICorner")
energyFillCorner.CornerRadius = UDim.new(0, 8)
energyFillCorner.Parent = energyFill

local energyText = Instance.new("TextLabel")
energyText.Size = UDim2.new(1, 0, 1, 0)
energyText.Text = "100/100"
energyText.TextColor3 = Color3.fromRGB(255, 255, 255)
energyText.TextSize = 16
energyText.Font = Enum.Font.GothamBlack
energyText.BackgroundTransparency = 1
energyText.ZIndex = 2
energyText.TextStrokeTransparency = 0.5
energyText.Parent = energyBar

-- Health Label
local healthLabel = Instance.new("TextLabel")
healthLabel.Size = UDim2.new(1, -16, 0, 18)
healthLabel.Position = UDim2.new(0, 8, 0, 58)
healthLabel.Text = "❤️ HEALTH"
healthLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
healthLabel.TextSize = 14
healthLabel.Font = Enum.Font.GothamBold
healthLabel.BackgroundTransparency = 1
healthLabel.TextXAlignment = Enum.TextXAlignment.Left
healthLabel.Parent = statsFrame

-- Health Bar
local healthBar = Instance.new("Frame")
healthBar.Size = UDim2.new(1, -16, 0, 24)
healthBar.Position = UDim2.new(0, 8, 0, 80)
healthBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
healthBar.BorderSizePixel = 0
healthBar.Parent = statsFrame

local healthBarCorner = Instance.new("UICorner")
healthBarCorner.CornerRadius = UDim.new(0, 8)
healthBarCorner.Parent = healthBar

local healthFill = Instance.new("Frame")
healthFill.Name = "Fill"
healthFill.Size = UDim2.new(1, 0, 1, 0)
healthFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
healthFill.BorderSizePixel = 0
healthFill.Parent = healthBar

local healthFillCorner = Instance.new("UICorner")
healthFillCorner.CornerRadius = UDim.new(0, 8)
healthFillCorner.Parent = healthFill

local healthText = Instance.new("TextLabel")
healthText.Size = UDim2.new(1, 0, 1, 0)
healthText.Text = "100/100"
healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
healthText.TextSize = 16
healthText.Font = Enum.Font.GothamBlack
healthText.BackgroundTransparency = 1
healthText.ZIndex = 2
healthText.TextStrokeTransparency = 0.5
healthText.Parent = healthBar

-- ===== CENTER: TASK =====
local taskFrame = Instance.new("Frame")
taskFrame.Name = "TaskFrame"
taskFrame.Size = UDim2.new(0, 380, 0, 100)
taskFrame.Position = UDim2.new(0.5, -190, 0, 15)
taskFrame.BackgroundColor3 = Color3.fromRGB(25, 30, 40)
taskFrame.BackgroundTransparency = 0.2
taskFrame.BorderSizePixel = 0
taskFrame.Visible = false
taskFrame.Parent = gameUI

local taskCorner = Instance.new("UICorner")
taskCorner.CornerRadius = UDim.new(0, 15)
taskCorner.Parent = taskFrame

local taskStroke = Instance.new("UIStroke")
taskStroke.Color = Color3.fromRGB(255, 200, 100)
taskStroke.Thickness = 3
taskStroke.Parent = taskFrame

local taskTitle = Instance.new("TextLabel")
taskTitle.Size = UDim2.new(1, -16, 0, 20)
taskTitle.Position = UDim2.new(0, 8, 0, 6)
taskTitle.Text = "📋 CURRENT TASK"
taskTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
taskTitle.TextSize = 14
taskTitle.Font = Enum.Font.GothamBlack
taskTitle.BackgroundTransparency = 1
taskTitle.TextXAlignment = Enum.TextXAlignment.Left
taskTitle.Parent = taskFrame

local taskName = Instance.new("TextLabel")
taskName.Name = "TaskName"
taskName.Size = UDim2.new(1, -16, 0, 22)
taskName.Position = UDim2.new(0, 8, 0, 28)
taskName.Text = "🥕 Vitamin A Hunter"
taskName.TextColor3 = Color3.fromRGB(255, 200, 100)
taskName.TextSize = 15
taskName.Font = Enum.Font.GothamBold
taskName.BackgroundTransparency = 1
taskName.TextXAlignment = Enum.TextXAlignment.Left
taskName.Parent = taskFrame

local taskDescription = Instance.new("TextLabel")
taskDescription.Name = "TaskDesc"
taskDescription.Size = UDim2.new(1, -16, 0, 18)
taskDescription.Position = UDim2.new(0, 8, 0, 52)
taskDescription.Text = "Collect 5 foods rich in Vitamin A"
taskDescription.TextColor3 = Color3.fromRGB(200, 200, 200)
taskDescription.TextSize = 12
taskDescription.Font = Enum.Font.Gotham
taskDescription.BackgroundTransparency = 1
taskDescription.TextXAlignment = Enum.TextXAlignment.Left
taskDescription.Parent = taskFrame

local taskProgress = Instance.new("TextLabel")
taskProgress.Name = "TaskProgress"
taskProgress.Size = UDim2.new(1, -16, 0, 20)
taskProgress.Position = UDim2.new(0, 8, 0, 72)
taskProgress.Text = "Progress: 0/5"
taskProgress.TextColor3 = Color3.fromRGB(100, 255, 150)
taskProgress.TextSize = 13
taskProgress.Font = Enum.Font.GothamBold
taskProgress.BackgroundTransparency = 1
taskProgress.TextXAlignment = Enum.TextXAlignment.Left
taskProgress.Parent = taskFrame

-- ===== RIGHT: SCORE + TIMER =====
local scoreFrame = Instance.new("Frame")
scoreFrame.Name = "ScoreFrame"
scoreFrame.Size = UDim2.new(0, 180, 0, 130)
scoreFrame.Position = UDim2.new(1, -195, 0, 15)
scoreFrame.BackgroundColor3 = Color3.fromRGB(25, 30, 40)
scoreFrame.BackgroundTransparency = 0.2
scoreFrame.BorderSizePixel = 0
scoreFrame.Parent = gameUI

local scoreCorner = Instance.new("UICorner")
scoreCorner.CornerRadius = UDim.new(0, 15)
scoreCorner.Parent = scoreFrame

local scoreStroke = Instance.new("UIStroke")
scoreStroke.Color = Color3.fromRGB(255, 215, 0)
scoreStroke.Thickness = 3
scoreStroke.Parent = scoreFrame

local scoreIcon = Instance.new("TextLabel")
scoreIcon.Size = UDim2.new(1, 0, 0, 30)
scoreIcon.Position = UDim2.new(0, 0, 0, 8)
scoreIcon.Text = "🏆"
scoreIcon.TextSize = 28
scoreIcon.BackgroundTransparency = 1
scoreIcon.Parent = scoreFrame

local scoreLabel = Instance.new("TextLabel")
scoreLabel.Size = UDim2.new(1, 0, 0, 22)
scoreLabel.Position = UDim2.new(0, 0, 0, 40)
scoreLabel.Text = "SCORE"
scoreLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
scoreLabel.TextSize = 14
scoreLabel.Font = Enum.Font.GothamBold
scoreLabel.BackgroundTransparency = 1
scoreLabel.Parent = scoreFrame

local scoreValue = Instance.new("TextLabel")
scoreValue.Name = "Value"
scoreValue.Size = UDim2.new(1, 0, 0, 32)
scoreValue.Position = UDim2.new(0, 0, 0, 60)
scoreValue.Text = "0"
scoreValue.TextColor3 = Color3.fromRGB(255, 255, 100)
scoreValue.TextSize = 32
scoreValue.Font = Enum.Font.GothamBlack
scoreValue.BackgroundTransparency = 1
scoreValue.TextStrokeTransparency = 0.5
scoreValue.Parent = scoreFrame

-- Timer (for Hard mode)
local timerLabel = Instance.new("TextLabel")
timerLabel.Name = "Timer"
timerLabel.Size = UDim2.new(1, 0, 0, 24)
timerLabel.Position = UDim2.new(0, 0, 1, -30)
timerLabel.Text = "⏱️ 2:00"
timerLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
timerLabel.TextSize = 18
timerLabel.Font = Enum.Font.GothamBlack
timerLabel.BackgroundTransparency = 1
timerLabel.Visible = false
timerLabel.Parent = scoreFrame

-- ===== BADGE/REWARD NOTIFICATION =====
local badgeFrame = Instance.new("Frame")
badgeFrame.Name = "BadgeFrame"
badgeFrame.Size = UDim2.new(0, 450, 0, 180)
badgeFrame.Position = UDim2.new(0.5, -225, -0.3, 0)
badgeFrame.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
badgeFrame.BorderSizePixel = 0
badgeFrame.Visible = false
badgeFrame.ZIndex = 300
badgeFrame.Parent = gameUI

local badgeCorner = Instance.new("UICorner")
badgeCorner.CornerRadius = UDim.new(0, 20)
badgeCorner.Parent = badgeFrame

local badgeStroke = Instance.new("UIStroke")
badgeStroke.Color = Color3.fromRGB(255, 255, 255)
badgeStroke.Thickness = 4
badgeStroke.Parent = badgeFrame

local badgeIcon = Instance.new("TextLabel")
badgeIcon.Name = "BadgeIcon"
badgeIcon.Size = UDim2.new(0, 100, 0, 100)
badgeIcon.Position = UDim2.new(0, 20, 0.5, -50)
badgeIcon.Text = "🏅"
badgeIcon.TextSize = 70
badgeIcon.BackgroundTransparency = 1
badgeIcon.ZIndex = 301
badgeIcon.Parent = badgeFrame

local badgeText = Instance.new("TextLabel")
badgeText.Name = "BadgeText"
badgeText.Size = UDim2.new(1, -140, 1, -20)
badgeText.Position = UDim2.new(0, 130, 0, 10)
badgeText.Text = "🎉 TASK COMPLETE!\n\nVitamin A Hunter\n+100 Points!"
badgeText.TextColor3 = Color3.fromRGB(255, 255, 255)
badgeText.TextSize = 20
badgeText.Font = Enum.Font.GothamBlack
badgeText.TextWrapped = true
badgeText.TextYAlignment = Enum.TextYAlignment.Top
badgeText.BackgroundTransparency = 1
badgeText.ZIndex = 301
badgeText.Parent = badgeFrame

local badgeMessage = Instance.new("TextLabel")
badgeMessage.Name = "BadgeMessage"
badgeMessage.Size = UDim2.new(1, -140, 0, 50)
badgeMessage.Position = UDim2.new(0, 130, 1, -60)
badgeMessage.Text = "Great! Vitamin A keeps your eyes healthy!"
badgeMessage.TextColor3 = Color3.fromRGB(255, 255, 200)
badgeMessage.TextSize = 14
badgeMessage.Font = Enum.Font.Gotham
badgeMessage.TextWrapped = true
badgeMessage.BackgroundTransparency = 1
badgeMessage.ZIndex = 301
badgeMessage.Parent = badgeFrame

-- ===== NUTRITION INFO PANEL =====
local nutritionFrame = Instance.new("Frame")
nutritionFrame.Name = "NutritionFrame"
nutritionFrame.Size = UDim2.new(0, 400, 0, 500)
nutritionFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
nutritionFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
nutritionFrame.BorderSizePixel = 0
nutritionFrame.Visible = false
nutritionFrame.ZIndex = 150
nutritionFrame.Parent = gameUI

local nutritionCorner = Instance.new("UICorner")
nutritionCorner.CornerRadius = UDim.new(0, 20)
nutritionCorner.Parent = nutritionFrame

local nutritionStroke = Instance.new("UIStroke")
nutritionStroke.Color = Color3.fromRGB(100, 200, 255)
nutritionStroke.Thickness = 3
nutritionStroke.Parent = nutritionFrame

local nutritionTitle = Instance.new("TextLabel")
nutritionTitle.Size = UDim2.new(1, -40, 0, 60)
nutritionTitle.Position = UDim2.new(0, 20, 0, 15)
nutritionTitle.Text = "🍎 NUTRITION FACTS 🍎"
nutritionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
nutritionTitle.TextSize = 28
nutritionTitle.Font = Enum.Font.GothamBlack
nutritionTitle.BackgroundTransparency = 1
nutritionTitle.ZIndex = 151
nutritionTitle.Parent = nutritionFrame

local nutritionScroll = Instance.new("ScrollingFrame")
nutritionScroll.Size = UDim2.new(1, -40, 1, -150)
nutritionScroll.Position = UDim2.new(0, 20, 0, 85)
nutritionScroll.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
nutritionScroll.BorderSizePixel = 0
nutritionScroll.ScrollBarThickness = 8
nutritionScroll.ZIndex = 151
nutritionScroll.Parent = nutritionFrame

local nutritionScrollCorner = Instance.new("UICorner")
nutritionScrollCorner.CornerRadius = UDim.new(0, 10)
nutritionScrollCorner.Parent = nutritionScroll

local nutritionText = Instance.new("TextLabel")
nutritionText.Name = "InfoText"
nutritionText.Size = UDim2.new(1, -20, 0, 300)
nutritionText.Position = UDim2.new(0, 10, 0, 10)
nutritionText.Text = ""
nutritionText.TextColor3 = Color3.fromRGB(255, 255, 255)
nutritionText.TextSize = 20
nutritionText.Font = Enum.Font.Gotham
nutritionText.TextWrapped = true
nutritionText.TextYAlignment = Enum.TextYAlignment.Top
nutritionText.BackgroundTransparency = 1
nutritionText.ZIndex = 152
nutritionText.Parent = nutritionScroll

local nutritionClose = Instance.new("TextButton")
nutritionClose.Size = UDim2.new(0, 150, 0, 50)
nutritionClose.Position = UDim2.new(0.5, -75, 1, -65)
nutritionClose.Text = "✓ GOT IT!"
nutritionClose.TextColor3 = Color3.fromRGB(255, 255, 255)
nutritionClose.TextSize = 22
nutritionClose.Font = Enum.Font.GothamBold
nutritionClose.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
nutritionClose.BorderSizePixel = 0
nutritionClose.ZIndex = 151
nutritionClose.Parent = nutritionFrame

local nutritionCloseCorner = Instance.new("UICorner")
nutritionCloseCorner.CornerRadius = UDim.new(0, 12)
nutritionCloseCorner.Parent = nutritionClose

-- ===== GAME OVER SCREEN =====
local gameOverFrame = Instance.new("Frame")
gameOverFrame.Name = "GameOverFrame"
gameOverFrame.Size = UDim2.new(1, 0, 1, 0)
gameOverFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
gameOverFrame.BackgroundTransparency = 0.5
gameOverFrame.BorderSizePixel = 0
gameOverFrame.Visible = false
gameOverFrame.ZIndex = 200
gameOverFrame.Parent = gameUI

local gameOverPanel = Instance.new("Frame")
gameOverPanel.Size = UDim2.new(0, 500, 0, 400)
gameOverPanel.Position = UDim2.new(0.5, -250, 0.5, -200)
gameOverPanel.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
gameOverPanel.BorderSizePixel = 0
gameOverPanel.ZIndex = 201
gameOverPanel.Parent = gameOverFrame

local gameOverCorner = Instance.new("UICorner")
gameOverCorner.CornerRadius = UDim.new(0, 20)
gameOverCorner.Parent = gameOverPanel

local gameOverTitle = Instance.new("TextLabel")
gameOverTitle.Size = UDim2.new(1, 0, 0, 80)
gameOverTitle.Position = UDim2.new(0, 0, 0, 30)
gameOverTitle.Text = "GAME OVER!"
gameOverTitle.TextColor3 = Color3.fromRGB(255, 100, 100)
gameOverTitle.TextSize = 48
gameOverTitle.Font = Enum.Font.GothamBlack
gameOverTitle.BackgroundTransparency = 1
gameOverTitle.ZIndex = 202
gameOverTitle.Parent = gameOverPanel

local gameOverMessage = Instance.new("TextLabel")
gameOverMessage.Name = "Message"
gameOverMessage.Size = UDim2.new(1, -40, 0, 100)
gameOverMessage.Position = UDim2.new(0, 20, 0, 130)
gameOverMessage.Text = "Your stats reached zero!"
gameOverMessage.TextColor3 = Color3.fromRGB(255, 255, 255)
gameOverMessage.TextSize = 22
gameOverMessage.Font = Enum.Font.Gotham
gameOverMessage.TextWrapped = true
gameOverMessage.BackgroundTransparency = 1
gameOverMessage.ZIndex = 202
gameOverMessage.Parent = gameOverPanel

local finalScore = Instance.new("TextLabel")
finalScore.Name = "FinalScore"
finalScore.Size = UDim2.new(1, 0, 0, 60)
finalScore.Position = UDim2.new(0, 0, 0, 240)
finalScore.Text = "⭐ FINAL SCORE: 0"
finalScore.TextColor3 = Color3.fromRGB(255, 255, 100)
finalScore.TextSize = 32
finalScore.Font = Enum.Font.GothamBlack
finalScore.BackgroundTransparency = 1
finalScore.ZIndex = 202
finalScore.Parent = gameOverPanel

local restartButton = Instance.new("TextButton")
restartButton.Size = UDim2.new(0, 200, 0, 50)
restartButton.Position = UDim2.new(0.5, -100, 1, -80)
restartButton.Text = "🔄 PLAY AGAIN"
restartButton.TextColor3 = Color3.fromRGB(255, 255, 255)
restartButton.TextSize = 20
restartButton.Font = Enum.Font.GothamBold
restartButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
restartButton.BorderSizePixel = 0
restartButton.ZIndex = 202
restartButton.Parent = gameOverPanel

local restartCorner = Instance.new("UICorner")
restartCorner.CornerRadius = UDim.new(0, 12)
restartCorner.Parent = restartButton

-- ===== FUNCTIONS =====

local function UpdateStats(energy, health, score)
	energy = math.max(0, math.min(100, energy))
	health = math.max(0, math.min(100, health))

	energyFill.Size = UDim2.new(energy / 100, 0, 1, 0)
	energyText.Text = math.floor(energy) .. "/100"

	healthFill.Size = UDim2.new(health / 100, 0, 1, 0)
	healthText.Text = math.floor(health) .. "/100"

	scoreValue.Text = tostring(score)

	if energy < 30 then
		energyFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
	else
		energyFill.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
	end

	if health < 30 then
		healthFill.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
	else
		healthFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
	end
end

local function UpdateTimer(timeRemaining)
	timerLabel.Visible = true
	local minutes = math.floor(timeRemaining / 60)
	local seconds = timeRemaining % 60
	timerLabel.Text = string.format("⏱️ %d:%02d", minutes, seconds)

	if timeRemaining <= 30 then
		timerLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
	else
		timerLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
	end
end

local function UpdateTask(taskData)
	taskFrame.Visible = true
	taskName.Text = taskData.icon .. " " .. taskData.name
	taskDescription.Text = taskData.description

	if taskData.type == "NoJunk" then
		taskProgress.Text = "Don't eat junk food!"
	else
		taskProgress.Text = "Progress: " .. taskData.progress .. "/" .. taskData.required
	end
end

local function ShowTaskComplete(data)
	badgeText.Text = "🎉 TASK COMPLETE!\n\n" .. data.name .. "\n+" .. data.reward .. " Points!"
	badgeMessage.Text = data.message

	badgeFrame.Visible = true
	badgeFrame.Position = UDim2.new(0.5, -225, -0.3, 0)

	TweenService:Create(badgeFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back), {
		Position = UDim2.new(0.5, -225, 0, 160)
	}):Play()

	task.wait(4)

	TweenService:Create(badgeFrame, TweenInfo.new(0.4), {
		Position = UDim2.new(0.5, -225, -0.3, 0)
	}):Play()

	task.wait(0.4)
	badgeFrame.Visible = false
end

local function ShowNutrition(infoText, isHealthy)
	nutritionText.Text = infoText

	local textBounds = nutritionText.TextBounds.Y
	nutritionText.Size = UDim2.new(1, -20, 0, math.max(300, textBounds + 20))
	nutritionScroll.CanvasSize = UDim2.new(0, 0, 0, textBounds + 40)

	if isHealthy then
		nutritionStroke.Color = Color3.fromRGB(100, 255, 150)
		nutritionTitle.Text = "✅ HEALTHY FOOD INFO ✅"
		nutritionTitle.TextColor3 = Color3.fromRGB(100, 255, 150)
		nutritionClose.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
	else
		nutritionStroke.Color = Color3.fromRGB(255, 100, 100)
		nutritionTitle.Text = "⚠️ JUNK FOOD WARNING ⚠️"
		nutritionTitle.TextColor3 = Color3.fromRGB(255, 100, 100)
		nutritionClose.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	end

	nutritionFrame.Visible = true
	nutritionFrame.Position = UDim2.new(0.5, -200, -0.5, -250)

	TweenService:Create(nutritionFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
		Position = UDim2.new(0.5, -200, 0.5, -250)
	}):Play()
end

local function HideNutrition()
	TweenService:Create(nutritionFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
		Position = UDim2.new(0.5, -200, 1.5, -250)
	}):Play()

	task.wait(0.3)
	nutritionFrame.Visible = false
end

local function ShowGameOver(score, message)
	gameOverMessage.Text = message
	finalScore.Text = "⭐ FINAL SCORE: " .. score
	gameOverFrame.Visible = true

	-- Check if victory or defeat
	if message:find("VICTORY") or message:find("COMPLETE") then
		gameOverTitle.Text = "🎉 VICTORY! 🎉"
		gameOverTitle.TextColor3 = Color3.fromRGB(100, 255, 100)
	else
		gameOverTitle.Text = "GAME OVER!"
		gameOverTitle.TextColor3 = Color3.fromRGB(255, 100, 100)
	end

	gameOverPanel.Position = UDim2.new(0.5, -250, -0.5, -200)
	TweenService:Create(gameOverPanel, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
		Position = UDim2.new(0.5, -250, 0.5, -200)
	}):Play()
end

-- ===== EVENT CONNECTIONS =====

if startGameEvent then
	startGameEvent.OnClientEvent:Connect(function(levelName)
		print("🎮 Game started:", levelName)
		gameUI.Enabled = true
		gameOverFrame.Visible = false
		taskFrame.Visible = false
		timerLabel.Visible = false
		UpdateStats(100, 100, 0)
	end)
end

if updateUIEvent then
	updateUIEvent.OnClientEvent:Connect(UpdateStats)
end

if updateTimerEvent then
	updateTimerEvent.OnClientEvent:Connect(UpdateTimer)
end

if updateTaskEvent then
	updateTaskEvent.OnClientEvent:Connect(UpdateTask)
end

if taskCompleteEvent then
	taskCompleteEvent.OnClientEvent:Connect(ShowTaskComplete)
end

if showNutritionEvent then
	showNutritionEvent.OnClientEvent:Connect(ShowNutrition)
end

if gameOverEvent then
	gameOverEvent.OnClientEvent:Connect(ShowGameOver)
end

nutritionClose.MouseButton1Click:Connect(HideNutrition)

-- ✅ FIXED: Restart goes back to start screen instead of just reloading
restartButton.MouseButton1Click:Connect(function()
	print("🔄 Restart button clicked")

	-- Hide game over and game UI
	gameOverFrame.Visible = false
	gameUI.Enabled = false

	-- Reset character to spawn
	if player.Character then
		local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
		if rootPart then
			rootPart.CFrame = CFrame.new(0, 5, 0)
			rootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		end

		-- Reset character size
		local humanoid = player.Character:FindFirstChild("Humanoid")
		if humanoid then
			humanoid.BodyDepthScale.Value = 1
			humanoid.BodyWidthScale.Value = 1
			humanoid.BodyHeightScale.Value = 1
		end
	end

	-- Show start screen
	local startScreen = playerGui:FindFirstChild("StartScreen")
	if startScreen then
		startScreen.Enabled = true
		print("✅ Start screen shown")
	else
		warn("⚠️ StartScreen not found!")
	end
end)

print("✅ Clean Game UI Ready with Fixed Restart!")