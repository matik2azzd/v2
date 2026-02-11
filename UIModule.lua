--!strict
-- Loader and tabbed menu UI for ArsenalUniversal

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")

local Config = require(script.Parent:WaitForChild("ConfigModule"))

local UI = {}

local Settings = Config.Settings

-- =========================================================
--  LOADER
-- =========================================================

local function createLoaderGui(guiParent: Instance, title: string)
	local theme = Config.CurrentTheme()

	local loaderGui = Instance.new("ScreenGui")
	loaderGui.Name = "ArsenalUniversalLoader"
	loaderGui.Parent = guiParent
	loaderGui.IgnoreGuiInset = true
	loaderGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

	local main = Instance.new("Frame")
	main.Name = "Main"
	main.Size = UDim2.new(0, 360, 0, 210)
	main.Position = UDim2.new(0.5, -180, 0.5, -105)
	main.BackgroundColor3 = theme.Background
	main.BorderSizePixel = 0
	main.Parent = loaderGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 14)
	corner.Parent = main

	local stroke = Instance.new("UIStroke")
	stroke.Color = theme.Accent
	stroke.Thickness = 2
	stroke.Parent = main

	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new(theme.GradientTop, theme.GradientBot)
	gradient.Rotation = 90
	gradient.Parent = main

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, 0, 0, 60)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = title
	titleLabel.TextColor3 = theme.Accent
	titleLabel.Font = Config.CurrentTheme().TitleFont
	titleLabel.TextSize = 22
	titleLabel.Parent = main

	local status = Instance.new("TextLabel")
	status.Size = UDim2.new(1, -40, 0, 20)
	status.Position = UDim2.new(0, 20, 0, 80)
	status.BackgroundTransparency = 1
	status.Text = "Initializing..."
	status.TextColor3 = theme.DarkText
	status.Font = Config.CurrentTheme().Font
	status.TextSize = 14
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.Parent = main

	local barBack = Instance.new("Frame")
	barBack.Size = UDim2.new(0.8, 0, 0, 6)
	barBack.Position = UDim2.new(0.1, 0, 0, 140)
	barBack.BackgroundColor3 = theme.Border
	barBack.BorderSizePixel = 0
	barBack.Parent = main

	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(1, 0)
	barCorner.Parent = barBack

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(0, 0, 1, 0)
	bar.Position = UDim2.new(0, 0, 0, 0)
	bar.BackgroundColor3 = theme.Accent
	bar.BorderSizePixel = 0
	bar.Parent = barBack

	local barInnerCorner = Instance.new("UICorner")
	barInnerCorner.CornerRadius = UDim.new(1, 0)
	barInnerCorner.Parent = bar

	return loaderGui, main, bar, status
end

function UI.ShowLoader(guiParent: Instance, title: string)
	local loaderGui, main, bar, status = createLoaderGui(guiParent, title)

	local function update(text: string, progress: number)
		if not loaderGui.Parent then
			return
		end
		local theme = Config.CurrentTheme()
		status.Text = text
		bar.BackgroundColor3 = theme.Accent
		bar.Size = UDim2.new(math.clamp(progress, 0, 1), 0, 1, 0)
	end

	local function close()
		main:TweenPosition(UDim2.new(0.5, -180, 0.4, -105), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.4, true)
		game:GetService("TweenService"):Create(main, TweenInfo.new(0.4), { BackgroundTransparency = 1 }):Play()
		task.wait(0.4)
		loaderGui:Destroy()
	end

	return {
		Update = update,
		Close = close,
	}
end

-- =========================================================
--  MAIN MENU UI
-- =========================================================

function UI.BuildUI(guiParent: Instance)
	local theme = Config.CurrentTheme()

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "ArsenalUniversalUI"
	screenGui.Parent = guiParent
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
	screenGui.IgnoreGuiInset = true

	local main = Instance.new("Frame")
	main.Name = "Main"
	main.Size = UDim2.new(0, 560, 0, 390)
	main.Position = UDim2.new(0.5, -280, 0.5, -195)
	main.BackgroundColor3 = theme.Background
	main.BorderSizePixel = 0
	main.Parent = screenGui

	local mainCorner = Instance.new("UICorner")
	mainCorner.CornerRadius = UDim.new(0, 14)
	mainCorner.Parent = main

	local mainStroke = Instance.new("UIStroke")
	mainStroke.Color = theme.Border
	mainStroke.Thickness = 1.5
	mainStroke.Parent = main

	local mainGradient = Instance.new("UIGradient")
	mainGradient.Color = ColorSequence.new(theme.GradientTop, theme.GradientBot)
	mainGradient.Rotation = 90
	mainGradient.Parent = main

	local sidebar = Instance.new("Frame")
	sidebar.Size = UDim2.new(0, 160, 1, 0)
	sidebar.BackgroundColor3 = theme.Secondary
	sidebar.BorderSizePixel = 0
	sidebar.Parent = main

	local sidebarCorner = Instance.new("UICorner")
	sidebarCorner.CornerRadius = UDim.new(0, 14)
	sidebarCorner.Parent = sidebar

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, 0, 0, 60)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "ARSENAL UNIVERSAL"
	titleLabel.TextColor3 = theme.Accent
	titleLabel.TextSize = 18
	titleLabel.Font = Config.CurrentTheme().TitleFont
	titleLabel.Parent = sidebar

	local tabContainer = Instance.new("Frame")
	tabContainer.Size = UDim2.new(1, 0, 1, -80)
	tabContainer.Position = UDim2.new(0, 0, 0, 70)
	tabContainer.BackgroundTransparency = 1
	tabContainer.Parent = sidebar

	local tabLayout = Instance.new("UIListLayout")
	tabLayout.Padding = UDim.new(0, 6)
	tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	tabLayout.Parent = tabContainer

	local contentArea = Instance.new("Frame")
	contentArea.Size = UDim2.new(1, -180, 1, -20)
	contentArea.Position = UDim2.new(0, 170, 0, 10)
	contentArea.BackgroundTransparency = 1
	contentArea.Parent = main

	-- Dragging via sidebar
	do
		local dragging = false
		local dragStart: Vector3?
		local startPos: UDim2?

		sidebar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				dragStart = input.Position
				startPos = main.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						dragging = false
					end
				end)
			end
		end)

		UserInputService.InputChanged:Connect(function(input)
			if dragging and input.UserInputType == Enum.UserInputType.MouseMovement and dragStart and startPos then
				local delta = input.Position - dragStart
				main.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end)
	end

	-- Toggle visibility
	Config.AddConnection(UserInputService.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == Settings.Menu.ToggleKey then
			Settings.Menu.Visible = not Settings.Menu.Visible
			main.Visible = Settings.Menu.Visible
		end
	end))

	-- Tab system
	local tabs = {}

	local function createTab(name: string)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0.9, 0, 0, 34)
		btn.BackgroundTransparency = 1
		btn.BackgroundColor3 = theme.Hover
		btn.Text = name
		btn.TextColor3 = theme.DarkText
		btn.TextSize = 14
		btn.Font = Config.CurrentTheme().Font
		btn.Parent = tabContainer

		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 8)
		btnCorner.Parent = btn

		local page = Instance.new("ScrollingFrame")
		page.Size = UDim2.new(1, 0, 1, 0)
		page.BackgroundTransparency = 1
		page.Visible = false
		page.ScrollBarThickness = 0
		page.AutomaticCanvasSize = Enum.AutomaticSize.Y
		page.CanvasSize = UDim2.new(0, 0, 0, 0)
		page.Parent = contentArea

		local pageLayout = Instance.new("UIListLayout")
		pageLayout.Padding = UDim.new(0, 10)
		pageLayout.Parent = page

		local function select()
			for _, t in ipairs(tabs) do
				t.Page.Visible = false
				t.Btn.TextColor3 = theme.DarkText
				t.Btn.BackgroundTransparency = 1
			end
			page.Visible = true
			btn.TextColor3 = theme.Text
			btn.BackgroundTransparency = 0
		end

		btn.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				select()
			end
		end)

		local tab = { Btn = btn, Page = page }
		table.insert(tabs, tab)
		if #tabs == 1 then
			select()
		end

		function tab:AddToggle(text: string, default: boolean, callback: (boolean) -> ())
			local frame = Instance.new("Frame")
			frame.Size = UDim2.new(1, 0, 0, 46)
			frame.BackgroundColor3 = theme.Secondary
			frame.BorderSizePixel = 0
			frame.Parent = page
			Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

			local label = Instance.new("TextLabel")
			label.Size = UDim2.new(1, -70, 1, 0)
			label.Position = UDim2.new(0, 14, 0, 0)
			label.BackgroundTransparency = 1
			label.Text = text
			label.TextColor3 = theme.Text
			label.TextSize = 14
			label.Font = Config.CurrentTheme().Font
			label.TextXAlignment = Enum.TextXAlignment.Left
			label.Parent = frame

			local box = Instance.new("Frame")
			box.Size = UDim2.new(0, 40, 0, 22)
			box.Position = UDim2.new(1, -54, 0.5, -11)
			box.BackgroundColor3 = default and theme.Accent or theme.Border
			box.BorderSizePixel = 0
			box.Parent = frame
			Instance.new("UICorner", box).CornerRadius = UDim.new(1, 0)

			local dot = Instance.new("Frame")
			dot.Size = UDim2.new(0, 16, 0, 16)
			dot.Position = UDim2.new(0, default and 22 or 4, 0.5, -8)
			dot.BackgroundColor3 = theme.Text
			dot.BorderSizePixel = 0
			dot.Parent = box
			Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

			local enabled = default

			local click = Instance.new("TextButton")
			click.Size = UDim2.new(1, 0, 1, 0)
			click.BackgroundTransparency = 1
			click.Text = ""
			click.Parent = frame

			click.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					enabled = not enabled
					box.BackgroundColor3 = enabled and theme.Accent or theme.Border
					dot.Position = UDim2.new(0, enabled and 22 or 4, 0.5, -8)
					callback(enabled)
				end
			end)
		end

		function tab:AddButton(text: string, callback: () -> ())
			local b = Instance.new("TextButton")
			b.Size = UDim2.new(1, 0, 0, 40)
			b.BackgroundColor3 = theme.Secondary
			b.BorderSizePixel = 0
			b.Text = text
			b.TextColor3 = theme.Text
			b.TextSize = 14
			b.Font = Config.CurrentTheme().Font
			b.Parent = page
			Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)

			b.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					callback()
				end
			end)
		end

		return tab
	end

	-- Tabs
	local AimbotTab = createTab("Aimbot")
	AimbotTab:AddToggle("Enable Aimbot", Settings.Aimbot.Enabled, function(v)
		Settings.Aimbot.Enabled = v
	end)
	AimbotTab:AddToggle("Silent Aim", Settings.Aimbot.SilentAim, function(v)
		Settings.Aimbot.SilentAim = v
	end)
	AimbotTab:AddToggle("Team Check", Settings.Aimbot.TeamCheck, function(v)
		Settings.Aimbot.TeamCheck = v
	end)
	AimbotTab:AddToggle("Show FOV Circle", Settings.Aimbot.ShowFOV, function(v)
		Settings.Aimbot.ShowFOV = v
	end)

	local VisualsTab = createTab("Visuals")
	VisualsTab:AddToggle("Master ESP", Settings.Visuals.ESP, function(v)
		Settings.Visuals.ESP = v
	end)
	VisualsTab:AddToggle("Boxes", Settings.Visuals.Boxes, function(v)
		Settings.Visuals.Boxes = v
	end)
	VisualsTab:AddToggle("Names", Settings.Visuals.Names, function(v)
		Settings.Visuals.Names = v
	end)
	VisualsTab:AddToggle("Tracers", Settings.Visuals.Tracers, function(v)
		Settings.Visuals.Tracers = v
	end)
	VisualsTab:AddToggle("Bullet Tracers", Settings.Visuals.BulletTracers, function(v)
		Settings.Visuals.BulletTracers = v
	end)
	VisualsTab:AddToggle("Night Mode", Settings.Visuals.NightMode, function(v)
		Settings.Visuals.NightMode = v
		if v then
			Lighting.Brightness = 0
			Lighting.ClockTime = 0
			Lighting.Ambient = Color3.new(0, 0, 0)
		else
			Lighting.Brightness = Config.OriginalLighting.Brightness
			Lighting.ClockTime = Config.OriginalLighting.ClockTime
			Lighting.Ambient = Config.OriginalLighting.Ambient
		end
	end)

	VisualsTab:AddButton("Cycle FOV", function()
		local f = Settings.Visuals.FieldOfView
		if f == 70 then
			Settings.Visuals.FieldOfView = 90
		elseif f == 90 then
			Settings.Visuals.FieldOfView = 110
		elseif f == 110 then
			Settings.Visuals.FieldOfView = 120
		else
			Settings.Visuals.FieldOfView = 70
		end
	end)

	local MiscTab = createTab("Misc")
	MiscTab:AddButton("Speed Boost", function()
		local char = Players.LocalPlayer.Character
		if not char then
			return
		end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then
			return
		end
		hum.WalkSpeed = 50
	end)

	MiscTab:AddButton("Reset Movement", function()
		local char = Players.LocalPlayer.Character
		if not char then
			return
		end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then
			return
		end
		hum.WalkSpeed = Config.DefaultWalkSpeed
		hum.JumpPower = Config.DefaultJumpPower
	end)

	MiscTab:AddButton("Switch Theme", function()
		if Settings.Menu.Theme == "purpleGlow" then
			Settings.Menu.Theme = "default"
		else
			Settings.Menu.Theme = "purpleGlow"
		end
		-- rebuild UI with new theme
		screenGui:Destroy()
		UI.BuildUI(guiParent)
	end)

	MiscTab:AddButton("Destroy UI & Cleanup", function()
		Config.FullCleanup()
		screenGui:Destroy()
	end)
end

return UI

