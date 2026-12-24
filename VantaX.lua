
--[[
    VantaX | Blox Fruits FPS Optimizer
    Executor: Delta (Android)
    Version: 1.0
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "VantaX"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parent = CoreGui
pcall(function()
    if gethui then
        parent = gethui()
    end
end)
gui.Parent = parent

-- COLORS
local C = {
    bg = Color3.fromRGB(12, 14, 23),
    panel = Color3.fromRGB(19, 23, 36),
    cyan = Color3.fromRGB(0, 220, 255),
    purple = Color3.fromRGB(135, 80, 255),
    white = Color3.fromRGB(235, 240, 255),
    gray = Color3.fromRGB(115, 125, 150),
    green = Color3.fromRGB(50, 240, 155)
}

local function corner(obj, radius)
    local u = Instance.new("UICorner")
    u.CornerRadius = UDim.new(0, radius)
    u.Parent = obj
end

local function stroke(obj, color)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = 1
    s.Transparency = 0.3
    s.Parent = obj
end

local function label(parent, text, size, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextSize = size
    l.TextColor3 = color
    l.Font = Enum.Font.GothamMedium
    l.Parent = parent
    return l
end

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(275, 340)
main.Position = UDim2.new(0.5, -137, 0.5, -170)
main.BackgroundColor3 = C.bg
main.Parent = gui
main.Active = true
main.Draggable = true
corner(main, 12)
stroke(main, C.cyan)

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 62)
header.BackgroundColor3 = C.panel
header.Parent = main
corner(header, 12)

local title = label(header, "VANTAX", 21, C.cyan)
title.Position = UDim2.fromOffset(15, 7)
title.Size = UDim2.fromOffset(130, 27)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold

local subtitle = label(header, "PERFORMANCE SYSTEM", 9, C.gray)
subtitle.Position = UDim2.fromOffset(16, 34)
subtitle.Size = UDim2.fromOffset(160, 15)
subtitle.TextXAlignment = Enum.TextXAlignment.Left

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(27, 27)
close.Position = UDim2.new(1, -37, 0, 17)
close.Text = "—"
close.TextColor3 = C.cyan
close.TextSize = 17
close.BackgroundColor3 = C.bg
close.Parent = header
corner(close, 7)

-- FPS COUNTER
local fpsBox = Instance.new("TextLabel")
fpsBox.Size = UDim2.fromOffset(115, 34)
fpsBox.Position = UDim2.new(1, -125, 0, 12)
fpsBox.BackgroundColor3 = C.bg
fpsBox.TextColor3 = C.green
fpsBox.TextSize = 13
fpsBox.Font = Enum.Font.GothamBold
fpsBox.Text = "FPS: --"
fpsBox.Parent = gui
corner(fpsBox, 8)
stroke(fpsBox, C.green)
fpsBox.Active = true
fpsBox.Draggable = true

local frames = 0
local last = os.clock()

RunService.RenderStepped:Connect(function()
    frames += 1
    local now = os.clock()
    if now - last >= 0.5 then
        local fps = math.floor(frames / (now - last))
        fpsBox.Text = "FPS: " .. fps
        frames = 0
        last = now
    end
end)

-- ORIGINAL SETTINGS STORAGE
local originals = {}

local function save(obj, prop)
    originals[obj] = originals[obj] or {}
    if originals[obj][prop] == nil then
        local ok, value = pcall(function()
            return obj[prop]
        end)
        if ok then
            originals[obj][prop] = value
        end
    end
end

local function change(obj, prop, value)
    save(obj, prop)
    pcall(function()
        obj[prop] = value
    end)
end

local options = {
    shadows = false,
    particles = false,
    materials = false,
    water = false,
    post = false,
    boost = false
}

-- OPTIMIZATION ENGINE
local function optimize(obj)
    if options.shadows or options.boost then
        if obj:IsA("BasePart") then
            change(obj, "CastShadow", false)
        end
    end

    if options.particles or options.boost then
        if obj:IsA("ParticleEmitter")
        or obj:IsA("Trail")
        or obj:IsA("Beam")
        or obj:IsA("Smoke")
        or obj:IsA("Fire")
        or obj:IsA("Sparkles") then
            change(obj, "Enabled", false)
        end
    end

    if options.materials or options.boost then
        if obj:IsA("BasePart") then
            change(obj, "Material", Enum.Material.SmoothPlastic)
            change(obj, "Reflectance", 0)
        end
    end

    if options.post or options.boost then
        if obj:IsA("PostEffect") then
            change(obj, "Enabled", false)
        end
    end
end

local function apply()
    pcall(function()
        Lighting.GlobalShadows =
            not (options.shadows or options.boost)
    end)

    for _, obj in ipairs(workspace:GetDescendants()) do
        optimize(obj)
    end

    for _, obj in ipairs(Lighting:GetDescendants()) do
        optimize(obj)
    end

    if options.water or options.boost then
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            change(terrain, "WaterWaveSize", 0)
            change(terrain, "WaterWaveSpeed", 0)
            change(terrain, "WaterReflectance", 0)
        end
    end

    pcall(function()
        settings().Rendering.QualityLevel = 1
    end)
end

local function restore()
    for obj, properties in pairs(originals) do
        if obj and obj.Parent then
            for prop, value in pairs(properties) do
                pcall(function()
                    obj[prop] = value
                end)
            end
        end
    end
    originals = {}

    pcall(function()
        Lighting.GlobalShadows = true
    end)
end

-- AUTOMATIC OPTIMIZATION FOR NEW OBJECTS
workspace.DescendantAdded:Connect(function(obj)
    task.defer(function()
        optimize(obj)
    end)
end)

Lighting.DescendantAdded:Connect(function(obj)
    task.defer(function()
        optimize(obj)
    end)
end)

-- BUTTON CONTAINER
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(12, 72)
content.Size = UDim2.new(1, -24, 1, -83)
content.BackgroundTransparency = 1
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = content

local function createButton(name, description, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 39)
    button.BackgroundColor3 = C.panel
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = content
    corner(button, 7)
    stroke(button, C.gray)

    local text = label(button, name, 11, C.white)
    text.Position = UDim2.fromOffset(10, 3)
    text.Size = UDim2.new(0.65, 0, 0, 17)
    text.TextXAlignment = Enum.TextXAlignment.Left

    local desc = label(button, description, 8, C.gray)
    desc.Position = UDim2.fromOffset(10, 20)
    desc.Size = UDim2.new(0.75, 0, 0, 13)
    desc.TextXAlignment = Enum.TextXAlignment.Left

    local state = label(button, "OFF", 10, C.gray)
    state.Position = UDim2.new(1, -48, 0, 10)
    state.Size = UDim2.fromOffset(38, 20)

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        state.Text = enabled and "ON" or "OFF"
        state.TextColor3 = enabled and C.green or C.gray
        stroke(button, enabled and C.cyan or C.gray)
        callback(enabled)
    end)

    return button
end

createButton("FPS BOOST", "Otimização geral", function(v)
    options.boost = v
    if v then
        options.shadows = true
        options.particles = true
        options.materials = true
        options.water = true
        options.post = true
    end
    apply()
end)

createButton("ULTRA LOW", "Materiais e efeitos mínimos", function(v)
    options.materials = v
    options.post = v
    apply()
end)

createButton("NO SHADOWS", "Desativar sombras", function(v)
    options.shadows = v
    apply()
end)

createButton("NO PARTICLES", "Desativar partículas e trilhas", function(v)
    options.particles = v
    apply()
end)

createButton("LOW WATER", "Reduzir reflexos da água", function(v)
    options.water = v
    apply()
end)

createButton("RESTORE", "Restaurar propriedades salvas", function()
    restore()
    options = {
        shadows = false,
        particles = false,
        materials = false,
        water = false,
        post = false,
        boost = false
    }
end)

close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

-- FLOATING REOPEN BUTTON
local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(45, 45)
reopen.Position = UDim2.new(0, 15, 0.5, 0)
reopen.BackgroundColor3 = C.bg
reopen.Text = "V"
reopen.TextColor3 = C.cyan
reopen.TextSize = 22
reopen.Font = Enum.Font.GothamBold
reopen.Parent = gui
corner(reopen, 12)
stroke(reopen, C.cyan)

reopen.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

print("[VantaX] Performance System loaded.")
