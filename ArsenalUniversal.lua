--!strict
-- ARSENAL UNIVERSAL internal entrypoint
-- Uses ConfigModule, LogicModule, and UIModule as internal modules.

local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer

-- Executor‑safe GUI parent (works both in Studio and exploit)
local function getGuiParent(): Instance
	local ok, parent = pcall(function()
		local anyGetHui = (gethui :: any)?
		if typeof(anyGetHui) == "function" then
			return anyGetHui()
		end
		return game:GetService("CoreGui")
	end)

	if ok and parent then
		return parent
	end

	return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

-- Destroy old UI if re‑executed
do
	local old = GuiParent:FindFirstChild("ArsenalUniversalUI")
	if old then
		old:Destroy()
	end
end

local Config = require(script:WaitForChild("ConfigModule"))
local Logic = require(script:WaitForChild("LogicModule"))
local UI = require(script:WaitForChild("UIModule"))

-- Loader
local loader = UI.ShowLoader(GuiParent, "ARSENAL UNIVERSAL")
task.wait(0.3); loader.Update("Loading ESP engine...", 0.25)
task.wait(0.3); loader.Update("Attaching to Arsenal...", 0.5)
task.wait(0.3); loader.Update("Booting UI engine...", 0.75)
task.wait(0.3); loader.Update("Finalizing visuals...", 1.0)
task.wait(0.3); loader.Close()

-- Core features (aimbot, ESP, bullet tracers)
Logic.InitAll()

-- Main menu UI
UI.BuildUI(GuiParent)

--!strict
-- ARSENAL UNIVERSAL internal entrypoint
-- Uses ConfigModule, LogicModule, and UIModule as internal modules.

local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer

-- Executor‑safe GUI parent (works both in Studio and exploit)
local function getGuiParent(): Instance
	local ok, parent = pcall(function()
		local anyGetHui = (gethui :: any)?
		if typeof(anyGetHui) == "function" then
			return anyGetHui()
		end
		return game:GetService("CoreGui")
	end)

	if ok and parent then
		return parent
	end

	return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

-- Destroy old UI if re‑executed
do
	local old = GuiParent:FindFirstChild("ArsenalUniversalUI")
	if old then
		old:Destroy()
	end
end

local Config = require(script:WaitForChild("ConfigModule"))
local Logic = require(script:WaitForChild("LogicModule"))
local UI = require(script:WaitForChild("UIModule"))

-- Loader
local loader = UI.ShowLoader(GuiParent, "ARSENAL UNIVERSAL")
task.wait(0.3); loader.Update("Loading ESP engine...", 0.25)
task.wait(0.3); loader.Update("Attaching to Arsenal...", 0.5)
task.wait(0.3); loader.Update("Booting UI engine...", 0.75)
task.wait(0.3); loader.Update("Finalizing visuals...", 1.0)
task.wait(0.3); loader.Close()

-- Core features (aimbot, ESP, bullet tracers)
Logic.InitAll()

-- Main menu UI
UI.BuildUI(GuiParent)

--!strict
-- ARSENAL UNIVERSAL internal entrypoint
-- Uses ConfigModule, LogicModule, and UIModule as internal modules.

local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer

-- Executor‑safe GUI parent (works both in Studio and exploit)
local function getGuiParent(): Instance
	local ok, parent = pcall(function()
		local anyGetHui = (gethui :: any)?
		if typeof(anyGetHui) == "function" then
			return anyGetHui()
		end
		return game:GetService("CoreGui")
	end)

	if ok and parent then
		return parent
	end

	return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

-- Destroy old UI if re‑executed
do
	local old = GuiParent:FindFirstChild("ArsenalUniversalUI")
	if old then
		old:Destroy()
	end
end

local Config = require(script:WaitForChild("ConfigModule"))
local Logic = require(script:WaitForChild("LogicModule"))
local UI = require(script:WaitForChild("UIModule"))

-- Loader
local loader = UI.ShowLoader(GuiParent, "ARSENAL UNIVERSAL")
task.wait(0.3); loader.Update("Loading ESP engine...", 0.25)
task.wait(0.3); loader.Update("Attaching to Arsenal...", 0.5)
task.wait(0.3); loader.Update("Booting UI engine...", 0.75)
task.wait(0.3); loader.Update("Finalizing visuals...", 1.0)
task.wait(0.3); loader.Close()

-- Core features (aimbot, ESP, bullet tracers)
Logic.InitAll()

-- Main menu UI
UI.BuildUI(GuiParent)

--!strict
-- ARSENAL UNIVERSAL internal entrypoint
-- Uses ConfigModule, LogicModule, and UIModule as internal modules.

local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer

-- Executor‑safe GUI parent (works both in Studio and exploit)
local function getGuiParent(): Instance
	local ok, parent = pcall(function()
		local anyGetHui = (gethui :: any)?
		if typeof(anyGetHui) == "function" then
			return anyGetHui()
		end
		return game:GetService("CoreGui")
	end)

	if ok and parent then
		return parent
	end

	return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

-- Destroy old UI if re‑executed
do
	local old = GuiParent:FindFirstChild("ArsenalUniversalUI")
	if old then
		old:Destroy()
	end
end

local Config = require(script:WaitForChild("ConfigModule"))
local Logic = require(script:WaitForChild("LogicModule"))
local UI = require(script:WaitForChild("UIModule"))

-- Loader
local loader = UI.ShowLoader(GuiParent, "ARSENAL UNIVERSAL")
task.wait(0.3); loader.Update("Loading ESP engine...", 0.25)
task.wait(0.3); loader.Update("Attaching to Arsenal...", 0.5)
task.wait(0.3); loader.Update("Booting UI engine...", 0.75)
task.wait(0.3); loader.Update("Finalizing visuals...", 1.0)
task.wait(0.3); loader.Close()

-- Core features
Logic.InitAll()

-- Main menu
UI.BuildUI(GuiParent)

-- =========================================================
--  SETTINGS & THEMES
-- =========================================================
local Settings = {
    Aimbot = {
        Enabled    = true,
        SilentAim  = true,
        Smoothness = 0.08,
        FOV        = 180,
        ShowFOV    = true,
        TeamCheck  = true,
        TargetPart = "Head",
    },

    Visuals = {
        ESP           = true,
        Boxes         = true,
        Names         = true,
        Tracers       = true,
        BulletTracers = true,
        NightMode     = false,
        FieldOfView   = 70,
    },

    Menu = {
        Visible   = true,
        ToggleKey = Enum.KeyCode.Insert,
        Theme     = "purpleGlow", -- "default" or "purpleGlow"
    }
}

local Themes = {
    default = {
        Background  = Color3.fromRGB(20, 20, 24),
        Secondary   = Color3.fromRGB(24, 24, 30),
        Accent      = Color3.fromRGB(0, 170, 255),
        AccentSoft  = Color3.fromRGB(0, 120, 255),
        Text        = Color3.fromRGB(255, 255, 255),
        DarkText    = Color3.fromRGB(150, 150, 160),
        Border      = Color3.fromRGB(40, 40, 50),
        Hover       = Color3.fromRGB(45, 45, 55),
        GradientTop = Color3.fromRGB(15, 15, 20),
        GradientBot = Color3.fromRGB(5, 5, 8),
        Font        = Enum.Font.GothamMedium,
        TitleFont   = Enum.Font.GothamBold,
    },

    purpleGlow = {
        Background  = Color3.fromRGB(8, 8, 12),
        Secondary   = Color3.fromRGB(14, 10, 22),
        Accent      = Color3.fromRGB(180, 60, 255),
        AccentSoft  = Color3.fromRGB(120, 40, 220),
        Text        = Color3.fromRGB(255, 255, 255),
        DarkText    = Color3.fromRGB(140, 140, 160),
        Border      = Color3.fromRGB(50, 30, 80),
        Hover       = Color3.fromRGB(40, 24, 70),
        GradientTop = Color3.fromRGB(10, 0, 20),
        GradientBot = Color3.fromRGB(0, 0, 0),
        Font        = Enum.Font.GothamMedium,
        TitleFont   = Enum.Font.GothamBold,
    },
}

local function CurrentTheme()
    return Themes[Settings.Menu.Theme] or Themes.purpleGlow
end

-- =========================================================
--  UTILS & ENV SNAPSHOT
-- =========================================================
local function Tween(obj: Instance, time: number, props: { [string]: any })
    local info  = TweenInfo.new(time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local tween = TweenService:Create(obj, info, props)
    tween:Play()
    return tween
end

local function IsAlive(player: Player?): boolean
    if not player then return false end
    local char = player.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then
        return false
    end
    return char:FindFirstChild("HumanoidRootPart") ~= nil
end

local OriginalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime  = Lighting.ClockTime,
    Ambient    = Lighting.Ambient,
}

local OriginalFOV = Camera.FieldOfView

local DefaultWalkSpeed  = 16
local DefaultJumpPower  = 50

local function UpdateMovementDefaults()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    DefaultWalkSpeed = hum.WalkSpeed
    DefaultJumpPower = hum.JumpPower
end

UpdateMovementDefaults()
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    UpdateMovementDefaults()
end)

-- =========================================================
--  GLOBAL CLEANUP REGISTRY
-- =========================================================
local Connections: { RBXScriptConnection } = {}
local Drawings: { any } = {}
local BulletTracerDrawings: { any } = {}

local function AddConnection(conn: RBXScriptConnection)
    table.insert(Connections, conn)
end

local function AddDrawing(obj: any)
    table.insert(Drawings, obj)
end

local function FullCleanup()
    Settings.Aimbot.Enabled = false
    Settings.Visuals.ESP    = false
    Settings.Visuals.BulletTracers = false

    for _, c in ipairs(Connections) do
        if c and c.Disconnect then
            pcall(function() c:Disconnect() end)
        end
    end

    for _, d in ipairs(Drawings) do
        if d and d.Remove then
            pcall(function() d:Remove() end)
        end
    end

    for _, d in ipairs(BulletTracerDrawings) do
        if d and d.Remove then
            pcall(function() d:Remove() end)
        end
    end

    Lighting.Brightness = OriginalLighting.Brightness
    Lighting.ClockTime  = OriginalLighting.ClockTime
    Lighting.Ambient    = OriginalLighting.Ambient
    Camera.FieldOfView  = OriginalFOV
end

-- =========================================================
--  LOADING SCREEN
-- =========================================================
local LoaderGui, LoaderMain, LoaderBar, LoaderStatus

local function CreateLoader(title: string)
    local theme = CurrentTheme()

    LoaderGui = Instance.new("ScreenGui")
    LoaderGui.Name = "ArsenalUniversalLoader"
    LoaderGui.Parent = GuiParent
    LoaderGui.IgnoreGuiInset = true
    LoaderGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

    LoaderMain = Instance.new("Frame")
    LoaderMain.Name = "Main"
    LoaderMain.Size = UDim2.new(0, 360, 0, 210)
    LoaderMain.Position = UDim2.new(0.5, -180, 0.5, -105)
    LoaderMain.BackgroundColor3 = theme.Background
    LoaderMain.BorderSizePixel = 0
    LoaderMain.Parent = LoaderGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = LoaderMain

    local stroke = Instance.new("UIStroke")
    stroke.Color = theme.Accent
    stroke.Thickness = 2
    stroke.Parent = LoaderMain

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(theme.GradientTop, theme.GradientBot)
    gradient.Rotation = 90
    gradient.Parent = LoaderMain

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, 0, 0, 60)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = theme.Accent
    titleLabel.Font = theme.TitleFont
    titleLabel.TextSize = 22
    titleLabel.Parent = LoaderMain

    LoaderStatus = Instance.new("TextLabel")
    LoaderStatus.Size = UDim2.new(1, -40, 0, 20)
    LoaderStatus.Position = UDim2.new(0, 20, 0, 80)
    LoaderStatus.BackgroundTransparency = 1
    LoaderStatus.Text = "Initializing..."
    LoaderStatus.TextColor3 = theme.DarkText
    LoaderStatus.Font = theme.Font
    LoaderStatus.TextSize = 14
    LoaderStatus.TextXAlignment = Enum.TextXAlignment.Left
    LoaderStatus.Parent = LoaderMain

    local barBack = Instance.new("Frame")
    barBack.Size = UDim2.new(0.8, 0, 0, 6)
    barBack.Position = UDim2.new(0.1, 0, 0, 140)
    barBack.BackgroundColor3 = theme.Border
    barBack.BorderSizePixel = 0
    barBack.Parent = LoaderMain

    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(1, 0)
    barCorner.Parent = barBack

    LoaderBar = Instance.new("Frame")
    LoaderBar.Size = UDim2.new(0, 0, 1, 0)
    LoaderBar.Position = UDim2.new(0, 0, 0, 0)
    LoaderBar.BackgroundColor3 = theme.Accent
    LoaderBar.BorderSizePixel = 0
    LoaderBar.Parent = barBack

    local barInnerCorner = Instance.new("UICorner")
    barInnerCorner.CornerRadius = UDim.new(1, 0)
    barInnerCorner.Parent = LoaderBar
end

local function LoaderUpdate(text: string, progress: number)
    if not LoaderGui then return end
    local theme = CurrentTheme()
    LoaderStatus.Text = text
    Tween(LoaderBar, 0.35, {Size = UDim2.new(math.clamp(progress, 0, 1), 0, 1, 0), BackgroundColor3 = theme.Accent})
end

local function LoaderClose()
    if not LoaderGui then return end
    Tween(LoaderMain, 0.5, {Position = UDim2.new(0.5, -180, 0.4, -105), BackgroundTransparency = 1})
    task.wait(0.5)
    LoaderGui:Destroy()
    LoaderGui, LoaderMain, LoaderBar, LoaderStatus = nil, nil, nil, nil
end

-- Show loader
CreateLoader("ARSENAL UNIVERSAL")
task.wait(0.3); LoaderUpdate("Loading ESP engine...", 0.25)
task.wait(0.3); LoaderUpdate("Attaching to Arsenal...", 0.5)
task.wait(0.3); LoaderUpdate("Booting UI engine...", 0.75)
task.wait(0.3); LoaderUpdate("Finalizing visuals...", 1.0)
task.wait(0.3); LoaderClose()

-- =========================================================
--  AIMBOT ENGINE + FOV CIRCLE
-- =========================================================
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness    = 1.5
FOVCircle.Color        = CurrentTheme().Accent
FOVCircle.Filled       = false
FOVCircle.Transparency = 0.6
AddDrawing(FOVCircle)

local function GetClosestPlayer(): Player?
    local closest        = nil
    local shortestDist   = Settings.Aimbot.FOV
    local viewportCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and IsAlive(p) then
            if Settings.Aimbot.TeamCheck and p.Team == LocalPlayer.Team then
                continue
            end

            local char = p.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    local diff     = Vector2.new(pos.X, pos.Y) - viewportCenter
                    local distance = diff.Magnitude
                    if distance < shortestDist then
                        closest      = p
                        shortestDist = distance
                    end
                end
            end
        end
    end

    return closest
end

AddConnection(RunService.RenderStepped:Connect(function()
    local theme = CurrentTheme()

    if Settings.Aimbot.Enabled then
        local target = GetClosestPlayer()
        if target and IsAlive(target) then
            local char      = target.Character
            local targetPart = char:FindFirstChild(Settings.Aimbot.TargetPart)
                or char:FindFirstChild("HumanoidRootPart")

            if targetPart then
                if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
                    or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then

                    if Settings.Aimbot.SilentAim then
                        local targetCF = CFrame.new(Camera.CFrame.Position, targetPart.Position)
                        Camera.CFrame  = Camera.CFrame:Lerp(targetCF, Settings.Aimbot.Smoothness)
                    end
                end
            end
        end
    end

    FOVCircle.Visible  = Settings.Aimbot.ShowFOV
    FOVCircle.Radius   = Settings.Aimbot.FOV
    FOVCircle.Color    = theme.Accent
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    Camera.FieldOfView = Settings.Visuals.FieldOfView
end))

-- =========================================================
--  ESP ENGINE
-- =========================================================
local function CreateESP(player: Player)
    local tracer     = Drawing.new("Line")
    local box        = Drawing.new("Square")
    local boxOutline = Drawing.new("Square")
    local name       = Drawing.new("Text")

    AddDrawing(tracer)
    AddDrawing(box)
    AddDrawing(boxOutline)
    AddDrawing(name)

    tracer.Thickness    = 1.5
    tracer.Transparency = 0.7

    box.Filled          = false
    box.Thickness       = 1.5
    box.Transparency    = 0.8

    boxOutline.Filled       = false
    boxOutline.Thickness    = 3
    boxOutline.Transparency = 0.5

    name.Size    = 14
    name.Center  = true
    name.Outline = true
    name.Font    = 2

    local conn
    conn = RunService.RenderStepped:Connect(function()
        local theme = CurrentTheme()

        tracer.Color     = theme.Accent
        box.Color        = theme.Accent
        boxOutline.Color = Color3.new(0, 0, 0)
        name.Color       = theme.Text

        if IsAlive(player) and player ~= LocalPlayer then
            if Settings.Aimbot.TeamCheck and player.Team == LocalPlayer.Team then
                tracer.Visible     = false
                box.Visible        = false
                boxOutline.Visible = false
                name.Visible       = false
                return
            end

            local char = player.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)

                if onScreen and Settings.Visuals.ESP then
                    -- Tracer
                    if Settings.Visuals.Tracers then
                        tracer.From    = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                        tracer.To      = Vector2.new(pos.X, pos.Y)
                        tracer.Visible = true
                    else
                        tracer.Visible = false
                    end

                    -- Box
                    local sizeY, sizeX
                    if Settings.Visuals.Boxes then
                        local top    = Camera:WorldToViewportPoint(hrp.Position + Vector3.new(0, 3, 0))
                        local bottom = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3.5, 0))
                        sizeY        = math.abs(top.Y - bottom.Y)
                        sizeX        = sizeY * 0.6

                        box.Size     = Vector2.new(sizeX, sizeY)
                        box.Position = Vector2.new(pos.X - sizeX / 2, pos.Y - sizeY / 2)
                        box.Visible  = true

                        boxOutline.Size     = box.Size
                        boxOutline.Position = box.Position
                        boxOutline.Visible  = true
                    else
                        box.Visible        = false
                        boxOutline.Visible = false
                    end

                    -- Name
                    if Settings.Visuals.Names then
                        local distance = (hrp.Position - Camera.CFrame.Position).Magnitude
                        name.Text      = player.Name .. " [" .. math.floor(distance) .. "m]"
                        name.Position  = Vector2.new(pos.X, pos.Y - ((sizeY and sizeY / 2) or 20) - 15)
                        name.Visible   = true
                    else
                        name.Visible = false
                    end
                else
                    tracer.Visible     = false
                    box.Visible        = false
                    boxOutline.Visible = false
                    name.Visible       = false
                end
            end
        else
            tracer.Visible     = false
            box.Visible        = false
            boxOutline.Visible = false
            name.Visible       = false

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

    AddConnection(conn)
end

for _, p in ipairs(Players:GetPlayers()) do
    CreateESP(p)
end
AddConnection(Players.PlayerAdded:Connect(CreateESP))

-- =========================================================
--  BULLET TRACERS
-- =========================================================
local function DrawBulletTracer(fromPos: Vector3, toPos: Vector3)
    local line = Drawing.new("Line")
    line.Thickness    = 2
    line.Transparency = 0.8
    line.Color        = CurrentTheme().AccentSoft

    local from2D, on1 = Camera:WorldToViewportPoint(fromPos)
    local to2D,   on2 = Camera:WorldToViewportPoint(toPos)

    if on1 and on2 then
        line.From = Vector2.new(from2D.X, from2D.Y)
        line.To   = Vector2.new(to2D.X, to2D.Y)
        line.Visible = true
        table.insert(BulletTracerDrawings, line)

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

-- Approximate bullet direction: from camera forward
AddConnection(UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 and Settings.Visuals.BulletTracers then
        local origin = Camera.CFrame.Position
        local dir    = Camera.CFrame.LookVector * 200
        DrawBulletTracer(origin, origin + dir)
    end
end))

-- =========================================================
--  UI ENGINE (PURPLE GLOW MENU)
-- =========================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ArsenalUniversalUI"
ScreenGui.Parent = GuiParent
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.IgnoreGuiInset = true

local function BuildUI()
    local theme = CurrentTheme()

    -- Clear previous UI children if rebuilding (for theme switch)
    for _, child in ipairs(ScreenGui:GetChildren()) do
        child:Destroy()
    end

    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.Size = UDim2.new(0, 560, 0, 390)
    Main.Position = UDim2.new(0.5, -280, 0.5, -195)
    Main.BackgroundColor3 = theme.Background
    Main.BorderSizePixel = 0
    Main.Parent = ScreenGui

    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, 14)
    mainCorner.Parent = Main

    local mainStroke = Instance.new("UIStroke")
    mainStroke.Color = theme.Border
    mainStroke.Thickness = 1.5
    mainStroke.Parent = Main

    local mainGradient = Instance.new("UIGradient")
    mainGradient.Color = ColorSequence.new(theme.GradientTop, theme.GradientBot)
    mainGradient.Rotation = 90
    mainGradient.Parent = Main

    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 160, 1, 0)
    Sidebar.BackgroundColor3 = theme.Secondary
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = Main

    local sidebarCorner = Instance.new("UICorner")
    sidebarCorner.CornerRadius = UDim.new(0, 14)
    sidebarCorner.Parent = Sidebar

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 60)
    Title.BackgroundTransparency = 1
    Title.Text = "ARSENAL UNIVERSAL"
    Title.TextColor3 = theme.Accent
    Title.TextSize = 18
    Title.Font = theme.TitleFont
    Title.Parent = Sidebar

    local TabContainer = Instance.new("Frame")
    TabContainer.Size = UDim2.new(1, 0, 1, -80)
    TabContainer.Position = UDim2.new(0, 0, 0, 70)
    TabContainer.BackgroundTransparency = 1
    TabContainer.Parent = Sidebar

    local tabLayout = Instance.new("UIListLayout")
    tabLayout.Padding = UDim.new(0, 6)
    tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tabLayout.Parent = TabContainer

    local ContentArea = Instance.new("Frame")
    ContentArea.Size = UDim2.new(1, -180, 1, -20)
    ContentArea.Position = UDim2.new(0, 170, 0, 10)
    ContentArea.BackgroundTransparency = 1
    ContentArea.Parent = Main

    -- Dragging via sidebar
    do
        local dragging, dragStart, startPos

        Sidebar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging  = true
                dragStart = input.Position
                startPos  = Main.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local delta = input.Position - dragStart
                Main.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end)
    end

    -- Toggle menu visibility
    AddConnection(UserInputService.InputBegan:Connect(function(input, processed)
        if not processed and input.KeyCode == Settings.Menu.ToggleKey then
            Settings.Menu.Visible = not Settings.Menu.Visible
            Main.Visible          = Settings.Menu.Visible
        end
    end))

    -- Tab system
    local Tabs = {}

    local function CreateTab(name: string)
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(0.9, 0, 0, 34)
        Btn.BackgroundTransparency = 1
        Btn.BackgroundColor3 = theme.Hover
        Btn.Text = name
        Btn.TextColor3 = theme.DarkText
        Btn.TextSize = 14
        Btn.Font = theme.Font
        Btn.Parent = TabContainer

        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 8)
        btnCorner.Parent = Btn

        local Page = Instance.new("ScrollingFrame")
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.Visible = false
        Page.ScrollBarThickness = 0
        Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Page.CanvasSize = UDim2.new(0, 0, 0, 0)
        Page.Parent = ContentArea

        local pageLayout = Instance.new("UIListLayout")
        pageLayout.Padding = UDim.new(0, 10)
        pageLayout.Parent = Page

        local function Select()
            for _, t in ipairs(Tabs) do
                t.Page.Visible = false
                t.Btn.TextColor3 = theme.DarkText
                t.Btn.BackgroundTransparency = 1
            end
            Page.Visible = true
            Btn.TextColor3 = theme.Text
            Btn.BackgroundTransparency = 0
        end

        Btn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                Select()
            end
        end)

        local tab = { Btn = Btn, Page = Page }
        table.insert(Tabs, tab)
        if #Tabs == 1 then
            Select()
        end

        function tab:AddToggle(text: string, default: boolean, callback: (boolean) -> ())
            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.new(1, 0, 0, 46)
            Frame.BackgroundColor3 = theme.Secondary
            Frame.BorderSizePixel = 0
            Frame.Parent = Page
            Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(1, -70, 1, 0)
            Label.Position = UDim2.new(0, 14, 0, 0)
            Label.BackgroundTransparency = 1
            Label.Text = text
            Label.TextColor3 = theme.Text
            Label.TextSize = 14
            Label.Font = theme.Font
            Label.TextXAlignment = Enum.TextXAlignment.Left
            Label.Parent = Frame

            local Box = Instance.new("Frame")
            Box.Size = UDim2.new(0, 40, 0, 22)
            Box.Position = UDim2.new(1, -54, 0.5, -11)
            Box.BackgroundColor3 = default and theme.Accent or theme.Border
            Box.BorderSizePixel = 0
            Box.Parent = Frame
            Instance.new("UICorner", Box).CornerRadius = UDim.new(1, 0)

            local Dot = Instance.new("Frame")
            Dot.Size = UDim2.new(0, 16, 0, 16)
            Dot.Position = UDim2.new(0, default and 22 or 4, 0.5, -8)
            Dot.BackgroundColor3 = theme.Text
            Dot.BorderSizePixel = 0
            Dot.Parent = Box
            Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

            local enabled = default

            local Click = Instance.new("TextButton")
            Click.Size = UDim2.new(1, 0, 1, 0)
            Click.BackgroundTransparency = 1
            Click.Text = ""
            Click.Parent = Frame

            Click.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    enabled = not enabled
                    Tween(Box, 0.25, {BackgroundColor3 = enabled and theme.Accent or theme.Border})
                    Tween(Dot, 0.25, {Position = UDim2.new(0, enabled and 22 or 4, 0.5, -8)})
                    callback(enabled)
                end
            end)
        end

        function tab:AddButton(text: string, callback: () -> ())
            local B = Instance.new("TextButton")
            B.Size = UDim2.new(1, 0, 0, 40)
            B.BackgroundColor3 = theme.Secondary
            B.BorderSizePixel = 0
            B.Text = text
            B.TextColor3 = theme.Text
            B.TextSize = 14
            B.Font = theme.Font
            B.Parent = Page
            Instance.new("UICorner", B).CornerRadius = UDim.new(0, 10)

            B.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    callback()
                end
            end)
        end

        return tab
    end

    -- Tabs
    local AimbotTab = CreateTab("Aimbot")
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

    local VisualsTab = CreateTab("Visuals")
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
            Lighting.ClockTime  = 0
            Lighting.Ambient    = Color3.new(0, 0, 0)
        else
            Lighting.Brightness = OriginalLighting.Brightness
            Lighting.ClockTime  = OriginalLighting.ClockTime
            Lighting.Ambient    = OriginalLighting.Ambient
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

    local MiscTab = CreateTab("Misc")
    MiscTab:AddButton("Speed Boost", function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.WalkSpeed = 50
    end)

    MiscTab:AddButton("Reset Movement", function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.WalkSpeed = DefaultWalkSpeed
        hum.JumpPower = DefaultJumpPower
    end)

    MiscTab:AddButton("Switch Theme", function()
        if Settings.Menu.Theme == "purpleGlow" then
            Settings.Menu.Theme = "default"
        else
            Settings.Menu.Theme = "purpleGlow"
        end
        BuildUI()
    end)

    MiscTab:AddButton("Destroy UI & Cleanup", function()
        FullCleanup()
        ScreenGui:Destroy()
    end)
end

BuildUI()

