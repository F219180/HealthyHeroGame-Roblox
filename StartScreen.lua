-- StartScreen.lua - WITH RESTART SUPPORT
-- 📍 StarterPlayer → StarterPlayerScripts → StartScreen (LocalScript)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

print("🖥️ Creating Professional Start Menu with Restart Support")

-- ===== SCREEN GUI =====
local startScreen = Instance.new("ScreenGui")
startScreen.Name = "StartScreen"
startScreen.ResetOnSpawn = false
startScreen.IgnoreGuiInset = true
startScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
startScreen.Enabled = true
startScreen.Parent = playerGui

-- ===== BACKGROUND =====
local background = Instance.new("Frame")
background.Size = UDim2.new(1,0,1,0)
background.Position = UDim2.new(0,0,0,0)
background.BackgroundColor3 = Color3.fromRGB(135,206,250)
background.BorderSizePixel = 0
background.Parent = startScreen

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(135,206,250)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100,180,255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(150,220,255))
})
gradient.Rotation = 45
gradient.Parent = background

-- ===== FLOATING FOOD ICONS =====
local foodEmojis = {"🍎","🍌","🍊","🥕","🥦","🥬","🍔","🍕","🍩","🥤","🍇","🍓","🥗","🍉","🥑"}
for i = 1, 25 do
	local foodLabel = Instance.new("TextLabel")
	foodLabel.Size = UDim2.new(0,60,0,60)
	foodLabel.Position = UDim2.new(math.random(),0,math.random(),0)
	foodLabel.Text = foodEmojis[math.random(1,#foodEmojis)]
	foodLabel.TextSize = math.random(30,50)
	foodLabel.BackgroundTransparency = 1
	foodLabel.TextTransparency = 0.7
	foodLabel.Rotation = math.random(-30,30)
	foodLabel.Parent = background

	task.spawn(function()
		while foodLabel.Parent do
			local randomY = math.random(-50,50)
			TweenService:Create(foodLabel, TweenInfo.new(math.random(3,6), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
				Position = foodLabel.Position + UDim2.new(0,0,0,randomY)
			}):Play()
			task.wait(math.random(3,6))
		end
	end)
end

-- ===== WELCOME SCREEN =====
local welcomeScreen = Instance.new("Frame")
welcomeScreen.Size = UDim2.new(1,0,1,0)
welcomeScreen.BackgroundTransparency = 1
welcomeScreen.Visible = true
welcomeScreen.Parent = background

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,120)
title.Position = UDim2.new(0,0,0.15,0)
title.Text = "HEALTHY HERO"
title.TextColor3 = Color3.fromRGB(255,215,0)
title.TextSize = 72
title.Font = Enum.Font.GothamBlack
title.BackgroundTransparency = 1
title.TextStrokeTransparency = 0
title.TextStrokeColor3 = Color3.fromRGB(50,150,50)
title.Parent = welcomeScreen

-- SUBTITLE
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1,0,0,50)
subtitle.Position = UDim2.new(0,0,0.28,0)
subtitle.Text = "Collect, Learn, Survive!"
subtitle.TextColor3 = Color3.fromRGB(50,50,50)
subtitle.TextSize = 28
subtitle.Font = Enum.Font.GothamMedium
subtitle.BackgroundTransparency = 1
subtitle.Parent = welcomeScreen

-- INFO PANEL
local infoPanel = Instance.new("Frame")
infoPanel.Size = UDim2.new(0,750,0,200)
infoPanel.Position = UDim2.new(0.5,-375,0.42,0)
infoPanel.BackgroundColor3 = Color3.fromRGB(255,255,255)
infoPanel.BackgroundTransparency = 0.1
infoPanel.BorderSizePixel = 0
infoPanel.Parent = welcomeScreen

local infoCorner = Instance.new("UICorner")
infoCorner.CornerRadius = UDim.new(0,20)
infoCorner.Parent = infoPanel

local infoStroke = Instance.new("UIStroke")
infoStroke.Color = Color3.fromRGB(100,200,100)
infoStroke.Thickness = 3
infoStroke.Parent = infoPanel

-- INSTRUCTIONS TEXT (RichText)
local instructions = Instance.new("TextLabel")
instructions.Size = UDim2.new(1,-40,1,-40)
instructions.Position = UDim2.new(0,20,0,20)
instructions.RichText = true
instructions.Text = 
	"GAME MECHANICS:\n\n"..
	"• Collect <b>healthy food energy balls</b> to stay fit and energized.\n"..
	"• Eating too much <b>junk food</b> will make you fat and slow you down.\n"..
	"• Click on any food/energy ball to get <i>information</i> about it.\n"..
	"• Complete the tasks to win the game.\n"..
	"• Two levels: <b>Easy</b> (more healthy items) and <b>Hard</b> (more junk, faster challenges)."
instructions.TextColor3 = Color3.fromRGB(40,40,40)
instructions.TextSize = 20
instructions.Font = Enum.Font.Gotham
instructions.TextWrapped = true
instructions.TextYAlignment = Enum.TextYAlignment.Top
instructions.TextXAlignment = Enum.TextXAlignment.Left
instructions.BackgroundTransparency = 1
instructions.Parent = infoPanel

-- ===== START BUTTON =====
local startButton = Instance.new("TextButton")
startButton.Size = UDim2.new(0,400,0,80)
startButton.Position = UDim2.new(0.5,-200,0.78,0)
startButton.Text = "START"
startButton.TextColor3 = Color3.fromRGB(255,255,255)
startButton.TextSize = 28
startButton.Font = Enum.Font.Gotham
startButton.BackgroundColor3 = Color3.fromRGB(50,200,50)
startButton.BorderSizePixel = 0
startButton.Parent = welcomeScreen

local startCorner = Instance.new("UICorner")
startCorner.CornerRadius = UDim.new(0,20)
startCorner.Parent = startButton

-- ===== HOVER & CLICK SOUNDS =====
local clickSound = Instance.new("Sound")
clickSound.SoundId = "rbxassetid://9118823101"
clickSound.Volume = 0.5
clickSound.Parent = startScreen

local hoverSound = Instance.new("Sound")
hoverSound.SoundId = "rbxassetid://7149519723"
hoverSound.Volume = 0.35
hoverSound.Parent = startScreen

-- HOVER EFFECT FUNCTION
local function AddHoverEffect(button, defaultColor, hoverColor)
	local originalSize = button.Size
	button.MouseEnter:Connect(function()
		hoverSound:Play()
		TweenService:Create(button, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
			BackgroundColor3 = hoverColor,
			Size = originalSize + UDim2.new(0,10,0,5)
		}):Play()
	end)
	button.MouseLeave:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.2), {
			BackgroundColor3 = defaultColor,
			Size = originalSize
		}):Play()
	end)
end
AddHoverEffect(startButton, Color3.fromRGB(50,200,50), Color3.fromRGB(80,255,80))

-- ===== LEVEL SELECTION SCREEN =====
local levelScreen = Instance.new("Frame")
levelScreen.Size = UDim2.new(1,0,1,0)
levelScreen.BackgroundTransparency = 1
levelScreen.Visible = false
levelScreen.Parent = background

-- LEVEL TITLE
local levelTitle = Instance.new("TextLabel")
levelTitle.Size = UDim2.new(1,0,0,80)
levelTitle.Position = UDim2.new(0,0,0.1,0)
levelTitle.Text = "SELECT LEVEL"
levelTitle.TextColor3 = Color3.fromRGB(255,215,0)
levelTitle.TextSize = 48
levelTitle.Font = Enum.Font.GothamBlack
levelTitle.BackgroundTransparency = 1
levelTitle.Parent = levelScreen

-- EASY BUTTON
local easyButton = Instance.new("TextButton")
easyButton.Size = UDim2.new(0,350,0,120)
easyButton.Position = UDim2.new(0.3,-175,0.4,0)
easyButton.BackgroundColor3 = Color3.fromRGB(80,200,120)
easyButton.Text = "EASY"
easyButton.TextSize = 28
easyButton.Font = Enum.Font.GothamMedium
easyButton.TextColor3 = Color3.fromRGB(255,255,255)
easyButton.Parent = levelScreen

local easyCorner = Instance.new("UICorner")
easyCorner.CornerRadius = UDim.new(0,20)
easyCorner.Parent = easyButton

-- HARD BUTTON
local hardButton = Instance.new("TextButton")
hardButton.Size = UDim2.new(0,350,0,120)
hardButton.Position = UDim2.new(0.7,-175,0.4,0)
hardButton.BackgroundColor3 = Color3.fromRGB(220,50,50)
hardButton.Text = "HARD"
hardButton.TextSize = 28
hardButton.Font = Enum.Font.GothamMedium
hardButton.TextColor3 = Color3.fromRGB(255,255,255)
hardButton.Parent = levelScreen

local hardCorner = Instance.new("UICorner")
hardCorner.CornerRadius = UDim.new(0,20)
hardCorner.Parent = hardButton

-- ADD HOVER EFFECTS
AddHoverEffect(easyButton, Color3.fromRGB(80,200,120), Color3.fromRGB(100,255,150))
AddHoverEffect(hardButton, Color3.fromRGB(220,50,50), Color3.fromRGB(255,80,80))

-- ===== RESTART FUNCTION =====
local function ShowStartScreen()
	startScreen.Enabled = true
	welcomeScreen.Visible = true
	levelScreen.Visible = false
end

-- ===== BUTTON CONNECTIONS =====
startButton.MouseButton1Click:Connect(function()
	clickSound:Play()
	welcomeScreen.Visible = false
	levelScreen.Visible = true
end)

easyButton.MouseButton1Click:Connect(function()
	clickSound:Play()
	local selectLevelEvent = ReplicatedStorage:WaitForChild("SelectLevel",5)
	if selectLevelEvent then
		selectLevelEvent:FireServer("Easy")
	end
	startScreen.Enabled = false
end)

hardButton.MouseButton1Click:Connect(function()
	clickSound:Play()
	local selectLevelEvent = ReplicatedStorage:WaitForChild("SelectLevel",5)
	if selectLevelEvent then
		selectLevelEvent:FireServer("Hard")
	end
	startScreen.Enabled = false
end)

-- ===== LISTEN FOR RESTART REQUEST =====
local restartEvent = ReplicatedStorage:WaitForChild("RestartGame", 10)
if restartEvent then
	restartEvent.OnClientEvent:Connect(function()
		print("🔄 Restart requested - showing start screen")
		ShowStartScreen()
	end)
end

print("✅ Professional Start Menu Loaded with Restart Support")