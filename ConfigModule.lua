--!strict
-- Shared settings, themes and cleanup for ArsenalUniversal

local Players          = game:GetService("Players")
local Lighting         = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera      = workspace.CurrentCamera

local Config = {}

-- =========================================================
--  SETTINGS & THEMES
-- =========================================================

Config.Settings = {
	Aimbot = {
		Enabled = true,
		SilentAim = true,
		Smoothness = 0.08,
		FOV = 180,
		ShowFOV = true,
		TeamCheck = true,
		TargetPart = "Head",
	},

	Visuals = {
		ESP = true,
		Boxes = true,
		Names = true,
		Tracers = true,
		BulletTracers = true,
		NightMode = false,
		FieldOfView = 70,
	},

	Menu = {
		Visible = true,
		ToggleKey = Enum.KeyCode.Insert,
		Theme = "purpleGlow", -- "default" or "purpleGlow"
	},
}

Config.Themes = {
	default = {
		Background = Color3.fromRGB(20, 20, 24),
		Secondary = Color3.fromRGB(24, 24, 30),
		Accent = Color3.fromRGB(0, 170, 255),
		AccentSoft = Color3.fromRGB(0, 120, 255),
		Text = Color3.fromRGB(255, 255, 255),
		DarkText = Color3.fromRGB(150, 150, 160),
		Border = Color3.fromRGB(40, 40, 50),
		Hover = Color3.fromRGB(45, 45, 55),
		GradientTop = Color3.fromRGB(15, 15, 20),
		GradientBot = Color3.fromRGB(5, 5, 8),
		Font = Enum.Font.GothamMedium,
		TitleFont = Enum.Font.GothamBold,
	},

	purpleGlow = {
		Background = Color3.fromRGB(8, 8, 12),
		Secondary = Color3.fromRGB(14, 10, 22),
		Accent = Color3.fromRGB(180, 60, 255),
		AccentSoft = Color3.fromRGB(120, 40, 220),
		Text = Color3.fromRGB(255, 255, 255),
		DarkText = Color3.fromRGB(140, 140, 160),
		Border = Color3.fromRGB(50, 30, 80),
		Hover = Color3.fromRGB(40, 24, 70),
		GradientTop = Color3.fromRGB(10, 0, 20),
		GradientBot = Color3.fromRGB(0, 0, 0),
		Font = Enum.Font.GothamMedium,
		TitleFont = Enum.Font.GothamBold,
	},
}

function Config.CurrentTheme()
	return Config.Themes[Config.Settings.Menu.Theme] or Config.Themes.purpleGlow
end

-- =========================================================
--  ENVIRONMENT SNAPSHOT & HELPERS
-- =========================================================

Config.OriginalLighting = {
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	Ambient = Lighting.Ambient,
}

Config.OriginalFOV = Camera.FieldOfView

Config.DefaultWalkSpeed = 16
Config.DefaultJumpPower = 50

function Config.UpdateMovementDefaults()
	local char = LocalPlayer.Character
	if not char then
		return
	end

	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then
		return
	end

	Config.DefaultWalkSpeed = hum.WalkSpeed
	Config.DefaultJumpPower = hum.JumpPower
end

Config.UpdateMovementDefaults()
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1)
	Config.UpdateMovementDefaults()
end)

function Config.IsAlive(player: Player?): boolean
	if not player then
		return false
	end

	local char = player.Character
	if not char then
		return false
	end

	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then
		return false
	end

	return char:FindFirstChild("HumanoidRootPart") ~= nil
end

-- =========================================================
--  GLOBAL CLEANUP REGISTRY
-- =========================================================

Config.Connections = {}
Config.Drawings = {}
Config.BulletTracerDrawings = {}

function Config.AddConnection(conn: RBXScriptConnection)
	table.insert(Config.Connections, conn)
end

function Config.AddDrawing(obj: any)
	table.insert(Config.Drawings, obj)
end

function Config.AddBulletTracerDrawing(obj: any)
	table.insert(Config.BulletTracerDrawings, obj)
end

function Config.FullCleanup()
	local Settings = Config.Settings

	Settings.Aimbot.Enabled = false
	Settings.Visuals.ESP = false
	Settings.Visuals.BulletTracers = false

	for _, c in ipairs(Config.Connections) do
		if c and c.Disconnect then
			pcall(function()
				c:Disconnect()
			end)
		end
	end

	for _, d in ipairs(Config.Drawings) do
		if d and d.Remove then
			pcall(function()
				d:Remove()
			end)
		end
	end

	for _, d in ipairs(Config.BulletTracerDrawings) do
		if d and d.Remove then
			pcall(function()
				d:Remove()
			end)
		end
	end

	Lighting.Brightness = Config.OriginalLighting.Brightness
	Lighting.ClockTime = Config.OriginalLighting.ClockTime
	Lighting.Ambient = Config.OriginalLighting.Ambient
	Camera.FieldOfView = Config.OriginalFOV
end

return Config

