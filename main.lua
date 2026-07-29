-- ============================================================
-- ██████╗██╗  ██╗██╗██╗██████╗ 
-- ██╔════╝██║  ██║██║██║██╔══██╗
-- ██║     ███████║██║██║██████╔╝
-- ██║     ██╔══██║██║██║██╔═══╝ 
-- ╚██████╗██║  ██║██║██║██║     
--  ╚═════╝╚═╝  ╚═╝╚═╝╚═╝╚═╝     
-- ============================================================
-- МИНИМАЛИСТИЧНОЕ ЧЁРНОЕ МЕНЮ
-- ESP + САЙЛЕНТ АИМ
-- ============================================================

repeat wait() until game:IsLoaded()

-- ============================================================
-- СЕРВИСЫ
-- ============================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- ============================================================
-- НАСТРОЙКИ
-- ============================================================
local Settings = {
    -- ESP
    ESP_Enabled = true,
    ESP_TeamCheck = true,
    ESP_Box = true,
    ESP_BoxColor = Color3.fromRGB(180, 180, 255),
    ESP_Name = true,
    ESP_NameColor = Color3.fromRGB(255, 255, 255),
    ESP_Distance = true,
    ESP_DistanceColor = Color3.fromRGB(200, 200, 200),
    ESP_HealthBar = true,
    ESP_HeadDot = true,
    ESP_MaxDistance = 400,
    ESP_ShowTeam = false,
    
    -- Аим
    Aim_Enabled = true,
    Aim_FOV = 45,
    Aim_Silent = true,
    Aim_VisibleCheck = true,
    Aim_Key = "RightMouseButton",
    Aim_Priority = "Closest",
    Aim_Smoothness = 3,
    Aim_Headshot = true,
    Aim_FriendlyFire = false,
}

-- ============================================================
-- СОЗДАНИЕ МЕНЮ
-- ============================================================
local Menu = {}

-- Цветовая схема
local Colors = {
    Background = Color3.fromRGB(15, 15, 18),
    BackgroundDark = Color3.fromRGB(10, 10, 12),
    BackgroundLight = Color3.fromRGB(25, 25, 30),
    Accent = Color3.fromRGB(180, 180, 255),
    AccentDark = Color3.fromRGB(130, 130, 200),
    Text = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(150, 150, 160),
    Border = Color3.fromRGB(40, 40, 48),
    ToggleOn = Color3.fromRGB(180, 180, 255),
    ToggleOff = Color3.fromRGB(60, 60, 70),
    SliderBg = Color3.fromRGB(30, 30, 38),
}

-- Создание GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CHIIP_Menu"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.DisplayOrder = 999
ScreenGui.ResetOnSpawn = false

-- Главный контейнер
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Colors.Background
MainFrame.BackgroundTransparency = 0.95
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
MainFrame.ZIndex = 10

-- Скругление углов
local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = MainFrame

-- Обводка
local Stroke = Instance.new("UIStroke")
Stroke.Color = Colors.Border
Stroke.Thickness = 1
Stroke.Transparency = 0.5
Stroke.Parent = MainFrame

-- Заголовок
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.BackgroundColor3 = Colors.BackgroundDark
TitleBar.BackgroundTransparency = 0.5
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 20, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "CHIIP v1.0"
TitleLabel.TextColor3 = Colors.Accent
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -38, 0, 7)
CloseButton.BackgroundColor3 = Colors.Background
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "✕"
CloseButton.TextColor3 = Colors.TextDim
CloseButton.TextSize = 16
CloseButton.Font = Enum.Font.GothamBold
CloseButton.AutoButtonColor = false
CloseButton.Parent = TitleBar

-- Список для скролла
local ScrollContainer = Instance.new("ScrollingFrame")
ScrollContainer.Size = UDim2.new(1, -24, 1, -56)
ScrollContainer.Position = UDim2.new(0, 12, 0, 52)
ScrollContainer.BackgroundTransparency = 1
ScrollContainer.BorderSizePixel = 0
ScrollContainer.ScrollBarThickness = 0
ScrollContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollContainer.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollContainer

-- ============================================================
-- ФУНКЦИИ ДЛЯ СОЗДАНИЯ ЭЛЕМЕНТОВ МЕНЮ
-- ============================================================

-- Разделитель
function CreateSection(Text)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 32)
    Frame.BackgroundTransparency = 1
    Frame.Parent = ScrollContainer
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -10, 1, 0)
    Label.Position = UDim2.new(0, 5, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = Text
    Label.TextColor3 = Colors.Accent
    Label.TextSize = 13
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame
    
    local Line = Instance.new("Frame")
    Line.Size = UDim2.new(1, 0, 0, 1)
    Line.Position = UDim2.new(0, 0, 1, -2)
    Line.BackgroundColor3 = Colors.Border
    Line.BackgroundTransparency = 0.5
    Line.BorderSizePixel = 0
    Line.Parent = Frame
end

-- Переключатель (Toggle)
function CreateToggle(LabelText, SettingKey, DefaultValue)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 34)
    Frame.BackgroundColor3 = Colors.BackgroundDark
    Frame.BackgroundTransparency = 0.8
    Frame.BorderSizePixel = 0
    Frame.Parent = ScrollContainer
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -56, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = LabelText
    Label.TextColor3 = Colors.Text
    Label.TextSize = 13
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame
    
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 38, 0, 22)
    ToggleBtn.Position = UDim2.new(1, -46, 0.5, -11)
    ToggleBtn.BackgroundColor3 = DefaultValue and Colors.ToggleOn or Colors.ToggleOff
    ToggleBtn.BackgroundTransparency = 0.3
    ToggleBtn.BorderSizePixel = 0
    ToggleBtn.Text = ""
    ToggleBtn.AutoButtonColor = false
    ToggleBtn.Parent = Frame
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(1, 0)
    ToggleCorner.Parent = ToggleBtn
    
    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0, 16, 0, 16)
    Dot.Position = DefaultValue and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8)
    Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Dot.BackgroundTransparency = 0.3
    Dot.BorderSizePixel = 0
    Dot.Parent = ToggleBtn
    
    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(1, 0)
    DotCorner.Parent = Dot
    
    local State = DefaultValue
    
    ToggleBtn.MouseButton1Click:Connect(function()
        State = not State
        Settings[SettingKey] = State
        ToggleBtn.BackgroundColor3 = State and Colors.ToggleOn or Colors.ToggleOff
        
        local TargetPos = State and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8)
        TweenService:Create(Dot, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = TargetPos
        }):Play()
    end)
    
    return {
        Toggle = ToggleBtn,
        Set = function(value)
            State = value
            Settings[SettingKey] = value
            ToggleBtn.BackgroundColor3 = value and Colors.ToggleOn or Colors.ToggleOff
            Dot.Position = value and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8)
        end,
        Get = function() return State end
    }
end

-- Слайдер
function CreateSlider(LabelText, SettingKey, Min, Max, DefaultValue)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 44)
    Frame.BackgroundColor3 = Colors.BackgroundDark
    Frame.BackgroundTransparency = 0.8
    Frame.BorderSizePixel = 0
    Frame.Parent = ScrollContainer
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.6, -10, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = LabelText
    Label.TextColor3 = Colors.Text
    Label.TextSize = 13
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame
    
    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Size = UDim2.new(0.4, -10, 1, 0)
    ValueLabel.Position = UDim2.new(0.6, 0, 0, 0)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Text = tostring(DefaultValue)
    ValueLabel.TextColor3 = Colors.Accent
    ValueLabel.TextSize = 13
    ValueLabel.Font = Enum.Font.Gotham
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
    ValueLabel.Parent = Frame
    
    local SliderBg = Instance.new("Frame")
    SliderBg.Size = UDim2.new(1, -24, 0, 4)
    SliderBg.Position = UDim2.new(0, 12, 1, -8)
    SliderBg.BackgroundColor3 = Colors.SliderBg
    SliderBg.BorderSizePixel = 0
    SliderBg.Parent = Frame
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(1, 0)
    SliderCorner.Parent = SliderBg
    
    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((DefaultValue - Min) / (Max - Min), 0, 1, 0)
    Fill.BackgroundColor3 = Colors.Accent
    Fill.BackgroundTransparency = 0.6
    Fill.BorderSizePixel = 0
    Fill.Parent = SliderBg
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(1, 0)
    FillCorner.Parent = Fill
    
    local Value = DefaultValue
    local SliderButton = Instance.new("TextButton")
    SliderButton.Size = UDim2.new(0, 12, 0, 12)
    SliderButton.Position = UDim2.new((DefaultValue - Min) / (Max - Min), -6, 0.5, -6)
    SliderButton.BackgroundColor3 = Colors.Accent
    SliderButton.BorderSizePixel = 0
    SliderButton.Text = ""
    SliderButton.AutoButtonColor = false
    SliderButton.Parent = SliderBg
    
    local SliderBtnCorner = Instance.new("UICorner")
    SliderBtnCorner.CornerRadius = UDim.new(1, 0)
    SliderBtnCorner.Parent = SliderButton
    
    local Dragging = false
    
    SliderButton.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            Dragging = true
        end
    end)
    
    SliderButton.InputEnded:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            Dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(Input)
        if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
            local MousePos = UserInputService:GetMouseLocation()
            local AbsPos = SliderBg.AbsolutePosition
            local AbsSize = SliderBg.AbsoluteSize
            
            local Percent = math.clamp((MousePos.X - AbsPos.X) / AbsSize.X, 0, 1)
            Value = math.round(Min + Percent * (Max - Min))
            
            Fill.Size = UDim2.new(Percent, 0, 1, 0)
            SliderButton.Position = UDim2.new(Percent, -6, 0.5, -6)
            ValueLabel.Text = tostring(Value)
            
            Settings[SettingKey] = Value
        end
    end)
    
    return {
        Set = function(val)
            Value = math.clamp(val, Min, Max)
            Settings[SettingKey] = Value
            local Percent = (Value - Min) / (Max - Min)
            Fill.Size = UDim2.new(Percent, 0, 1, 0)
            SliderButton.Position = UDim2.new(Percent, -6, 0.5, -6)
            ValueLabel.Text = tostring(Value)
        end,
        Get = function() return Value end
    }
end

-- Кнопка с выбором
function CreateDropdown(LabelText, SettingKey, Options, DefaultOption)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 34)
    Frame.BackgroundColor3 = Colors.BackgroundDark
    Frame.BackgroundTransparency = 0.8
    Frame.BorderSizePixel = 0
    Frame.Parent = ScrollContainer
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.5, -10, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = LabelText
    Label.TextColor3 = Colors.Text
    Label.TextSize = 13
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame
    
    local CurrentValue = DefaultOption or Options[1]
    Settings[SettingKey] = CurrentValue
    
    local DropBtn = Instance.new("TextButton")
    DropBtn.Size = UDim2.new(0.5, -16, 1, -6)
    DropBtn.Position = UDim2.new(0.5, 4, 0, 3)
    DropBtn.BackgroundColor3 = Colors.Background
    DropBtn.BackgroundTransparency = 0.5
    DropBtn.BorderSizePixel = 0
    DropBtn.Text = tostring(CurrentValue)
    DropBtn.TextColor3 = Colors.Text
    DropBtn.TextSize = 12
    DropBtn.Font = Enum.Font.Gotham
    DropBtn.AutoButtonColor = false
    DropBtn.Parent = Frame
    
    local DropCorner = Instance.new("UICorner")
    DropCorner.CornerRadius = UDim.new(0, 4)
    DropCorner.Parent = DropBtn
    
    local IsOpen = false
    local DropList = nil
    
    DropBtn.MouseButton1Click:Connect(function()
        if DropList then
            DropList:Destroy()
            DropList = nil
            IsOpen = false
            return
        end
        
        IsOpen = true
        DropList = Instance.new("Frame")
        DropList.Size = UDim2.new(1, 0, 0, #Options * 30)
        DropList.Position = UDim2.new(0, 0, 1, 2)
        DropList.BackgroundColor3 = Colors.BackgroundDark
        DropList.BackgroundTransparency = 0.95
        DropList.BorderSizePixel = 0
        DropList.ClipsDescendants = true
        DropList.ZIndex = 20
        DropList.Parent = Frame
        
        local ListCorner = Instance.new("UICorner")
        ListCorner.CornerRadius = UDim.new(0, 4)
        ListCorner.Parent = DropList
        
        local ListLayout = Instance.new("UIListLayout")
        ListLayout.Padding = UDim.new(0, 2)
        ListLayout.Parent = DropList
        
        for _, Option in ipairs(Options) do
            local Btn = Instance.new("TextButton")
            Btn.Size = UDim2.new(1, -4, 0, 28)
            Btn.Position = UDim2.new(0, 2, 0, 0)
            Btn.BackgroundColor3 = Colors.Background
            Btn.BackgroundTransparency = 0.8
            Btn.BorderSizePixel = 0
            Btn.Text = tostring(Option)
            Btn.TextColor3 = Colors.Text
            Btn.TextSize = 12
            Btn.Font = Enum.Font.Gotham
            Btn.AutoButtonColor = false
            Btn.Parent = DropList
            
            local BtnCorner = Instance.new("UICorner")
            BtnCorner.CornerRadius = UDim.new(0, 4)
            BtnCorner.Parent = Btn
            
            Btn.MouseButton1Click:Connect(function()
                CurrentValue = Option
                Settings[SettingKey] = Option
                DropBtn.Text = tostring(Option)
                DropList:Destroy()
                DropList = nil
                IsOpen = false
            end)
            
            Btn.MouseEnter:Connect(function()
                Btn.BackgroundTransparency = 0.5
            end)
            
            Btn.MouseLeave:Connect(function()
                Btn.BackgroundTransparency = 0.8
            end)
        end
    end)
    
    return {
        Set = function(val)
            CurrentValue = val
            Settings[SettingKey] = val
            DropBtn.Text = tostring(val)
        end,
        Get = function() return CurrentValue end
    }
end

-- ============================================================
-- ПОСТРОЕНИЕ МЕНЮ
-- ============================================================

-- ESP Секция
CreateSection("▸ ESP НАСТРОЙКИ")

local ESP_Toggle = CreateToggle("ESP", "ESP_Enabled", true)
local TeamCheck_Toggle = CreateToggle("Командная проверка", "ESP_TeamCheck", true)
local Box_Toggle = CreateToggle("Рамка", "ESP_Box", true)
local Name_Toggle = CreateToggle("Имя игрока", "ESP_Name", true)
local Distance_Toggle = CreateToggle("Дистанция", "ESP_Distance", true)
local Health_Toggle = CreateToggle("Полоска здоровья", "ESP_HealthBar", true)
local HeadDot_Toggle = CreateToggle("Точка на голове", "ESP_HeadDot", true)

-- Аим Секция
CreateSection("▸ АИМ НАСТРОЙКИ")

local Aim_Toggle = CreateToggle("Сайлент Аим", "Aim_Enabled", true)
local Silent_Toggle = CreateToggle("Бесшумный режим", "Aim_Silent", true)
local Visible_Toggle = CreateToggle("Проверка видимости", "Aim_VisibleCheck", true)
local Headshot_Toggle = CreateToggle("Наведение в голову", "Aim_Headshot", true)

local FOV_Slider = CreateSlider("FOV", "Aim_FOV", 0, 180, 45)
local Smooth_Slider = CreateSlider("Плавность", "Aim_Smoothness", 1, 20, 3)
local Distance_Slider = CreateSlider("Дальность ESP", "ESP_MaxDistance", 50, 800, 400)

local Priority_Drop = CreateDropdown("Приоритет цели", "Aim_Priority", {"Closest", "LowestHealth", "Crosshair"}, "Closest")
local AimKey_Drop = CreateDropdown("Кнопка аима", "Aim_Key", {"RightMouseButton", "LeftMouseButton", "MiddleMouseButton"}, "RightMouseButton")

-- ============================================================
-- ФУНКЦИИ ESP
-- ============================================================

local ESP_Container = Instance.new("Folder")
ESP_Container.Name = "ESP_Container"
ESP_Container.Parent = CoreGui

local ESP_Objects = {}

function IsVisible(From, To)
    local Params = RaycastParams.new()
    Params.FilterType = Enum.RaycastFilterType.Blacklist
    Params.FilterDescendantsInstances = {LocalPlayer.Character}
    local Result = workspace:Raycast(From, (To - From), Params)
    return not Result
end

function GetHeadPos(Player)
    local Char = Player.Character
    if not Char then return nil end
    local Head = Char:FindFirstChild("Head")
    if Head then return Head.Position end
    local HRP = Char:FindFirstChild("HumanoidRootPart")
    if HRP then return HRP.Position + Vector3.new(0, 1.5, 0) end
    return nil
end

function GetBodyPos(Player)
    local Char = Player.Character
    if not Char then return nil end
    local HRP = Char:FindFirstChild("HumanoidRootPart")
    if HRP then return HRP.Position end
    return nil
end

function CreateESP(Player)
    if ESP_Objects[Player] then
        ESP_Objects[Player]:Destroy()
        ESP_Objects[Player] = nil
    end
    
    local Gui = Instance.new("ScreenGui")
    Gui.Name = "ESP_" .. Player.Name
    Gui.Parent = ESP_Container
    Gui.ResetOnSpawn = false
    
    local Holder = Instance.new("Frame")
    Holder.Size = UDim2.new(0, 200, 0, 400)
    Holder.BackgroundTransparency = 1
    Holder.Parent = Gui
    
    local Box = Instance.new("Frame")
    Box.Size = UDim2.new(0, 0, 0, 0)
    Box.BackgroundTransparency = 0.7
    Box.BorderSizePixel = 1
    Box.BorderColor3 = Colors.Accent
    Box.BackgroundColor3 = Colors.Accent
    Box.BackgroundTransparency = 0.15
    Box.Parent = Holder
    
    local NameLabel = Instance.new("TextLabel")
    NameLabel.Size = UDim2.new(0, 200, 0, 16)
    NameLabel.BackgroundTransparency = 1
    NameLabel.Text = Player.Name
    NameLabel.TextColor3 = Colors.Text
    NameLabel.TextSize = 12
    NameLabel.Font = Enum.Font.GothamBold
    NameLabel.TextStrokeTransparency = 0.3
    NameLabel.TextStrokeColor3 = Color3.fromRGB(0,0,0)
    NameLabel.TextXAlignment = Enum.TextXAlignment.Center
    NameLabel.Parent = Holder
    
    local DistLabel = Instance.new("TextLabel")
    DistLabel.Size = UDim2.new(0, 200, 0, 14)
    DistLabel.BackgroundTransparency = 1
    DistLabel.Text = ""
    DistLabel.TextColor3 = Colors.TextDim
    DistLabel.TextSize = 11
    DistLabel.Font = Enum.Font.Gotham
    DistLabel.TextStrokeTransparency = 0.3
    DistLabel.TextStrokeColor3 = Color3.fromRGB(0,0,0)
    DistLabel.TextXAlignment = Enum.TextXAlignment.Center
    DistLabel.Parent = Holder
    
    local HealthBg = Instance.new("Frame")
    HealthBg.Size = UDim2.new(0, 40, 0, 3)
    HealthBg.BackgroundColor3 = Color3.fromRGB(30,30,30)
    HealthBg.BorderSizePixel = 0
    HealthBg.Parent = Holder
    
    local HealthBar = Instance.new("Frame")
    HealthBar.Size = UDim2.new(1, 0, 1, 0)
    HealthBar.BackgroundColor3 = Colors.Accent
    HealthBar.BorderSizePixel = 0
    HealthBar.Parent = HealthBg
    
    local HeadDot = Instance.new("Frame")
    HeadDot.Size = UDim2.new(0, 4, 0, 4)
    HeadDot.BackgroundColor3 = Colors.Accent
    HeadDot.BorderSizePixel = 0
    HeadDot.Parent = Holder
    
    ESP_Objects[Player] = {
        Gui = Gui,
        Holder = Holder,
        Box = Box,
        Name = NameLabel,
        Distance = DistLabel,
        HealthBg = HealthBg,
        HealthBar = HealthBar,
        HeadDot = HeadDot,
        Player = Player,
    }
end

function UpdateESP(Player)
    local Data = ESP_Objects[Player]
    if not Data then return end
    
    local Char = Player.Character
    if not Char then Data.Holder.Visible = false return end
    
    local Humanoid = Char:FindFirstChild("Humanoid")
    if not Humanoid or Humanoid.Health <= 0 then
        Data.Holder.Visible = false
        return
    end
    
    if Settings.ESP_TeamCheck and LocalPlayer.Team and Player.Team and LocalPlayer.Team == Player.Team then
        Data.Holder.Visible = false
        return
    end
    
    local Head = GetHeadPos(Player)
    local Body = GetBodyPos(Player)
    if not Head or not Body then Data.Holder.Visible = false return end
    
    local Dist = (Body - Camera.CFrame.Position).Magnitude
    if Dist > Settings.ESP_MaxDistance then
        Data.Holder.Visible = false
        return
    end
    
    local HeadScreen, HeadVis = Camera:WorldToScreenPoint(Head)
    local BodyScreen, BodyVis = Camera:WorldToScreenPoint(Body)
    
    if not HeadVis or not BodyVis then
        Data.Holder.Visible = false
        return
    end
    
    Data.Holder.Visible = true
    
    local Height = math.abs(HeadScreen.Y - BodyScreen.Y) + 20
    local Width = Height * 0.45
    local X = BodyScreen.X - Width / 2
    local Y = HeadScreen.Y - 10
    
    Data.Holder.Position = UDim2.new(0, X, 0, Y)
    Data.Holder.Size = UDim2.new(0, Width, 0, Height + 20)
    
    Data.Box.Size = UDim2.new(1, 0, 1, -20)
    Data.Box.BorderColor3 = Settings.ESP_Box and Colors.Accent or Color3.fromRGB(0,0,0)
    Data.Box.BackgroundColor3 = Settings.ESP_Box and Colors.Accent or Color3.fromRGB(0,0,0)
    Data.Box.BackgroundTransparency = Settings.ESP_Box and 0.15 or 1
    Data.Box.Visible = Settings.ESP_Box
    
    Data.Name.Visible = Settings.ESP_Name
    Data.Name.Position = UDim2.new(0, 0, 1, -2)
    Data.Name.TextColor3 = Settings.ESP_NameColor
    
    Data.Distance.Visible = Settings.ESP_Distance
    Data.Distance.Position = UDim2.new(0, 0, 1, 14)
    Data.Distance.Text = string.format("%.0fm", Dist)
    
    Data.HealthBg.Visible = Settings.ESP_HealthBar
    local Health = Humanoid.Health / Humanoid.MaxHealth
    Data.HealthBg.Position = UDim2.new(0.5, -20, 1, -28)
    Data.HealthBar.Size = UDim2.new(Health, 0, 1, 0)
    Data.HealthBar.BackgroundColor3 = Color3.fromRGB(255 * (1 - Health), 255 * Health, 0)
    
    Data.HeadDot.Visible = Settings.ESP_HeadDot
    Data.HeadDot.Position = UDim2.new(0.5, -2, 0, -5)
    Data.HeadDot.BackgroundColor3 = Colors.Accent
end

function SetupAllESP()
    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer then CreateESP(Player) end
    end
    
    Players.PlayerAdded:Connect(function(Player)
        if Player ~= LocalPlayer then CreateESP(Player) end
    end)
    
    Players.PlayerRemoving:Connect(function(Player)
        if ESP_Objects[Player] then
            ESP_Objects[Player].Gui:Destroy()
            ESP_Objects[Player] = nil
        end
    end)
end

-- ============================================================
-- САЙЛЕНТ АИМ
-- ============================================================

function GetBestTarget()
    local AimKey = Settings.Aim_Key
    local KeyMap = {
        RightMouseButton = Enum.UserInputType.MouseButton2,
        LeftMouseButton = Enum.UserInputType.MouseButton1,
        MiddleMouseButton = Enum.UserInputType.MouseButton3,
    }
    
    if not UserInputService:IsMouseButtonPressed(KeyMap[AimKey]) then
        return nil
    end
    
    local BestTarget = nil
    local BestScore = math.huge
    local CameraPos = Camera.CFrame.Position
    local CameraLook = Camera.CFrame.LookVector
    
    for _, Player in pairs(Players:GetPlayers()) do
        if Player == LocalPlayer then continue end
        if not Settings.Aim_FriendlyFire and LocalPlayer.Team and Player.Team and LocalPlayer.Team == Player.Team then
            continue
        end
        
        local Char = Player.Character
        if not Char then continue end
        
        local Humanoid = Char:FindFirstChild("Humanoid")
        if not Humanoid or Humanoid.Health <= 0 then continue end
        
        local TargetPos = Settings.Aim_Headshot and GetHeadPos(Player) or GetBodyPos(Player)
        if not TargetPos then continue end
        
        if Settings.Aim_VisibleCheck and not IsVisible(CameraPos, TargetPos) then
            continue
        end
        
        local Direction = (TargetPos - CameraPos).Unit
        local Angle = math.deg(math.acos(CameraLook:Dot(Direction)))
        
        if Settings.Aim_FOV > 0 and Angle > Settings.Aim_FOV then
            continue
        end
        
        local Score
        if Settings.Aim_Priority == "Closest" then
            Score = (TargetPos - CameraPos).Magnitude
        elseif Settings.Aim_Priority == "LowestHealth" then
            Score = Humanoid.Health / Humanoid.MaxHealth * 1000
        else
            Score = Angle
        end
        
        if Score < BestScore then
            BestScore = Score
            BestTarget = { Position = TargetPos }
        end
    end
    
    return BestTarget
end

local AimThread = nil

function StartAim()
    if AimThread then return end
    
    AimThread = RunService.RenderStepped:Connect(function()
        if not Settings.Aim_Enabled then return end
        
        local Target = GetBestTarget()
        if not Target then return end
        
        if Settings.Aim_Silent then
            local TargetPos = Target.Position
            local NewCFrame = CFrame.new(Camera.CFrame.Position, TargetPos)
            
            if Settings.Aim_Smoothness > 1 then
                local CurrentLook = Camera.CFrame.LookVector
                local TargetLook = NewCFrame.LookVector
                local LerpFactor = 1 / Settings.Aim_Smoothness
                local SmoothLook = CurrentLook:Lerp(TargetLook, LerpFactor)
                NewCFrame = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position + SmoothLook)
            end
            
            Camera.CFrame = NewCFrame
        end
    end)
end

-- ============================================================
-- ОБНОВЛЕНИЕ ESP
-- ============================================================

RunService.RenderStepped:Connect(function()
    if not Settings.ESP_Enabled then return end
    for Player, Data in pairs(ESP_Objects) do
        pcall(function() UpdateESP(Player) end)
    end
end)

-- ============================================================
-- УПРАВЛЕНИЕ ОКНОМ (Закрытие / Перетаскивание)
-- ============================================================

CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- Перетаскивание
local Dragging = false
local DragStart = nil
local StartPos = nil

TitleBar.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
        DragStart = Input.Position
        StartPos = MainFrame.Position
    end
end)

TitleBar.InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(Input)
    if Dragging and Input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = Input.Position - DragStart
        MainFrame.Position = UDim2.new(
            StartPos.X.Scale,
            StartPos.X.Offset + Delta.X,
            StartPos.Y.Scale,
            StartPos.Y.Offset + Delta.Y
        )
    end
end)

-- ============================================================
-- ХОТКЕИ
-- ============================================================

UserInputService.InputBegan:Connect(function(Input, Processed)
    if Processed then return end
    
    if Input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- ============================================================
-- ЗАПУСК
-- ============================================================

SetupAllESP()
StartAim()

print("[CHIIP] Чит загружен! Нажми Insert для открытия меню.")
print("[CHIIP] Автор: CHIIP-SEEK")