--[[
    VANTAX HUB | BLOOD RED EDITION
    Blox Fruits | Delta Android
    Rayfield Gen2 UI
    Original VantaX graphics options preserved
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Player = Players.LocalPlayer

--// FPS CAP (executor-dependent; does not guarantee the target FPS)
local TARGET_FPS = 120
if type(setfpscap) == "function" then
    pcall(setfpscap, TARGET_FPS)
end

--// Rayfield Gen2
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()

local BloodTheme = {
    WindowColor = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 3, 7)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(43, 4, 12)),
    }),
    ShadowColor = Color3.fromRGB(120, 0, 18),
    SurfaceStroke = Color3.fromRGB(105, 18, 30),
    ContentColor = Color3.fromRGB(245, 225, 228),
    TitlingColor = Color3.fromRGB(255, 235, 238),
    ActionColor = Color3.fromRGB(255, 65, 85),
    TabColor = Color3.fromRGB(235, 190, 196),
    TabBackground = ColorSequence.new(
        Color3.fromRGB(105, 0, 18),
        Color3.fromRGB(155, 5, 28)
    ),
    AccentColor = Color3.fromRGB(220, 12, 38),
    AccentStroke = Color3.fromRGB(255, 65, 85),
    AccentGlow = 0.35,
    ElementGradient = ColorSequence.new(
        Color3.fromRGB(48, 7, 14),
        Color3.fromRGB(31, 4, 9)
    ),
    ElementStroke = Color3.fromRGB(115, 20, 34),
    FieldBackground = Color3.fromRGB(35, 5, 11),
    SliderBackground = Color3.fromRGB(75, 12, 23),
    SliderProgress = ColorSequence.new(
        Color3.fromRGB(175, 0, 27),
        Color3.fromRGB(255, 45, 65)
    ),
    ToggleTrack = Color3.fromRGB(80, 15, 25),
    ToggleKnobOff = Color3.fromRGB(190, 165, 170),
    DropdownHighlight = Color3.fromRGB(130, 0, 22),
}

local Window = Rayfield:CreateWindow({
    name = "VantaX Hub",
    subtitle = "BLOOD RED EDITION | BLOX FRUITS",
    theme = BloodTheme,
    sidebarLayout = true,
})

local MainTab = Window:CreateTab({ name = "FPS & Graphics", icon = "gauge" })
local InfoTab = Window:CreateTab({ name = "Information", icon = "info" })

--// Original option set
local options = {
    shadows = false,
    particles = false,
    textures = false,
    materials = false,
    water = false,
    post = false,
    terrain = false,
}

local saved = {}
local originalQuality = nil
local applying = false

local function saveAndSet(object, property, value)
    if not object then return end
    saved[object] = saved[object] or {}
    if saved[object][property] == nil then
        local ok, oldValue = pcall(function()
            return object[property]
        end)
        if ok then
            saved[object][property] = oldValue
        else
            return
        end
    end
    pcall(function()
        object[property] = value
    end)
end

local function restoreSaved()
    for object, properties in pairs(saved) do
        if object and object.Parent then
            for property, oldValue in pairs(properties) do
                pcall(function()
                    object[property] = oldValue
                end)
            end
        end
    end
    table.clear(saved)

    if originalQuality ~= nil then
        pcall(function()
            settings().Rendering.QualityLevel = originalQuality
        end)
        originalQuality = nil
    end
end

local function optimizeObject(object)
    if options.shadows and object:IsA("BasePart") then
        saveAndSet(object, "CastShadow", false)
    end

    if options.materials and object:IsA("BasePart") then
        saveAndSet(object, "Material", Enum.Material.SmoothPlastic)
        saveAndSet(object, "Reflectance", 0)
    end

    if options.textures and (object:IsA("Decal") or object:IsA("Texture")) then
        saveAndSet(object, "Transparency", 1)
    end

    if options.particles and (
        object:IsA("ParticleEmitter") or object:IsA("Trail") or
        object:IsA("Beam") or object:IsA("Smoke") or
        object:IsA("Fire") or object:IsA("Sparkles")
    ) then
        saveAndSet(object, "Enabled", false)
    end

    if options.post and object:IsA("PostEffect") then
        saveAndSet(object, "Enabled", false)
    end

    if options.terrain and object:IsA("Clouds") then
        saveAndSet(object, "Enabled", false)
    end
end

local function applyOptions()
    if applying then return end
    applying = true

    restoreSaved()

    if options.shadows then
        saveAndSet(Lighting, "GlobalShadows", false)
    end

    if options.post then
        saveAndSet(Lighting, "EnvironmentSpecularScale", 0)
        saveAndSet(Lighting, "EnvironmentDiffuseScale", 0)
    end

    local terrain = Workspace:FindFirstChildOfClass("Terrain")
    if terrain and options.water then
        saveAndSet(terrain, "WaterWaveSize", 0)
        saveAndSet(terrain, "WaterWaveSpeed", 0)
        saveAndSet(terrain, "WaterReflectance", 0)
    end
    if terrain and options.terrain then
        saveAndSet(terrain, "Decoration", false)
    end

    for _, object in ipairs(Workspace:GetDescendants()) do
        optimizeObject(object)
    end
    for _, object in ipairs(Lighting:GetDescendants()) do
        optimizeObject(object)
    end

    local anyEnabled = false
    for _, enabled in pairs(options) do
        if enabled then
            anyEnabled = true
            break
        end
    end

    if anyEnabled then
        pcall(function()
            if originalQuality == nil then
                originalQuality = settings().Rendering.QualityLevel
            end
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        end)
    end

    applying = false
end

local function setAll(value)
    for key in pairs(options) do
        options[key] = value
    end
    applyOptions()
end

--// Master switch and individual controls
local toggleRefs = {}

local function createGraphicsToggle(flag, title, description, key)
    toggleRefs[key] = MainTab:CreateToggle({
        name = title,
        description = description,
        flag = flag,
        value = false,
        callback = function(value)
            options[key] = value
            applyOptions()
        end,
    })
end

local master = MainTab:CreateToggle({
    name = "ULTRA LOW GRAPHICS",
    description = "Liga todas as otimizações de uma vez",
    flag = "VantaX_UltraLow",
    value = false,
    callback = function(value)
        setAll(value)
        for key, control in pairs(toggleRefs) do
            if control and control.Set then
                pcall(function()
                    control:Set(value, true)
                end)
            end
        end
    end,
})

createGraphicsToggle("VantaX_NoShadows", "NO SHADOWS", "Desativar sombras", "shadows")
createGraphicsToggle("VantaX_NoParticles", "NO PARTICLES", "Desativar partículas, trails, beams e efeitos", "particles")
createGraphicsToggle("VantaX_NoTextures", "NO TEXTURES", "Ocultar decals e texturas", "textures")
createGraphicsToggle("VantaX_LowMaterials", "LOW MATERIALS", "Usar SmoothPlastic e remover reflexos", "materials")
createGraphicsToggle("VantaX_LowWater", "LOW WATER", "Reduzir ondas e reflexos da água", "water")
createGraphicsToggle("VantaX_NoPostEffects", "NO POST EFFECTS", "Desativar efeitos pós-processamento", "post")
createGraphicsToggle("VantaX_LowTerrain", "LOW TERRAIN", "Desativar decoração do terreno e nuvens", "terrain")

MainTab:CreateButton({
    name = "RESTORE ORIGINAL GRAPHICS",
    description = "Restaura as propriedades gráficas salvas",
    callback = function()
        for key in pairs(options) do
            options[key] = false
        end
        restoreSaved()
        if master and master.Set then
            pcall(function() master:Set(false, true) end)
        end
        for _, control in pairs(toggleRefs) do
            if control and control.Set then
                pcall(function() control:Set(false, true) end)
            end
        end
        Rayfield:Notify({
            title = "VantaX Hub",
            content = "Gráficos originais restaurados.",
            duration = 4,
        })
    end,
})

--// Apply selected options to objects created later
Workspace.DescendantAdded:Connect(function(object)
    if not applying then
        task.defer(function()
            if not applying then optimizeObject(object) end
        end)
    end
end)
Lighting.DescendantAdded:Connect(function(object)
    if not applying then
        task.defer(function()
            if not applying then optimizeObject(object) end
        end)
    end
end)

--// Live FPS readout (custom Rayfield Gen2 text control)
local fpsControl = InfoTab:CreateCustom({
    name = "FPS Counter",
    value = "Measuring...",
    flag = "VantaX_FPSCounter",
    height = 42,
    render = function(frame)
        local label = Instance.new("TextLabel")
        label.Name = "FPSValue"
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.GothamBold
        label.TextSize = 16
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = frame
        return function()
            if label then label:Destroy() end
        end
    end,
    update = function(frame, value, theme)
        local label = frame:FindFirstChild("FPSValue")
        if label then
            label.Text = "FPS: " .. tostring(value)
            label.TextColor3 = theme.TitlingColor
        end
    end,
})

InfoTab:CreateText({
    name = "VantaX Hub",
    text = "Blood Red Edition\nBlox Fruits graphics optimizer\n\nFPS cap request: " .. tostring(TARGET_FPS) .. " (executor/device dependent).",
})

local frames = 0
local lastSample = os.clock()
local fpsConnection = RunService.RenderStepped:Connect(function()
    frames += 1
    local now = os.clock()
    if now - lastSample >= 1 then
        local fps = math.floor(frames / (now - lastSample))
        frames = 0
        lastSample = now
        if fpsControl and fpsControl.Set then
            pcall(function()
                fpsControl:Set(tostring(fps), true)
            end)
        end
    end
end)

--// Restore changes if the UI is unloaded (where supported)
local oldUnload = Window.Unload
if type(oldUnload) == "function" then
    -- The library owns its unload lifecycle; restore through a guarded heartbeat check.
    task.spawn(function()
        while Window and not Window.unloaded do
            task.wait(1)
        end
        restoreSaved()
        if fpsConnection then fpsConnection:Disconnect() end
    end)
end

Rayfield:Notify({
    title = "VantaX Hub",
    content = "Blood Red Edition carregada.",
    duration = 5,
})

print("[VantaX Hub] Rayfield Blood Red Edition loaded")
