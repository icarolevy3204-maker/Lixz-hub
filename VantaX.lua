
--[[
    VANTAX HUB
    BLOOD RED EDITION
    BLOX FRUITS | DELTA
    LUNYX
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

-- CONFIGURATION
local FPS = 120
local Enabled = false
local Optimized = {}

-- FPS CAP
if typeof(setfpscap) == "function" then
    pcall(setfpscap, FPS)
end

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "VantaXHub"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local success = pcall(function()
    GUI.Parent = game:GetService("CoreGui")
end)

if not success or not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

-- COLORS
local RED = Color3.fromRGB(190, 0, 25)
local BLOOD = Color3.fromRGB(65, 0, 8)
local DARK = Color3.fromRGB(25, 0, 4)
local WHITE = Color3.fromRGB(255, 255, 255)

-- MAIN PANEL
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(280, 205)
Main.Position = UDim2.new(0.5, -140, 0.5, -102)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = RED
Stroke.Thickness = 2
Stroke.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = BLOOD
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -55, 1, 0)
Title.Position = UDim2.fromOffset(14, 0)
Title.BackgroundTransparency = 1
Title.Text = "VantaX Hub"
Title.TextColor3 = WHITE
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 35)
Close.Position = UDim2.new(1, -42, 0, 6)
Close.BackgroundColor3 = RED
Close.Text = "X"
Close.TextColor3 = WHITE
Close.TextSize = 16
Close.Font = Enum.Font.GothamBold
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

-- SUBTITLE
local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -20, 0, 25)
Subtitle.Position = UDim2.fromOffset(10, 55)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "BLOX FRUITS  |  PERFORMANCE"
Subtitle.TextColor3 = Color3.fromRGB(220, 100, 110)
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.GothamBold
Subtitle.Parent = Main

-- FPS BUTTON
local Boost = Instance.new("TextButton")
Boost.Size = UDim2.new(1, -30, 0, 43)
Boost.Position = UDim2.fromOffset(15, 92)
Boost.BackgroundColor3 = RED
Boost.Text = "FPS BOOST: OFF"
Boost.TextColor3 = WHITE
Boost.TextSize = 15
Boost.Font = Enum.Font.GothamBold
Boost.Parent = Main

Instance.new("UICorner", Boost).CornerRadius = UDim.new(0, 8)

-- STATUS
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.fromOffset(10, 143)
Status.BackgroundTransparency = 1
Status.Text = "STATUS: STANDBY"
Status.TextColor3 = Color3.fromRGB(180, 180, 180)
Status.TextSize = 12
Status.Font = Enum.Font.Gotham
Status.Parent = Main

local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 20)
Footer.Position = UDim2.fromOffset(0, 178)
Footer.BackgroundTransparency = 1
Footer.Text = "VANTAX HUB  •  BLOOD EDITION"
Footer.TextColor3 = RED
Footer.TextSize = 9
Footer.Font = Enum.Font.GothamBold
Footer.Parent = Main

-- SAVE ORIGINAL PROPERTIES
local function Change(obj, property, value)
    Optimized[obj] = Optimized[obj] or {}

    if Optimized[obj][property] == nil then
        local ok, original = pcall(function()
            return obj[property]
        end)

        if not ok then return end
        Optimized[obj][property] = original
    end

    pcall(function()
        obj[property] = value
    end)
end

-- OPTIMIZATION
local function Optimize(obj)
    if not Enabled then return end

    if obj:IsA("ParticleEmitter")
    or obj:IsA("Trail")
    or obj:IsA("Beam")
    or obj:IsA("Fire")
    or obj:IsA("Smoke")
    or obj:IsA("Sparkles") then
        Change(obj, "Enabled", false)

    elseif obj:IsA("PostEffect") then
        Change(obj, "Enabled", false)

    elseif obj:IsA("Decal")
    or obj:IsA("Texture") then
        Change(obj, "Transparency", 1)

    elseif obj:IsA("BasePart") then
        Change(obj, "CastShadow", false)
    end
end

local function Restore()
    for obj, properties in pairs(Optimized) do
        if obj.Parent then
            for property, original in pairs(properties) do
                pcall(function()
                    obj[property] = original
                end)
            end
        end
    end

    table.clear(Optimized)
end

local function Activate()
    Enabled = true

    Lighting.GlobalShadows = false
    Lighting.FogEnd = 100000
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0

    for _, obj in ipairs(Workspace:GetDescendants()) do
        Optimize(obj)
    end

    Status.Text = "STATUS: OPTIMIZED"
    Status.TextColor3 = Color3.fromRGB(255, 65, 75)
    Boost.Text = "FPS BOOST: ON"
    Boost.BackgroundColor3 = Color3.fromRGB(100, 0, 12)
end

local function Deactivate()
    Enabled = false
    Restore()

    Status.Text = "STATUS: DISABLED"
    Status.TextColor3 = Color3.fromRGB(180, 180, 180)
    Boost.Text = "FPS BOOST: OFF"
    Boost.BackgroundColor3 = RED
end

Workspace.DescendantAdded:Connect(function(obj)
    if Enabled then
        task.defer(Optimize, obj)
    end
end)

-- BUTTON
Boost.MouseButton1Click:Connect(function()
    if Enabled then
        Deactivate()
    else
        Activate()
    end
end)

-- CLOSE
Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- DRAG MOBILE + PC
local Dragging = false
local DragInput
local DragStart
local StartPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                Dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        DragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if Dragging and input == DragInput then
        local Delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

print("[VantaX Hub] Loaded successfully!")
print("[VantaX Hub] Blood Edition | FPS:", FPS)
