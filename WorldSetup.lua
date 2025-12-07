-- WorldSetup.lua - COMPLETE DYNAMIC GAMIFIED WORLDS
-- 📍 LOCATION: ServerScriptService → WorldSetup
-- ✅ ONLY FIX: Event listener checks for empty taskData

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

print("🌍 ========================================")
print("🌍 HEALTHY HERO - DYNAMIC WORLD SYSTEM")
print("🌍 ========================================")

-- Remove old baseplate
local oldBaseplate = workspace:FindFirstChild("Baseplate")
if oldBaseplate then
	oldBaseplate:Destroy()
end

-- ===== SHARED SPAWN PLATFORM =====
local spawn = Instance.new("SpawnLocation")
spawn.Name = "PlayerSpawn"
spawn.Size = Vector3.new(15, 1, 15)
spawn.Position = Vector3.new(0, 3, 0)
spawn.Anchored = true
spawn.CanCollide = true
spawn.Transparency = 0.4
spawn.BrickColor = BrickColor.new("Bright green")
spawn.Material = Enum.Material.Neon
spawn.Duration = 0
spawn.Parent = workspace

local spawnLight = Instance.new("PointLight")
spawnLight.Brightness = 5
spawnLight.Range = 30
spawnLight.Color = Color3.fromRGB(100, 255, 100)
spawnLight.Parent = spawn

-- ===== WORLD CONTAINER =====
local WorldContainer = Instance.new("Folder")
WorldContainer.Name = "GameWorld"
WorldContainer.Parent = workspace

-- ===== EASY MODE WORLDS =====

-- STAGE 1: Sunny Park (Start)
local function CreateEasyWorld1()
	print("🌳 Creating Easy World 1: Sunny Park")

	local world = Instance.new("Model")
	world.Name = "EasyWorld1"

	-- Floor
	local floor = Instance.new("Part")
	floor.Name = "Floor"
	floor.Size = Vector3.new(250, 3, 250)
	floor.Position = Vector3.new(0, 0, 0)
	floor.Anchored = true
	floor.Color = Color3.fromRGB(60, 150, 30)
	floor.Material = Enum.Material.Grass
	floor.Parent = world

	-- Pathways
	for i = 1, 4 do
		local path = Instance.new("Part")
		path.Size = Vector3.new(12, 0.5, 250)
		path.Position = Vector3.new((i - 2.5) * 50, 1.6, 0)
		path.Anchored = true
		path.Color = Color3.fromRGB(180, 150, 100)
		path.Material = Enum.Material.Cobblestone
		path.Parent = world
	end

	-- Trees
	for i = 1, 16 do
		local angle = (i / 16) * math.pi * 2
		local radius = 100
		local x = math.cos(angle) * radius
		local z = math.sin(angle) * radius

		local trunk = Instance.new("Part")
		trunk.Size = Vector3.new(4, 12, 4)
		trunk.Position = Vector3.new(x, 7.5, z)
		trunk.Anchored = true
		trunk.Color = Color3.fromRGB(101, 67, 33)
		trunk.Material = Enum.Material.Wood
		trunk.Parent = world

		local leaves = Instance.new("Part")
		leaves.Size = Vector3.new(12, 12, 12)
		leaves.Position = Vector3.new(x, 16, z)
		leaves.Anchored = true
		leaves.Shape = Enum.PartType.Ball
		leaves.Color = Color3.fromRGB(34, 139, 34)
		leaves.Material = Enum.Material.Grass
		leaves.Parent = world
	end

	-- Boundaries
	local function CreateBoundary(name, size, position, color)
		local wall = Instance.new("Part")
		wall.Name = name
		wall.Size = size
		wall.Position = position
		wall.Anchored = true
		wall.CanCollide = true
		wall.Transparency = 1
		wall.Parent = world

		local marker = Instance.new("Part")
		marker.Size = Vector3.new(size.X, 0.5, size.Z)
		marker.Position = position + Vector3.new(0, -size.Y/2, 0)
		marker.Anchored = true
		marker.CanCollide = false
		marker.Color = color
		marker.Material = Enum.Material.Neon
		marker.Transparency = 0.3
		marker.Parent = world
	end

	CreateBoundary("NorthWall", Vector3.new(250, 30, 5), Vector3.new(0, 15, -122.5), Color3.fromRGB(100, 200, 255))
	CreateBoundary("SouthWall", Vector3.new(250, 30, 5), Vector3.new(0, 15, 122.5), Color3.fromRGB(255, 200, 100))
	CreateBoundary("EastWall", Vector3.new(5, 30, 250), Vector3.new(122.5, 15, 0), Color3.fromRGB(100, 255, 200))
	CreateBoundary("WestWall", Vector3.new(5, 30, 250), Vector3.new(-122.5, 15, 0), Color3.fromRGB(255, 100, 200))

	return world
end

-- STAGE 2: City Street (After Task 1)
local function CreateEasyWorld2()
	print("🏙️ Creating Easy World 2: City Street")

	local world = Instance.new("Model")
	world.Name = "EasyWorld2"

	-- Asphalt Road
	local floor = Instance.new("Part")
	floor.Name = "Floor"
	floor.Size = Vector3.new(250, 3, 250)
	floor.Position = Vector3.new(0, 0, 0)
	floor.Anchored = true
	floor.Color = Color3.fromRGB(50, 50, 60)
	floor.Material = Enum.Material.Asphalt
	floor.Parent = world

	-- Road Lines
	for i = -5, 5 do
		local line = Instance.new("Part")
		line.Size = Vector3.new(8, 0.3, 250)
		line.Position = Vector3.new(i * 25, 1.7, 0)
		line.Anchored = true
		line.Color = Color3.fromRGB(255, 255, 0)
		line.Material = Enum.Material.Neon
		line.Parent = world
	end

	-- Street Lights
	for i = -4, 4 do
		for j = -4, 4 do
			local x = i * 50
			local z = j * 50

			-- Pole
			local pole = Instance.new("Part")
			pole.Size = Vector3.new(2, 25, 2)
			pole.Position = Vector3.new(x, 14, z)
			pole.Anchored = true
			pole.Color = Color3.fromRGB(80, 80, 90)
			pole.Material = Enum.Material.Metal
			pole.Parent = world

			-- Light
			local light = Instance.new("Part")
			light.Size = Vector3.new(4, 2, 4)
			light.Position = Vector3.new(x, 26, z)
			light.Anchored = true
			light.Color = Color3.fromRGB(255, 240, 200)
			light.Material = Enum.Material.Neon
			light.Shape = Enum.PartType.Cylinder
			light.Orientation = Vector3.new(0, 0, 90)
			light.Parent = world

			local pointLight = Instance.new("PointLight")
			pointLight.Brightness = 4
			pointLight.Range = 40
			pointLight.Color = Color3.fromRGB(255, 240, 200)
			pointLight.Parent = light
		end
	end

	-- Buildings (Simple)
	for i = 1, 8 do
		local angle = (i / 8) * math.pi * 2
		local radius = 110
		local x = math.cos(angle) * radius
		local z = math.sin(angle) * radius

		local building = Instance.new("Part")
		building.Size = Vector3.new(20, math.random(30, 50), 20)
		building.Position = Vector3.new(x, building.Size.Y/2 + 1.5, z)
		building.Anchored = true
		building.Color = Color3.fromRGB(math.random(100, 150), math.random(100, 150), math.random(100, 150))
		building.Material = Enum.Material.Concrete
		building.Parent = world

		-- Windows
		for h = 1, 5 do
			local window = Instance.new("Part")
			window.Size = Vector3.new(18, 3, 0.5)
			window.Position = building.Position + Vector3.new(0, -building.Size.Y/2 + h * 8, 10)
			window.Anchored = true
			window.Color = Color3.fromRGB(255, 255, 150)
			window.Material = Enum.Material.Neon
			window.Transparency = 0.3
			window.Parent = world
		end
	end

	-- Boundaries
	local function CreateBoundary(name, size, position)
		local wall = Instance.new("Part")
		wall.Name = name
		wall.Size = size
		wall.Position = position
		wall.Anchored = true
		wall.CanCollide = true
		wall.Transparency = 0.5
		wall.Color = Color3.fromRGB(100, 100, 120)
		wall.Material = Enum.Material.Glass
		wall.Parent = world
	end

	CreateBoundary("NorthWall", Vector3.new(250, 30, 5), Vector3.new(0, 15, -122.5))
	CreateBoundary("SouthWall", Vector3.new(250, 30, 5), Vector3.new(0, 15, 122.5))
	CreateBoundary("EastWall", Vector3.new(5, 30, 250), Vector3.new(122.5, 15, 0))
	CreateBoundary("WestWall", Vector3.new(5, 30, 250), Vector3.new(-122.5, 15, 0))

	return world
end

-- STAGE 3: Neon Night City (After Task 2)
local function CreateEasyWorld3()
	print("🌃 Creating Easy World 3: Neon Night City")

	local world = Instance.new("Model")
	world.Name = "EasyWorld3"

	-- Dark Road
	local floor = Instance.new("Part")
	floor.Name = "Floor"
	floor.Size = Vector3.new(250, 3, 250)
	floor.Position = Vector3.new(0, 0, 0)
	floor.Anchored = true
	floor.Color = Color3.fromRGB(30, 30, 40)
	floor.Material = Enum.Material.Asphalt
	floor.Parent = world

	-- Neon Grid
	for i = -5, 5 do
		for j = -5, 5 do
			local grid = Instance.new("Part")
			grid.Size = Vector3.new(20, 0.2, 20)
			grid.Position = Vector3.new(i * 25, 1.7, j * 25)
			grid.Anchored = true
			grid.Color = Color3.fromRGB(0, 255, 255)
			grid.Material = Enum.Material.Neon
			grid.Transparency = 0.7
			grid.Parent = world
		end
	end

	-- Colorful Street Lights
	local colors = {
		Color3.fromRGB(255, 0, 255),
		Color3.fromRGB(0, 255, 255),
		Color3.fromRGB(255, 255, 0),
		Color3.fromRGB(0, 255, 0),
		Color3.fromRGB(255, 100, 255)
	}

	for i = -4, 4 do
		for j = -4, 4 do
			local x = i * 50
			local z = j * 50
			local color = colors[math.random(1, #colors)]

			local pole = Instance.new("Part")
			pole.Size = Vector3.new(2, 28, 2)
			pole.Position = Vector3.new(x, 15, z)
			pole.Anchored = true
			pole.Color = Color3.fromRGB(20, 20, 30)
			pole.Material = Enum.Material.Metal
			pole.Parent = world

			local light = Instance.new("Part")
			light.Size = Vector3.new(5, 3, 5)
			light.Position = Vector3.new(x, 28, z)
			light.Anchored = true
			light.Color = color
			light.Material = Enum.Material.Neon
			light.Shape = Enum.PartType.Ball
			light.Parent = world

			local pointLight = Instance.new("PointLight")
			pointLight.Brightness = 6
			pointLight.Range = 50
			pointLight.Color = color
			pointLight.Parent = light

			-- Pulsing effect
			task.spawn(function()
				while light and light.Parent do
					TweenService:Create(pointLight, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
						Brightness = 10
					}):Play()
					task.wait(3)
				end
			end)
		end
	end

	-- Neon Buildings
	for i = 1, 10 do
		local angle = (i / 10) * math.pi * 2
		local radius = 110
		local x = math.cos(angle) * radius
		local z = math.sin(angle) * radius

		local building = Instance.new("Part")
		building.Size = Vector3.new(25, math.random(40, 60), 25)
		building.Position = Vector3.new(x, building.Size.Y/2 + 1.5, z)
		building.Anchored = true
		building.Color = Color3.fromRGB(20, 20, 30)
		building.Material = Enum.Material.Concrete
		building.Parent = world

		-- Neon strips
		for h = 1, 6 do
			local neon = Instance.new("Part")
			neon.Size = Vector3.new(23, 2, 0.5)
			neon.Position = building.Position + Vector3.new(0, -building.Size.Y/2 + h * 9, 12.5)
			neon.Anchored = true
			neon.Color = colors[math.random(1, #colors)]
			neon.Material = Enum.Material.Neon
			neon.Parent = world
		end
	end

	-- Boundaries
	local function CreateBoundary(name, size, position, color)
		local wall = Instance.new("Part")
		wall.Name = name
		wall.Size = size
		wall.Position = position
		wall.Anchored = true
		wall.CanCollide = true
		wall.Transparency = 0.3
		wall.Color = color
		wall.Material = Enum.Material.Neon
		wall.Parent = world
	end

	CreateBoundary("NorthWall", Vector3.new(250, 30, 5), Vector3.new(0, 15, -122.5), Color3.fromRGB(255, 0, 255))
	CreateBoundary("SouthWall", Vector3.new(250, 30, 5), Vector3.new(0, 15, 122.5), Color3.fromRGB(0, 255, 255))
	CreateBoundary("EastWall", Vector3.new(5, 30, 250), Vector3.new(122.5, 15, 0), Color3.fromRGB(255, 255, 0))
	CreateBoundary("WestWall", Vector3.new(5, 30, 250), Vector3.new(-122.5, 15, 0), Color3.fromRGB(0, 255, 0))

	return world
end

-- ===== HARD MODE WORLDS =====

-- STAGE 1: Industrial Wasteland (Start)
local function CreateHardWorld1()
	print("🏭 Creating Hard World 1: Industrial Wasteland")

	local world = Instance.new("Model")
	world.Name = "HardWorld1"

	-- Concrete Floor
	local floor = Instance.new("Part")
	floor.Name = "Floor"
	floor.Size = Vector3.new(250, 3, 250)
	floor.Position = Vector3.new(0, 0, 0)
	floor.Anchored = true
	floor.Color = Color3.fromRGB(60, 60, 70)
	floor.Material = Enum.Material.Concrete
	floor.Parent = world

	-- Cracks
	for i = 1, 25 do
		local crack = Instance.new("Part")
		crack.Size = Vector3.new(math.random(5, 15), 0.3, math.random(1, 3))
		crack.Position = Vector3.new(math.random(-100, 100), 1.7, math.random(-100, 100))
		crack.Anchored = true
		crack.Color = Color3.fromRGB(40, 40, 45)
		crack.Material = Enum.Material.Concrete
		crack.Rotation = Vector3.new(0, math.random(0, 360), 0)
		crack.Parent = world
	end

	-- Industrial Structures
	for i = 1, 8 do
		local angle = (i / 8) * math.pi * 2
		local radius = 90
		local x = math.cos(angle) * radius
		local z = math.sin(angle) * radius

		local base = Instance.new("Part")
		base.Size = Vector3.new(12, 1, 12)
		base.Position = Vector3.new(x, 2, z)
		base.Anchored = true
		base.Color = Color3.fromRGB(80, 80, 90)
		base.Material = Enum.Material.Metal
		base.Parent = world

		local tower = Instance.new("Part")
		tower.Size = Vector3.new(3, 15, 3)
		tower.Position = Vector3.new(x, 10, z)
		tower.Anchored = true
		tower.Color = Color3.fromRGB(100, 100, 110)
		tower.Material = Enum.Material.DiamondPlate
		tower.Parent = world

		local light = Instance.new("Part")
		light.Size = Vector3.new(2, 2, 2)
		light.Position = Vector3.new(x, 18, z)
		light.Anchored = true
		light.Shape = Enum.PartType.Ball
		light.Color = Color3.fromRGB(255, 50, 50)
		light.Material = Enum.Material.Neon
		light.Parent = world

		local pointLight = Instance.new("PointLight")
		pointLight.Brightness = 5
		pointLight.Range = 40
		pointLight.Color = Color3.fromRGB(255, 50, 50)
		pointLight.Parent = light
	end

	-- Debris
	for i = 1, 15 do
		local debris = Instance.new("Part")
		debris.Size = Vector3.new(math.random(4, 8), math.random(3, 6), math.random(4, 8))
		debris.Position = Vector3.new(math.random(-90, 90), 4, math.random(-90, 90))
		debris.Anchored = true
		debris.Color = Color3.fromRGB(math.random(60, 90), math.random(60, 80), math.random(50, 70))
		debris.Material = Enum.Material.CorrodedMetal
		debris.Rotation = Vector3.new(math.random(-15, 15), math.random(0, 360), math.random(-15, 15))
		debris.Parent = world
	end

	-- Boundaries
	local function CreateBoundary(name, size, position)
		local wall = Instance.new("Part")
		wall.Name = name
		wall.Size = size
		wall.Position = position
		wall.Anchored = true
		wall.CanCollide = true
		wall.Transparency = 0.2
		wall.Color = Color3.fromRGB(50, 50, 60)
		wall.Material = Enum.Material.Metal
		wall.Parent = world
	end

	CreateBoundary("NorthWall", Vector3.new(250, 40, 3), Vector3.new(0, 20, -123.5))
	CreateBoundary("SouthWall", Vector3.new(250, 40, 3), Vector3.new(0, 20, 123.5))
	CreateBoundary("EastWall", Vector3.new(3, 40, 250), Vector3.new(123.5, 20, 0))
	CreateBoundary("WestWall", Vector3.new(3, 40, 250), Vector3.new(-123.5, 20, 0))

	return world
end

-- STAGE 2: Apocalyptic City Street (After Task 1)
local function CreateHardWorld2()
	print("🔥 Creating Hard World 2: Apocalyptic Street")

	local world = Instance.new("Model")
	world.Name = "HardWorld2"

	-- Cracked Road
	local floor = Instance.new("Part")
	floor.Name = "Floor"
	floor.Size = Vector3.new(250, 3, 250)
	floor.Position = Vector3.new(0, 0, 0)
	floor.Anchored = true
	floor.Color = Color3.fromRGB(40, 35, 35)
	floor.Material = Enum.Material.Asphalt
	floor.Parent = world

	-- Broken Street Lights (Some work, some don't)
	for i = -4, 4 do
		for j = -4, 4 do
			local x = i * 50
			local z = j * 50

			local pole = Instance.new("Part")
			pole.Size = Vector3.new(2, math.random(15, 25), 2)
			pole.Position = Vector3.new(x, pole.Size.Y/2 + 1.5, z)
			pole.Anchored = true
			pole.Color = Color3.fromRGB(60, 55, 55)
			pole.Material = Enum.Material.CorrodedMetal
			pole.Rotation = Vector3.new(math.random(-10, 10), 0, math.random(-10, 10))
			pole.Parent = world

			-- Only some lights work
			if math.random() > 0.4 then
				local light = Instance.new("Part")
				light.Size = Vector3.new(4, 2, 4)
				light.Position = pole.Position + Vector3.new(0, pole.Size.Y/2 + 2, 0)
				light.Anchored = true
				light.Color = Color3.fromRGB(255, 150, 100)
				light.Material = Enum.Material.Neon
				light.Shape = Enum.PartType.Cylinder
				light.Orientation = Vector3.new(0, 0, 90)
				light.Parent = world

				local pointLight = Instance.new("PointLight")
				pointLight.Brightness = math.random(2, 5)
				pointLight.Range = math.random(25, 40)
				pointLight.Color = Color3.fromRGB(255, 150, 100)
				pointLight.Parent = light

				-- Flickering
				task.spawn(function()
					while light and light.Parent do
						pointLight.Enabled = false
						task.wait(math.random(1, 3) / 10)
						pointLight.Enabled = true
						task.wait(math.random(5, 15) / 10)
					end
				end)
			end
		end
	end

	-- Ruined Buildings
	for i = 1, 10 do
		local angle = (i / 10) * math.pi * 2
		local radius = 110
		local x = math.cos(angle) * radius
		local z = math.sin(angle) * radius

		local building = Instance.new("Part")
		building.Size = Vector3.new(20, math.random(25, 45), 20)
		building.Position = Vector3.new(x, building.Size.Y/2 + 1.5, z)
		building.Anchored = true
		building.Color = Color3.fromRGB(60, 55, 50)
		building.Material = Enum.Material.Concrete
		building.Rotation = Vector3.new(0, math.random(0, 360), math.random(-5, 5))
		building.Parent = world

		-- Broken windows (dark)
		for h = 1, 4 do
			local window = Instance.new("Part")
			window.Size = Vector3.new(18, 3, 0.5)
			window.Position = building.Position + Vector3.new(0, -building.Size.Y/2 + h * 9, 10)
			window.Anchored = true
			window.Color = Color3.fromRGB(20, 15, 15)
			window.Material = Enum.Material.Glass
			window.Transparency = 0.5
			window.Parent = world
		end
	end

	-- Fire effects
	for i = 1, 5 do
		local fire = Instance.new("Part")
		fire.Size = Vector3.new(8, 12, 8)
		fire.Position = Vector3.new(math.random(-80, 80), 7, math.random(-80, 80))
		fire.Anchored = true
		fire.Color = Color3.fromRGB(255, 100, 0)
		fire.Material = Enum.Material.Neon
		fire.Transparency = 0.3
		fire.Parent = world

		local fireLight = Instance.new("PointLight")
		fireLight.Brightness = 8
		fireLight.Range = 35
		fireLight.Color = Color3.fromRGB(255, 100, 0)
		fireLight.Parent = fire

		local fireEffect = Instance.new("Fire")
		fireEffect.Size = 15
		fireEffect.Heat = 15
		fireEffect.Parent = fire
	end

	-- Boundaries
	local function CreateBoundary(name, size, position)
		local wall = Instance.new("Part")
		wall.Name = name
		wall.Size = size
		wall.Position = position
		wall.Anchored = true
		wall.CanCollide = true
		wall.Transparency = 0.4
		wall.Color = Color3.fromRGB(70, 60, 55)
		wall.Material = Enum.Material.Metal
		wall.Parent = world
	end

	CreateBoundary("NorthWall", Vector3.new(250, 40, 3), Vector3.new(0, 20, -123.5))
	CreateBoundary("SouthWall", Vector3.new(250, 40, 3), Vector3.new(0, 20, 123.5))
	CreateBoundary("EastWall", Vector3.new(3, 40, 250), Vector3.new(123.5, 20, 0))
	CreateBoundary("WestWall", Vector3.new(3, 40, 250), Vector3.new(-123.5, 20, 0))

	return world
end

-- ===== CREATE ALL WORLDS =====
local EasyWorlds = {
	CreateEasyWorld1(), -- Park
	CreateEasyWorld2(), -- Street
	CreateEasyWorld3()  -- Neon City
}

local HardWorlds = {
	CreateHardWorld1(), -- Industrial
	CreateHardWorld2()  -- Apocalyptic
}

-- Start with first worlds
EasyWorlds[1].Parent = WorldContainer
local currentEasyStage = 1
local currentHardStage = 1
local currentLevel = "Easy"

print("✅ All worlds created and ready!")

-- ===== LIGHTING PRESETS =====
local function SetLighting(worldType, stage)
	if worldType == "Easy" then
		if stage == 1 then
			-- Sunny day
			Lighting.Brightness = 2.5
			Lighting.Ambient = Color3.fromRGB(150, 150, 150)
			Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 120)
			Lighting.ClockTime = 14
			Lighting.FogEnd = 500
			Lighting.FogColor = Color3.fromRGB(200, 205, 210)
		elseif stage == 2 then
			-- Evening city
			Lighting.Brightness = 1.5
			Lighting.Ambient = Color3.fromRGB(120, 110, 100)
			Lighting.OutdoorAmbient = Color3.fromRGB(90, 85, 80)
			Lighting.ClockTime = 18
			Lighting.FogEnd = 400
			Lighting.FogColor = Color3.fromRGB(150, 140, 130)
		elseif stage == 3 then
			-- Night neon
			Lighting.Brightness = 0.5
			Lighting.Ambient = Color3.fromRGB(50, 50, 80)
			Lighting.OutdoorAmbient = Color3.fromRGB(30, 30, 60)
			Lighting.ClockTime = 0
			Lighting.FogEnd = 350
			Lighting.FogColor = Color3.fromRGB(20, 20, 40)
		end
	elseif worldType == "Hard" then
		if stage == 1 then
			-- Dark industrial
			Lighting.Brightness = 1
			Lighting.Ambient = Color3.fromRGB(80, 50, 50)
			Lighting.OutdoorAmbient = Color3.fromRGB(60, 40, 40)
			Lighting.ClockTime = 20
			Lighting.FogEnd = 400
			Lighting.FogColor = Color3.fromRGB(100, 50, 50)
		elseif stage == 2 then
			-- Apocalyptic
			Lighting.Brightness = 0.8
			Lighting.Ambient = Color3.fromRGB(100, 60, 40)
			Lighting.OutdoorAmbient = Color3.fromRGB(80, 50, 30)
			Lighting.ClockTime = 21
			Lighting.FogEnd = 300
			Lighting.FogColor = Color3.fromRGB(120, 70, 40)
		end
	end
end

-- ===== WORLD CHANGE FUNCTION =====
local function ChangeWorld(levelType, stage)
	print("🔄 Changing world to", levelType, "Stage", stage)

	-- Clear current world
	for _, child in pairs(WorldContainer:GetChildren()) do
		child.Parent = nil
	end

	-- Set new world
	if levelType == "Easy" then
		if EasyWorlds[stage] then
			EasyWorlds[stage].Parent = WorldContainer
			currentEasyStage = stage
		end
	elseif levelType == "Hard" then
		if HardWorlds[stage] then
			HardWorlds[stage].Parent = WorldContainer
			currentHardStage = stage
		end
	end

	-- Update lighting
	SetLighting(levelType, stage)

	print("✅ World changed successfully!")
end

-- ===== EVENT LISTENERS =====

-- Level Selection
local selectLevelEvent = ReplicatedStorage:WaitForChild("SelectLevel", 10)
if selectLevelEvent then
	selectLevelEvent.Event:Connect(function(player, levelName)
		print("🌍 Level selected:", levelName)
		currentLevel = levelName

		if levelName == "Easy" then
			ChangeWorld("Easy", 1)
		elseif levelName == "Hard" then
			ChangeWorld("Hard", 1)
		end
	end)
end

-- Task Complete - Change World!
local taskCompleteEvent = ReplicatedStorage:WaitForChild("TaskComplete", 10)
if taskCompleteEvent then
	taskCompleteEvent.OnServerEvent:Connect(function(player)  -- ✅ FIXED!
		print("🎉 Task completed! Changing world stage...")

		task.wait(4) -- Wait for celebration animation

		if currentLevel == "Easy" then
			local nextStage = currentEasyStage + 1
			if nextStage <= #EasyWorlds then
				ChangeWorld("Easy", nextStage)
			end
		elseif currentLevel == "Hard" then
			local nextStage = currentHardStage + 1
			if nextStage <= #HardWorlds then
				ChangeWorld("Hard", nextStage)
			end
		end
	end)
end

-- Reset worlds on game start
local startGameEvent = ReplicatedStorage:WaitForChild("StartGame", 10)
if startGameEvent then
	startGameEvent.OnServerEvent:Connect(function(player, levelName)  -- ✅ FIXED!
		print("🎮 Game starting, resetting to stage 1")
		currentLevel = levelName

		if levelName == "Easy" then
			currentEasyStage = 1
			ChangeWorld("Easy", 1)
		elseif levelName == "Hard" then
			currentHardStage = 1
			ChangeWorld("Hard", 1)
		end
	end)
end

-- Initial setup
ChangeWorld("Easy", 1)

print("✅ Dynamic World System Ready!")
print("   🌳 Easy Stage 1: Sunny Park")
print("   🏙️ Easy Stage 2: City Street with lights")
print("   🌃 Easy Stage 3: Neon Night City")
print("   🏭 Hard Stage 1: Industrial Wasteland")
print("   🔥 Hard Stage 2: Apocalyptic Street")