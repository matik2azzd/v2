--!strict
-- Aimbot, ESP, and bullet tracer logic for ArsenalUniversal

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Camera = workspace.CurrentCamera

local Config = require(script.Parent:WaitForChild("ConfigModule"))

local Logic = {}

local Settings = Config.Settings

-- =========================================================
--  AIMBOT ENGINE + FOV CIRCLE
-- =========================================================

local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1.5
FOVCircle.Color = Config.CurrentTheme().Accent
FOVCircle.Filled = false
FOVCircle.Transparency = 0.6
Config.AddDrawing(FOVCircle)

local function GetClosestPlayer(): Player?
	local closest = nil
	local shortestDist = Settings.Aimbot.FOV
	local viewportCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= Players.LocalPlayer and Config.IsAlive(p) then
			if Settings.Aimbot.TeamCheck and p.Team == Players.LocalPlayer.Team then
				continue
			end

			local char = p.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
				if onScreen then
					local diff = Vector2.new(pos.X, pos.Y) - viewportCenter
					local distance = diff.Magnitude
					if distance < shortestDist then
						closest = p
						shortestDist = distance
					end
				end
			end
		end
	end

	return closest
end

local function InitAimbot()
	Config.AddConnection(RunService.RenderStepped:Connect(function()
		local theme = Config.CurrentTheme()

		if Settings.Aimbot.Enabled then
			local target = GetClosestPlayer()
			if target and Config.IsAlive(target) then
				local char = target.Character
				local targetPart = char and (char:FindFirstChild(Settings.Aimbot.TargetPart)
					or char:FindFirstChild("HumanoidRootPart"))

				if targetPart then
					if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
						or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then

						if Settings.Aimbot.SilentAim then
							local targetCF = CFrame.new(Camera.CFrame.Position, targetPart.Position)
							Camera.CFrame = Camera.CFrame:Lerp(targetCF, Settings.Aimbot.Smoothness)
						end
					end
				end
			end
		end

		FOVCircle.Visible = Settings.Aimbot.ShowFOV
		FOVCircle.Radius = Settings.Aimbot.FOV
		FOVCircle.Color = theme.Accent
		FOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

		Camera.FieldOfView = Settings.Visuals.FieldOfView
	end))
end

-- =========================================================
--  ESP ENGINE
-- =========================================================

local function CreateESP(player: Player)
	local tracer = Drawing.new("Line")
	local box = Drawing.new("Square")
	local boxOutline = Drawing.new("Square")
	local name = Drawing.new("Text")

	Config.AddDrawing(tracer)
	Config.AddDrawing(box)
	Config.AddDrawing(boxOutline)
	Config.AddDrawing(name)

	tracer.Thickness = 1.5
	tracer.Transparency = 0.7

	box.Filled = false
	box.Thickness = 1.5
	box.Transparency = 0.8

	boxOutline.Filled = false
	boxOutline.Thickness = 3
	boxOutline.Transparency = 0.5

	name.Size = 14
	name.Center = true
	name.Outline = true
	name.Font = 2

	local conn
	conn = RunService.RenderStepped:Connect(function()
		local theme = Config.CurrentTheme()

		tracer.Color = theme.Accent
		box.Color = theme.Accent
		boxOutline.Color = Color3.new(0, 0, 0)
		name.Color = theme.Text

		if Config.IsAlive(player) and player ~= Players.LocalPlayer then
			if Settings.Aimbot.TeamCheck and player.Team == Players.LocalPlayer.Team then
				tracer.Visible = false
				box.Visible = false
				boxOutline.Visible = false
				name.Visible = false
				return
			end

			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)

				if onScreen and Settings.Visuals.ESP then
					-- Tracer
					if Settings.Visuals.Tracers then
						tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
						tracer.To = Vector2.new(pos.X, pos.Y)
						tracer.Visible = true
					else
						tracer.Visible = false
					end

					-- Box
					local sizeY, sizeX
					if Settings.Visuals.Boxes then
						local top = Camera:WorldToViewportPoint(hrp.Position + Vector3.new(0, 3, 0))
						local bottom = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3.5, 0))
						sizeY = math.abs(top.Y - bottom.Y)
						sizeX = sizeY * 0.6

						box.Size = Vector2.new(sizeX, sizeY)
						box.Position = Vector2.new(pos.X - sizeX / 2, pos.Y - sizeY / 2)
						box.Visible = true

						boxOutline.Size = box.Size
						boxOutline.Position = box.Position
						boxOutline.Visible = true
					else
						box.Visible = false
						boxOutline.Visible = false
					end

					-- Name
					if Settings.Visuals.Names then
						local distance = (hrp.Position - Camera.CFrame.Position).Magnitude
						name.Text = player.Name .. " [" .. math.floor(distance) .. "m]"
						name.Position = Vector2.new(pos.X, pos.Y - ((sizeY and sizeY / 2) or 20) - 15)
						name.Visible = true
					else
						name.Visible = false
					end
				else
					tracer.Visible = false
					box.Visible = false
					boxOutline.Visible = false
					name.Visible = false
				end
			end
		else
			tracer.Visible = false
			box.Visible = false
			boxOutline.Visible = false
			name.Visible = false

			if not player.Parent then
				tracer:Remove()
				box:Remove()
				boxOutline:Remove()
				name:Remove()
				if conn then
					conn:Disconnect()
				end
			end
		end
	end)

	Config.AddConnection(conn)
end

local function InitESP()
	for _, p in ipairs(Players:GetPlayers()) do
		CreateESP(p)
	end
	Config.AddConnection(Players.PlayerAdded:Connect(CreateESP))
end

-- =========================================================
--  BULLET TRACERS
-- =========================================================

local function DrawBulletTracer(fromPos: Vector3, toPos: Vector3)
	local line = Drawing.new("Line")
	line.Thickness = 2
	line.Transparency = 0.8
	line.Color = Config.CurrentTheme().AccentSoft

	local from2D, on1 = Camera:WorldToViewportPoint(fromPos)
	local to2D, on2 = Camera:WorldToViewportPoint(toPos)

	if on1 and on2 then
		line.From = Vector2.new(from2D.X, from2D.Y)
		line.To = Vector2.new(to2D.X, to2D.Y)
		line.Visible = true
		Config.AddBulletTracerDrawing(line)

		-- fade out
		task.spawn(function()
			for i = 1, 10 do
				task.wait(0.03)
				line.Transparency = 0.8 - (i * 0.07)
			end
			line:Remove()
		end)
	else
		line:Remove()
	end
end

local function InitBulletTracers()
	Config.AddConnection(UserInputService.InputBegan:Connect(function(input, processed)
		if processed then
			return
		end

		if input.UserInputType == Enum.UserInputType.MouseButton1 and Settings.Visuals.BulletTracers then
			local origin = Camera.CFrame.Position
			local dir = Camera.CFrame.LookVector * 200
			DrawBulletTracer(origin, origin + dir)
		end
	end))
end

function Logic.InitAll()
	InitAimbot()
	InitESP()
	InitBulletTracers()
end

return Logic

