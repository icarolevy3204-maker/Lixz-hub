
--[[
    VANTAX 2.0 | EXTREME FPS
    Blox Fruits | Delta Android
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer

local IMAGE_ID = "rbxassetid://1089519334891512389"

local C = {
    bg = Color3.fromRGB(9, 11, 21),
    panel = Color3.fromRGB(18, 22, 37),
    cyan = Color3.fromRGB(0, 220, 255),
    purple = Color3.fromRGB(130, 75, 255),
    white = Color3.fromRGB(240, 245, 255),
    gray = Color3.fromRGB(130, 140, 160),
    green = Color3.fromRGB(50, 240, 150)
}

-- CLEANUP
local guiParent = game:GetService("CoreGui")
pcall(function()
    guiParent = gethui()
end)

pcall(function()
    local old = guiParent:FindFirstChild("VantaX")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "VantaX"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = guiParent

-- HELPERS
local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function border(obj, color)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = 1
    s.Transparency = 0.25
    s.Parent = obj
end

local function makeText(parent, value, size, color)
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.Text = value
    t.TextSize = size
    t.TextColor3 = color
    t.Font = Enum.Font.GothamBold
    t.Parent = parent
    return t
end

local function draggable(frame, handle)
    local dragging = false
    local startPos, startInput

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            startInput = input.Position
            startPos = frame.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseMovement
        ) then
            local delta = input.Position - startInput
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

-- MAIN PANEL
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(285, 430)
main.Position = UDim2.new(0.5, -142, 0.5, -215)
main.BackgroundColor3 = C.bg
main.ClipsDescendants = true
main.Parent = gui
corner(main, 13)
border(main, C.cyan)

-- IMAGE BACKGROUND
local background = Instance.new("ImageLabel")
background.Size = UDim2.fromScale(1, 1)
background.BackgroundTransparency = 1
background.Image = IMAGE_ID
background.ImageTransparency = 0.75
background.ScaleType = Enum.ScaleType.Crop
background.Parent = main
background.ZIndex = 1

local overlay = Instance.new("Frame")
overlay.Size = UDim2.fromScale(1, 1)
overlay.BackgroundColor3 = C.bg
overlay.BackgroundTransparency = 0.12
overlay.Parent = main
overlay.ZIndex = 2
corner(overlay, 13)

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 65)
header.BackgroundColor3 = C.panel
header.BackgroundTransparency = 0.1
header.Parent = main
header.ZIndex = 3
corner(header, 12)

local title = makeText(header, "VANTAX", 23, C.cyan)
title.Position = UDim2.fromOffset(14, 5)
title.Size = UDim2.fromOffset(160, 29)
title.TextXAlignment = Enum.TextXAlignment.Left

local subtitle = makeText(header, "EXTREME PERFORMANCE / 2.0", 8, C.gray)
subtitle.Position = UDim2.fromOffset(15, 35)
subtitle.Size = UDim2.fromOffset(200, 16)
subtitle.TextXAlignment = Enum.TextXAlignment.Left

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(30, 30)
minimize.Position = UDim2.new(1, -40, 0, 17)
minimize.Text = "—"
minimize.TextColor3 = C.cyan
minimize.BackgroundColor3 = C.bg
minimize.Parent = header
minimize.ZIndex = 5
corner(minimize, 7)

draggable(main, header)

-- FLOATING ICON
local icon = Instance.new("ImageButton")
icon.Size = UDim2.fromOffset(48, 48)
icon.Position = UDim2.new(0, 15, 0.45, 0)
icon.Image = IMAGE_ID
icon.BackgroundColor3 = C.bg
icon.ScaleType = Enum.ScaleType.Crop
icon.Parent = gui
corner(icon, 12)
border(icon, C.cyan)
draggable(icon, icon)

-- FPS COUNTER
local fpsBox = Instance.new("TextLabel")
fpsBox.Size = UDim2.fromOffset(105, 32)
fpsBox.Position = UDim2.new(1, -115, 0, 15)
fpsBox.BackgroundColor3 = C.bg
fpsBox.Text = "FPS: --"
fpsBox.TextColor3 = C.green
fpsBox.TextSize = 13
fpsBox.Font = Enum.Font.GothamBold
fpsBox.Parent = gui
corner(fpsBox, 8)
border(fpsBox, C.green)
draggable(fpsBox, fpsBox)

local frameCount = 0
local lastTime = os.clock()

RunService.RenderStepped:Connect(function()
    frameCount += 1
    local now = os.clock()

    if now - lastTime >= 0.5 then
        fpsBox.Text = "FPS: " ..
            math.floor(frameCount / (now - lastTime))
        frameCount = 0
        lastTime = now
    end
end)

-- SETTINGS
local options = {
    shadows = false,
    particles = false,
    textures = false,
    materials = false,
    water = false,
    post = false,
    terrain = false
}

local saved = {}
local originalQuality
local originalShadow

local function setProperty(obj, property, value)
    if not obj then return end

    if not saved[obj] then
        saved[obj] = {}
    end

    if saved[obj][property] == nil then
        local ok, old = pcall(function()
            return obj[property]
        end)
        if ok then
            saved[obj][property] = old
        end
    end

    pcall(function()
        obj[property] = value
    end)
end

local function optimize(obj)
    if options.shadows and obj:IsA("BasePart") then
        setProperty(obj, "CastShadow", false)
    end

    if options.materials and obj:IsA("BasePart") then
        setProperty(obj, "Material", Enum.Material.SmoothPlastic)
        setProperty(obj, "Reflectance", 0)
    end

    if options.textures then
        if obj:IsA("Decal") or obj:IsA("Texture") then
            setProperty(obj, "Transparency", 1)
        end
    end

    if options.particles then
        if obj:IsA("ParticleEmitter")
        or obj:IsA("Trail")
        or obj:IsA("Beam")
        or obj:IsA("Smoke")
        or obj:IsA("Fire")
        or obj:IsA("Sparkles") then
            setProperty(obj, "Enabled", false)
        end
    end

    if options.post and obj:IsA("PostEffect") then
        setProperty(obj, "Enabled", false)
    end

    if options.terrain and obj:IsA("Clouds") then
        setProperty(obj, "Enabled", false)
    end
end

local function apply()
    if options.shadows then
        setProperty(Lighting, "GlobalShadows", false)
    end

    if options.post then
        setProperty(Lighting, "EnvironmentSpecularScale", 0)
        setProperty(Lighting, "EnvironmentDiffuseScale", 0)
    end

    local terrain = workspace:FindFirstChildOfClass("Terrain")

    if terrain and options.water then
        setProperty(terrain, "WaterWaveSize", 0)
        setProperty(terrain, "WaterWaveSpeed", 0)
        setProperty(terrain, "WaterReflectance", 0)
    end

    if terrain and options.terrain then
        setProperty(terrain, "Decoration", false)
    end

    for _, obj in ipairs(workspace:GetDescendants()) do
        optimize(obj)
    end

    for _, obj in ipairs(Lighting:GetDescendants()) do
        optimize(obj)
    end

    pcall(function()
        if originalQuality == nil then
            originalQuality = settings().Rendering.QualityLevel
        end
        settings().Rendering.QualityLevel = 1
    end)
end

-- AUTO OPTIMIZE NEW OBJECTS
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

-- RESTORE
local function restore()
    for obj, properties in pairs(saved) do
        if obj and obj.Parent then
            for property, value in pairs(properties) do
                pcall(function()
                    obj[property] = value
                end)
            end
        end
    end

    saved = {}

    if originalQuality ~= nil then
        pcall(function()
            settings().Rendering.QualityLevel = originalQuality
        end)
        originalQuality = nil
    end

    for key in pairs(options) do
        options[key] = false
    end

    if originalShadow ~= nil then
        pcall(function()
            Lighting.GlobalShadows = originalShadow
        end)
    end
end

-- SCROLL MENU
local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(11, 74)
scroll.Size = UDim2.new(1, -22, 1, -119)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = C.cyan
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = main
scroll.ZIndex = 4

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = scroll

local controls = {}

local function makeButton(name, description, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -4, 0, 42)
    b.BackgroundColor3 = C.panel
    b.Text = ""
    b.AutoButtonColor = false
    b.Parent = scroll
    b.ZIndex = 5
    corner(b, 8)
    border(b, C.gray)

    local t = makeText(b, name, 11, C.white)
    t.Position = UDim2.fromOffset(10, 4)
    t.Size = UDim2.new(0.75, 0, 0, 17)
    t.TextXAlignment = Enum.TextXAlignment.Left

    local d = makeText(b, description, 8, C.gray)
    d.Position = UDim2.fromOffset(10, 22)
    d.Size = UDim2.new(0.8, 0, 0, 13)
    d.TextXAlignment = Enum.TextXAlignment.Left

    local state = makeText(b, "OFF", 10, C.gray)
    state.Position = UDim2.new(1, -45, 0, 12)
    state.Size = UDim2.fromOffset(35, 18)

    local enabled = false

    local control = {}

    function control.update(value, silent)
        enabled = value
        state.Text = enabled and "ON" or "OFF"
        state.TextColor3 = enabled and C.green or C.gray
        b.BackgroundColor3 = enabled
            and Color3.fromRGB(17, 39, 48)
            or C.panel

        if not silent then callback(enabled) end
    end

    b.MouseButton1Click:Connect(function()
        control.update(not enabled)
    end)

    return control
end

local function setAll(value)
    for key in pairs(options) do
        options[key] = value
    end
    if value then
        apply()
    else
        restore()
    end

    for key, control in pairs(controls) do
        if key ~= "ultra" then
            control.update(value, true)
        end
    end
    controls.ultra.update(value, true)
end

controls.ultra = makeButton(
    "ULTRA LOW GRAPHICS",
    "Ativar todas as otimizações",
    function(v)
        setAll(v)
    end
)

controls.shadows = makeButton(
    "NO SHADOWS", "Desativar sombras",
    function(v)
        if v and originalShadow == nil then
            originalShadow = Lighting.GlobalShadows
        end
        options.shadows = v
        apply()
    end
)

controls.particles = makeButton(
    "NO PARTICLES", "Remover partículas e efeitos",
    function(v)
        options.particles = v
        apply()
    end
)

controls.textures = makeButton(
    "NO TEXTURES", "Ocultar decals e texturas",
    function(v)
        options.textures = v
        apply()
    end
)

controls.materials = makeButton(
    "LOW MATERIALS", "Materiais simplificados",
    function(v)
        options.materials = v
        apply()
    end
)

controls.water = makeButton(
    "LOW WATER", "Reduzir efeitos da água",
    function(v)
        options.water = v
        apply()
    end
)

controls.post = makeButton(
    "NO POST EFFECTS", "Reduzir efeitos de iluminação",
    function(v)
        options.post = v
        apply()
    end
)

controls.terrain = makeButton(
    "LOW TERRAIN", "Desativar decoração e nuvens",
    function(v)
        options.terrain = v
        apply()
    end
)

local reset = Instance.new("TextButton")
reset.Size = UDim2.new(1, -4, 0, 38)
reset.BackgroundColor3 = Color3.fromRGB(48, 20, 34)
reset.Text = "RESTORE ORIGINAL GRAPHICS"
reset.TextColor3 = Color3.fromRGB(255, 90, 110)
reset.Font = Enum.Font.GothamBold
reset.TextSize = 10
reset.Parent = scroll
reset.ZIndex = 5
corner(reset, 8)

reset.MouseButton1Click:Connect(function()
    restore()
    for _, control in pairs(controls) do
        control.update(false, true)
    end
end)

local footer = makeText(main, "VANTAX SYSTEM • DELTA EDITION", 8, C.gray)
footer.Position = UDim2.new(0, 0, 1, -27)
footer.Size = UDim2.new(1, 0, 0, 17)
footer.ZIndex = 5

minimize.MouseButton1Click:Connect(function()
    main.Visible = false
end)

icon.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

print("[VANTAX 2.0] Loaded successfully")
