-- [[ CYBERPUNK AAA COMPETITIVE PANEL ENGINE ]]
-- Autor: AI Collaborator
-- Localização ideal: StarterGui -> LocalScript

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Instanciação da ScreenGui com proteção contra reset
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CyberNeon_PremiumEngine"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- [[ PALETA DE CORES CYBERPUNK PREMIUM ]]
local Theme = {
	Background = Color3.fromRGB(10, 11, 16),
	CardBg = Color3.fromRGB(16, 18, 27),
	AccentNeon = Color3.fromRGB(0, 255, 204), -- Ciano Cyber
	AccentPurple = Color3.fromRGB(142, 68, 173), -- Roxo Neon
	AccentRed = Color3.fromRGB(255, 46, 99), -- Vermelho Alvo
	TextMain = Color3.fromRGB(245, 246, 250),
	TextDark = Color3.fromRGB(102, 117, 134),
	GlowIntensity = 0.6
}

-- [[ CONFIGURAÇÕES DO MOTOR ]]
local UIConfig = {
	Opened = true,
	Draggable = true,
	ActiveTab = "VISUAL",
	FOVCircleVisible = false,
	FOVRadius = 100,
	FOVColor = Theme.AccentNeon
}

-- [[ CRIAÇÃO DA INTERFACE PRINCIPAL (GLASSMORPHISM) ]]
local MainFrame = Instance.new("CanvasGroup")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 850, 0, 520)
MainFrame.Position = UDim2.new(0.5, -425, 0.5, -260)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- Efeito de Borda Neon Gilded
local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 1.5
MainStroke.Color = Theme.AccentNeon
MainStroke.Transparency = 0.3
MainStroke.Parent = MainFrame

-- [[ ÍCONE MINIMIZADO FLUTUANTE ]]
local MinimizeIcon = Instance.new("TextButton")
MinimizeIcon.Name = "MinimizeIcon"
MinimizeIcon.Size = UDim2.new(0, 60, 0, 60)
MinimizeIcon.Position = UDim2.new(0.93, 0, 0.85, 0)
MinimizeIcon.BackgroundColor3 = Theme.CardBg
MinimizeIcon.BackgroundTransparency = 0.2
MinimizeIcon.Text = "⚡"
MinimizeIcon.TextColor3 = Theme.AccentNeon
MinimizeIcon.TextSize = 24
MinimizeIcon.Visible = false
MinimizeIcon.Parent = ScreenGui

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(1, 0) -- Círculo Perfeito
MinCorner.Parent = MinimizeIcon

local MinStroke = Instance.new("UIStroke")
MinStroke.Thickness = 2
MinStroke.Color = Theme.AccentPurple
MinStroke.Parent = MinimizeIcon

-- [[ SIDEBAR (CATEGORIAS) ]]
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 220, 1, 0)
Sidebar.BackgroundColor3 = Theme.CardBg
Sidebar.BackgroundTransparency = 0.4
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SidebarLine = Instance.new("Frame")
SidebarLine.Size = UDim2.new(0, 1, 1, 0)
SidebarLine.Position = UDim2.new(1, 0, 0, 0)
SidebarLine.BackgroundColor3 = Theme.AccentNeon
SidebarLine.BackgroundTransparency = 0.7
SidebarLine.Parent = Sidebar

-- Título do Software (Estilo AAA)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 60)
Title.Text = "NEON_OS // v4.2"
Title.TextColor3 = Theme.TextMain
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.Position = UDim2.new(0, 20, 0, 0)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Sidebar

-- [[ CONTÊINER DE CONTEÚDO PRINCIPAL ]]
local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -240, 1, -80)
ContentContainer.Position = UDim2.new(0, 230, 0, 70)
ContentContainer.BackgroundTransparency = 1
ContentContainer.Parent = MainFrame

-- [[ TOPBAR DATA (RELÓGIO & FPS) ]]
local TopBarInfo = Instance.new("Frame")
TopBarInfo.Size = UDim2.new(1, -240, 0, 50)
TopBarInfo.Position = UDim2.new(0, 230, 0, 10)
TopBarInfo.BackgroundTransparency = 1
TopBarInfo.Parent = MainFrame

local PerformanceLabel = Instance.new("TextLabel")
PerformanceLabel.Size = UDim2.new(1, 0, 1, 0)
PerformanceLabel.Text = "FPS: 00 | MS: 0.00 | STATUS: ONLINE"
PerformanceLabel.TextColor3 = Theme.TextDark
PerformanceLabel.TextSize = 12
PerformanceLabel.Font = Enum.Font.Code
PerformanceLabel.TextXAlignment = Enum.TextXAlignment.Right
PerformanceLabel.Position = UDim2.new(0, -20, 0, 0)
PerformanceLabel.Parent = TopBarInfo

-- Círculo Dinâmico do FOV (Renderizado via Core do Roblox)
local FOVCircle = Instance.new("TextLabel") -- Usado como overlay nativo
FOVCircle.Size = UDim2.new(0, UIConfig.FOVRadius * 2, 0, UIConfig.FOVRadius * 2)
FOVCircle.Visible = false
FOVCircle.BackgroundTransparency = 1
FOVCircle.Text = ""
FOVCircle.Parent = ScreenGui

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Thickness = 1.5
FOVStroke.Color = UIConfig.FOVColor
FOVStroke.Parent = FOVCircle

local FOVCorner = Instance.new("UICorner")
FOVCorner.CornerRadius = UDim.new(1, 0)
FOVCorner.Parent = FOVCircle

-- [[ SISTEMA DE RENDERIZAÇÃO DE FPS & RELÓGIO COGNITIVO ]]
local LastIteration = os.clock()
local FrameHistory = {}

RunService.RenderStepped:Connect(function()
	local Now = os.clock()
	local Delta = Now - LastIteration
	LastIteration = Now
	table.insert(FrameHistory, 1, Delta)
	
	if #FrameHistory > 60 then
		table.remove(FrameHistory)
	end
	
	local TotalTime = 0
	for _, fTime in ipairs(FrameHistory) do
		TotalTime += fTime
	end
	
	local FPS = math.floor(#FrameHistory / TotalTime)
	local TimeString = os.date("%H:%M:%S")
	PerformanceLabel.Text = string.format("SYS_TIME: %s | FPS: %d | MS: %.2fms | STATUS: SECURE", TimeString, FPS, Delta * 1000)
	
	-- Atualiza posição do FOV baseado no Mouse
	if UIConfig.FOVCircleVisible then
		local MouseLocation = UserInputService:GetMouseLocation()
		FOVCircle.Position = UDim2.new(0, MouseLocation.X - UIConfig.FOVRadius, 0, MouseLocation.Y - UIConfig.FOVRadius - 36)
	end
end)

-- [[ GERENCIADOR DE POPUPS / NOTIFICAÇÕES PREMIUM ]]
local function ShowNotification(title, text, color)
	local Notification = Instance.new("CanvasGroup")
	Notification.Size = UDim2.new(0, 280, 0, 65)
	Notification.Position = UDim2.new(1, 300, 0.85, 0) -- Começa fora da tela
	Notification.BackgroundColor3 = Theme.CardBg
	Notification.Parent = ScreenGui
	
	local NotifCorner = Instance.new("UICorner")
	NotifCorner.CornerRadius = UDim.new(0, 8)
	NotifCorner.Parent = Notification
	
	local NotifStroke = Instance.new("UIStroke")
	NotifStroke.Color = color or Theme.AccentNeon
	NotifStroke.Thickness = 1
	NotifStroke.Parent = Notification
	
	local NotifTitle = Instance.new("TextLabel")
	NotifTitle.Size = UDim2.new(1, -20, 0, 25)
	NotifTitle.Position = UDim2.new(0, 12, 0, 5)
	NotifTitle.Text = title
	NotifTitle.TextColor3 = Theme.TextMain
	NotifTitle.Font = Enum.Font.GothamBold
	NotifTitle.TextSize = 13
	NotifTitle.TextXAlignment = Enum.TextXAlignment.Left
	NotifTitle.Parent = Notification
	
	local NotifText = Instance.new("TextLabel")
	NotifText.Size = UDim2.new(1, -20, 0, 30)
	NotifText.Position = UDim2.new(0, 12, 0, 25)
	NotifText.Text = text
	NotifText.TextColor3 = Theme.TextDark
	NotifText.Font = Enum.Font.Gotham
	NotifText.TextSize = 11
	NotifText.TextXAlignment = Enum.TextXAlignment.Left
	NotifText.Parent = Notification

	-- Animação de Entrada (Slide In)
	TweenService:Create(Notification, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Position = UDim2.new(1, -300, 0.85, 0)
	}):Play()
	
	task.delay(3.5, function()
		-- Animação de Saída (Fade e Slide Down)
		local OutTween = TweenService:Create(Notification, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
			Position = UDim2.new(1, 300, 0.85, 0),
			GroupTransparency = 1
		})
		OutTween:Play()
		OutTween.Completed:Connect(function()
			Notification:Destroy()
		end)
	end)
end

-- [[ SISTEMA DE ARRASTAR PREMIUM (ANTI-LAG) ]]
local Dragging, DragInput, DragStart, StartPosition

local function UpdateDrag(input)
	local delta = input.Position - DragStart
	MainFrame.Position = UDim2.new(StartPosition.X.Scale, StartPosition.X.Offset + delta.X, StartPosition.Y.Scale, StartPosition.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		Dragging = true
		DragStart = input.Position
		StartPosition = MainFrame.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				Dragging = false
			end
		end)
	end
end)

MainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		DragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == DragInput and Dragging then
		UpdateDrag(input)
	end
end)

-- [[ SISTEMA DE MINIMIZAÇÃO SUAVE ]]
local function ToggleUI()
	UIConfig.Opened = not UIConfig.Opened
	if not UIConfig.Opened then
		-- Minimizar Animação Cinematográfica
		local HideTween = TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.new(0, 850, 0, 0),
			GroupTransparency = 1
		})
		HideTween:Play()
		HideTween.Completed:Connect(function()
			MainFrame.Visible = false
			MinimizeIcon.Visible = true
			TweenService:Create(MinimizeIcon, TweenInfo.new(0.3, Enum.EasingStyle.Bounce), {Size = UDim2.new(0, 60, 0, 60)}):Play()
		end)
	else
		-- Reabrir Instantâneo / Fluido
		MainFrame.Visible = true
		MinimizeIcon.Visible = false
		TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Size = UDim2.new(0, 850, 0, 520),
			GroupTransparency = 0
		}):Play()
	end
end

MinimizeIcon.MouseButton1Click:Connect(ToggleUI)

-- Tecla padrão para abrir/fechar (Insert)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.Insert then
		ToggleUI()
	end
end)

-- [[ FABRICAÇÃO DE COMPONENTES INTERATIVOS (UI FACTORY) ]]
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ContentContainer

local Components = {}

function Components.CreateToggle(name, category, default, callback)
	local ToggleFrame = Instance.new("Frame")
	ToggleFrame.Size = UDim2.new(1, -10, 0, 38)
	ToggleFrame.BackgroundColor3 = Theme.CardBg
	ToggleFrame.BackgroundTransparency = 0.5
	ToggleFrame.BorderSizePixel = 0
	ToggleFrame.Parent = ContentContainer
	
	local TCorner = Instance.new("UICorner")
	TCorner.CornerRadius = UDim.new(0, 6)
	TCorner.Parent = ToggleFrame
	
	local TText = Instance.new("TextLabel")
	TText.Size = UDim2.new(0.7, 0, 1, 0)
	TText.Position = UDim2.new(0, 15, 0, 0)
	TText.Text = name
	TText.TextColor3 = Theme.TextMain
	TText.Font = Enum.Font.Gotham
	TText.TextSize = 13
	TText.TextXAlignment = Enum.TextXAlignment.Left
	TText.Parent = ToggleFrame
	
	local Switch = Instance.new("TextButton")
	Switch.Size = UDim2.new(0, 42, 0, 22)
	Switch.Position = UDim2.new(1, -55, 0.5, -11)
	Switch.BackgroundColor3 = default and Theme.AccentNeon or Color3.fromRGB(40, 45, 55)
	Switch.Text = ""
	Switch.Parent = ToggleFrame
	
	local SCorner = Instance.new("UICorner")
	SCorner.CornerRadius = UDim.new(1, 0)
	SCorner.Parent = Switch
	
	local Knob = Instance.new("Frame")
	Knob.Size = UDim2.new(0, 16, 0, 16)
	Knob.Position = default and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
	Knob.BackgroundColor3 = Theme.Background
	Knob.Parent = Switch
	
	local KCorner = Instance.new("UICorner")
	KCorner.CornerRadius = UDim.new(1, 0)
	KCorner.Parent = Knob
	
	local state = default
	Switch.MouseButton1Click:Connect(function()
		state = not state
		local targetPos = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
		local targetColor = state and Theme.AccentNeon or Color3.fromRGB(40, 45, 55)
		
		TweenService:Create(Knob, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {Position = targetPos}):Play()
		TweenService:Create(Switch, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {BackgroundColor3 = targetColor}):Play()
		
		callback(state)
	end)
	
	-- Hover Effect sutil
	ToggleFrame.MouseEnter:Connect(function()
		TweenService:Create(ToggleFrame, TweenInfo.new(0.2), {BackgroundTransparency = 0.2}):Play()
	end)
	ToggleFrame.MouseLeave:Connect(function()
		TweenService:Create(ToggleFrame, TweenInfo.new(0.2), {BackgroundTransparency = 0.5}):Play()
	end)
end

function Components.CreateSlider(name, min, max, default, callback)
	local SliderFrame = Instance.new("Frame")
	SliderFrame.Size = UDim2.new(1, -10, 0, 50)
	SliderFrame.BackgroundColor3 = Theme.CardBg
	SliderFrame.BackgroundTransparency = 0.5
	SliderFrame.Parent = ContentContainer
	
	local SCorner = Instance.new("UICorner")
	SCorner.CornerRadius = UDim.new(0, 6)
	SCorner.Parent = SliderFrame
	
	local SText = Instance.new("TextLabel")
	SText.Size = UDim2.new(0.5, 0, 0, 25)
	SText.Position = UDim2.new(0, 15, 0, 2)
	SText.Text = name
	SText.TextColor3 = Theme.TextMain
	SText.Font = Enum.Font.Gotham
	SText.TextSize = 13
	SText.TextXAlignment = Enum.TextXAlignment.Left
	SText.Parent = SliderFrame
	
	local ValueLabel = Instance.new("TextLabel")
	ValueLabel.Size = UDim2.new(0.4, 0, 0, 25)
	ValueLabel.Position = UDim2.new(1, -165, 0, 2)
	ValueLabel.Text = tostring(default)
	ValueLabel.TextColor3 = Theme.AccentNeon
	ValueLabel.Font = Enum.Font.Code
	ValueLabel.TextSize = 12
	ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
	ValueLabel.Parent = SliderFrame
	
	local SlideBar = Instance.new("TextButton")
	SlideBar.Size = UDim2.new(1, -30, 0, 6)
	SlideBar.Position = UDim2.new(0, 15, 0, 34)
	SlideBar.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
	SlideBar.Text = ""
	SlideBar.Parent = SliderFrame
	
	local SBCorner = Instance.new("UICorner")
	SBCorner.CornerRadius = UDim.new(1, 0)
	SBCorner.Parent = SlideBar
	
	local Fill = Instance.new("Frame")
	Fill.Size = UDim2.new((default - min)/(max - min), 0, 1, 0)
	Fill.BackgroundColor3 = Theme.AccentNeon
	Fill.Parent = SlideBar
	
	local FillCorner = Instance.new("UICorner")
	FillCorner.CornerRadius = UDim.new(1, 0)
	FillCorner.Parent = Fill
	
	-- Lógica de arrasto do Slider
	local IsSliding = false
	local function snap(input)
		local percentage = math.clamp((input.Position.X - SlideBar.AbsolutePosition.X) / SlideBar.AbsoluteSize.X, 0, 1)
		local value = math.floor(min + (max - min) * percentage)
		TweenService:Create(Fill, TweenInfo.new(0.1, Enum.EasingStyle.QuadOut), {Size = UDim2.new(percentage, 0, 1, 0)}):Play()
		ValueLabel.Text = tostring(value)
		callback(value)
	end
	
	SlideBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			IsSliding = true
			snap(input)
		end
	end)
	
	UserInputService.InputChanged:Connect(function(input)
		if IsSliding and input.UserInputType == Enum.UserInputType.MouseMovement then
			snap(input)
		end
	end)
	
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			IsSliding = false
		end
	end)
end

-- [[ POPULANDO A INTERFACE (EXEMPLO MODULAR DAS CATEGORIAS SOLICITADAS) ]]

-- 1. Seção VISUAL (ESP)
Components.CreateToggle("Ativar ESP Geral", "VISUAL", false, function(v)
	ShowNotification("VISUAL ENGINE", v and "Mapeamento bio-espacial ATIVADO" or "Mapeamento DESATIVADO", Theme.AccentNeon)
end)

Components.CreateToggle("ESP Linha", "VISUAL", false, function(v) end)
Components.CreateToggle("ESP Caixa", "VISUAL", false, function(v) end)

Components.CreateSlider("Render Distance (m)", 50, 2000, 500, function(value)
	-- Altera distância em tempo real aqui
end)

-- 2. Seção AIM
Components.CreateToggle("Ativar FOV", "AIM", false, function(v)
	UIConfig.FOVCircleVisible = v
	FOVCircle.Visible = v
end)

Components.CreateSlider("Tamanho do FOV", 30, 500, 100, function(v)
	UIConfig.FOVRadius = v
	FOVCircle.Size = UDim2.new(0, v * 2, 0, v * 2)
end)

-- Notificação Inicial de Boas-Vindas AAA
task.delay(1, function()
	ShowNotification("NEON CORE INFED", "Painel Competitivo Carregado com Sucesso.", Theme.AccentNeon)
end)
