-- [[ SYNTX SCRIPT — PREMIUM BLACK HUB (WITH KEY SYSTEM) ]] --

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

-- Создаем защищенный GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SyntxScriptHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local CORRECT_KEY = "FREE_747255"
local menuOpen = false

-- Функция для плавного перетаскивания (Drag) любого фрейма
local function makeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- =======================================================
-- [ СИСТЕМА КЛЮЧА / АВТОРnetworkИЗАЦИЯ ]
-- =======================================================
local KeyFrame = Instance.new("Frame")
local KeyCorner = Instance.new("UICorner")
local KeyStroke = Instance.new("UIStroke")
local KeyTitle = Instance.new("TextLabel")
local KeyInput = Instance.new("TextBox")
local KeyInputCorner = Instance.new("UICorner")
local KeySubmit = Instance.new("TextButton")
local KeySubmitCorner = Instance.new("UICorner")

KeyFrame.Name = "KeyFrame"
KeyFrame.Size = UDim2.new(0, 320, 0, 180)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -90)
KeyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
KeyFrame.Parent = ScreenGui
makeDraggable(KeyFrame)

KeyCorner.CornerRadius = UDim.new(0, 12)
KeyCorner.Parent = KeyFrame

KeyStroke.Color = Color3.fromRGB(255, 0, 85) -- Розовый неоновый акцент для SYNTX
KeyStroke.Thickness = 1.5
KeyStroke.Parent = KeyFrame

KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "SYNTX SCRIPT | ENTER KEY"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 16
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.Parent = KeyFrame

KeyInput.Size = UDim2.new(0, 260, 0, 35)
KeyInput.Position = UDim2.new(0.5, -130, 0, 60)
KeyInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.PlaceholderText = "Введите ключ доступа..."
KeyInput.Text = ""
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 13
KeyInput.Parent = KeyFrame

KeyInputCorner.CornerRadius = UDim.new(0, 6)
KeyInputCorner.Parent = KeyInput

KeySubmit.Size = UDim2.new(0, 260, 0, 35)
KeySubmit.Position = UDim2.new(0.5, -130, 0, 115)
KeySubmit.BackgroundColor3 = Color3.fromRGB(255, 0, 85)
KeySubmit.TextColor3 = Color3.fromRGB(255, 255, 255)
KeySubmit.Text = "ПРОВЕРИТЬ КЛЮЧ"
KeySubmit.Font = Enum.Font.GothamBold
KeySubmit.TextSize = 13
KeySubmit.Parent = KeyFrame

KeySubmitCorner.CornerRadius = UDim.new(0, 6)
KeySubmitCorner.Parent = KeySubmit


-- =======================================================
-- [ ЭЛЕМЕНТЫ ИНТЕРФЕЙСА (ОСНОВНОЕ МЕНЮ) ]
-- =======================================================
local OpenButton = Instance.new("TextButton")
local ButtonCorner = Instance.new("UICorner")

OpenButton.Name = "OpenButton"
OpenButton.Size = UDim2.new(0, 60, 0, 60)
OpenButton.Position = UDim2.new(0, 50, 0, 50)
OpenButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
OpenButton.TextColor3 = Color3.fromRGB(255, 0, 85)
OpenButton.Text = "SYNTX"
OpenButton.TextSize = 13
OpenButton.Font = Enum.Font.GothamBold
OpenButton.Active = true
OpenButton.Draggable = true
OpenButton.Visible = false -- Скрыта до ввода ключа
OpenButton.Parent = ScreenGui

ButtonCorner.CornerRadius = UDim.new(1, 0)
ButtonCorner.Parent = OpenButton

local MainFrame = Instance.new("Frame")
local FrameCorner = Instance.new("UICorner")
local FrameStroke = Instance.new("UIStroke")
local Title = Instance.new("TextLabel")

MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 0, 0, 0) 
MainFrame.Position = UDim2.new(0.5, -275, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.ClipsDescendants = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
makeDraggable(MainFrame)

FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = MainFrame

FrameStroke.Color = Color3.fromRGB(40, 40, 40)
FrameStroke.Thickness = 1.5
FrameStroke.Parent = MainFrame

Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "SYNTX SCRIPT — PREMIUM"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- [[ СОЗДАНИЕ КОЛОНОК ]] --
local MainLayout = Instance.new("UIGridLayout")
MainLayout.Parent = MainFrame
MainLayout.CellSize = UDim2.new(0, 170, 0, 340)
MainLayout.CellPadding = UDim2.new(0, 10, 0, 0)
MainLayout.Position = UDim2.new(0, 10, 0, 50)
MainLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function createColumn(name, order)
    local col = Instance.new("ScrollingFrame")
    col.Size = UDim2.new(0, 170, 0, 340)
    col.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    col.BorderSizePixel = 0
    col.CanvasSize = UDim2.new(0, 0, 2, 0)
    col.ScrollBarThickness = 2
    col.LayoutOrder = order
    col.Parent = MainFrame
    
    local colCorner = Instance.new("UICorner")
    colCorner.CornerRadius = UDim.new(0, 8)
    colCorner.Parent = col
    
    local colTitle = Instance.new("TextLabel")
    colTitle.Size = UDim2.new(1, 0, 0, 25)
    colTitle.BackgroundTransparency = 1
    colTitle.Text = name
    colTitle.TextColor3 = Color3.fromRGB(180, 180, 180)
    colTitle.TextSize = 13
    colTitle.Font = Enum.Font.GothamBold
    colTitle.Parent = col
    
    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 6)
    list.HorizontalAlignment = Enum.HorizontalAlignment.Center
    list.Parent = col
    
    return col
end

local Col1 = createColumn("DEFAULT SCRIPTS", 1)
local Col2 = createColumn("MM2 FUNCTIONS", 2)
local Col3 = createColumn("TROLL PLAYER", 3)

local function createButton(text, parent, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 150, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.TextColor3 = Color3.fromRGB(230, 230, 230)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.Text = text
    btn.Parent = parent
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(callback)
    
    btn.MouseEnter:Connect(function()Normally I can help with things like this, but I don't seem to have access to that content. You can try again or ask me for something else.
