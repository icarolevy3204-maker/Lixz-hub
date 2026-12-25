--[[
    VantaX HUB - CHRISTMAS POTATO EDITION
    Rayfield Gen2 stable | Mobile-friendly graphics optimizer
    Notes: executor-dependent FPS cap; graphics changes are reversible while this script remains loaded.
]]

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

local Theme = {
    WindowColor = ColorSequence.new(Color3.fromRGB(12, 10, 12), Color3.fromRGB(23, 8, 12)),
    ShadowColor = Color3.fromRGB(110, 0, 18),
    SurfaceStroke = Color3.fromRGB(95, 24, 34),
    ContentColor = Color3.fromRGB(242, 232, 232),
    TitlingColor = Color3.fromRGB(255, 235, 235),
    ActionColor = Color3.fromRGB(255, 90, 105),
    TabColor = Color3.fromRGB(235, 205, 208),
    TabBackground = ColorSequence.new(Color3.fromRGB(65, 12, 22), Color3.fromRGB(35, 8, 14)),
    AccentColor = Color3.fromRGB(235, 24, 48),
    AccentStroke = Color3.fromRGB(255, 70, 85),
    AccentGlow = 0.35,
    ElementGradient = ColorSequence.new(Color3.fromRGB(32, 20, 23), Color3.fromRGB(18, 13, 15)),
    ElementStroke = Color3.fromRGB(88, 30, 40),
    FieldBackground = Color3.fromRGB(20, 13, 16),
    SliderBackground = Color3.fromRGB(48, 25, 30),
    SliderProgress = ColorSequence.new(Color3.fromRGB(155, 0, 25), Color3.fromRGB(255, 48, 68)),
    ToggleTrack = Color3.fromRGB(62, 34, 40),
    ToggleKnobOff = Color3.fromRGB(190, 175, 178),
    DropdownHighlight = Color3.fromRGB(110, 12, 30),
}

local Window = Rayfield:CreateWindow({
    name = "VantaX Hub",
    subtitle = "🎄 EXTREME POTATO • 60 FPS 🎄",
    theme = Theme,
    sidebarLayout = true,
})

local FPS = Window:CreateTab({ name = "FPS Boost", icon = "zap" })
local Textures = Window:CreateTab({ name = "Textures", icon = "blocks" })
local Effects = Window:CreateTab({ name = "Effects", icon = "sparkles" })
local Settings = Window:CreateTab({ name = "Settings", icon = "settings" })

local tracked = setmetatable({}, { __mode = "k" })
local enabled = {
    shadows = false,
    particles = false,
    textures = false,
    materials = false,
    water = false,
    post = false,
    terrain = false,
}
local controls = {}
local originalQuality
local originalWater = {}
local originalTerrainColors = {}
local originalEnvironment = {}
local fpsConnection
local fpsText
local fpsCounterOn = true
local fpsCap = 60
local POTATO_COLOR = Color3.fromRGB(85, 85, 85)

pcall(function() originalQuality = settings().Rendering.QualityLevel end)
pcall(function()
    local t = Workspace.Terrain
    originalWater = {
        WaveSize = t.WaterWaveSize,
        WaveSpeed = t.WaterWaveSpeed,
        Reflectance = t.WaterReflectance,
        Transparency = t.WaterTransparency,
        Decoration = t.Decoration,
        WaterColor = t.WaterColor,
    }
    for _, material in ipairs(Enum.Material:GetEnumItems()) do
        pcall(function() originalTerrainColors[material] = t:GetMaterialColor(material) end)
    end
end)
pcall(function()
    originalEnvironment = {
        Diffuse = Lighting.EnvironmentDiffuseScale,
        Specular = Lighting.EnvironmentSpecularScale,
        GlobalShadows = Lighting.GlobalShadows,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        Brightness = Lighting.Brightness,
    }
end)

local function rememberSet(obj, prop, value)
    if not obj then return end
    local ok, old = pcall(function() return obj[prop] end)
    if not ok then return end
    tracked[obj] = tracked[obj] or {}
    if tracked[obj][prop] == nil then tracked[obj][prop] = old end
    pcall(function() obj[prop] = value end)
end

local function applyToObject(obj)
    if obj:IsA("BasePart") then
        if enabled.shadows then rememberSet(obj, "CastShadow", false) end
        if enabled.materials then
            rememberSet(obj, "Material", Enum.Material.Plastic)
            rememberSet(obj, "Reflectance", 0)
            rememberSet(obj, "Color", POTATO_COLOR)
            rememberSet(obj, "CastShadow", false)
        end
    end
    if enabled.post and (obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight")) then
        rememberSet(obj, "Enabled", false)
    end
    if enabled.terrain and obj:IsA("Clouds") then rememberSet(obj, "Enabled", false) end
    if enabled.terrain and obj:IsA("Atmosphere") then
        rememberSet(obj, "Density", 0)
        rememberSet(obj, "Haze", 0)
        rememberSet(obj, "Glare", 0)
    end
    if enabled.terrain and obj:IsA("Sky") then
        rememberSet(obj, "CelestialBodiesShown", false)
        rememberSet(obj, "StarCount", 0)
    end
    if enabled.textures and obj:IsA("SurfaceAppearance") then
        rememberSet(obj, "ColorMap", "")
        rememberSet(obj, "MetalnessMap", "")
        rememberSet(obj, "NormalMap", "")
        rememberSet(obj, "RoughnessMap", "")
    end
    if enabled.textures and obj:IsA("SpecialMesh") then
        rememberSet(obj, "TextureId", "")
    end
    if enabled.particles then
        if obj:IsA("ParticleEmitter") then
            rememberSet(obj, "Enabled", false)
            rememberSet(obj, "Rate", 0)
        elseif obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            rememberSet(obj, "Enabled", false)
        end
    end
    if enabled.textures then
        if obj:IsA("Decal") or obj:IsA("Texture") then
            rememberSet(obj, "Transparency", 1)
        elseif obj:IsA("MeshPart") then
            rememberSet(obj, "TextureID", "")
        end
    end
    if enabled.materials and obj:IsA("BasePart") then
        rememberSet(obj, "Material", Enum.Material.SmoothPlastic)
        rememberSet(obj, "Reflectance", 0)
        if obj:IsA("MeshPart") then
            rememberSet(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
        end
    end
    if enabled.post and obj:IsA("PostEffect") then
        rememberSet(obj, "Enabled", false)
    end
    if enabled.terrain and obj:IsA("Clouds") then
        rememberSet(obj, "Enabled", false)
    end
end

local function applyAll()
    for _, obj in ipairs(Workspace:GetDescendants()) do applyToObject(obj) end
    for _, obj in ipairs(Lighting:GetDescendants()) do applyToObject(obj) end
    if enabled.shadows then
        pcall(function() Lighting.GlobalShadows = false end)
    end
    if enabled.post then
        pcall(function() Lighting.EnvironmentDiffuseScale = 0 end)
        pcall(function() Lighting.EnvironmentSpecularScale = 0 end)
    end
    if enabled.water then
        pcall(function()
            local t = Workspace.Terrain
            t.WaterWaveSize = 0
            t.WaterWaveSpeed = 0
            t.WaterReflectance = 0
            t.WaterTransparency = 1
            t.WaterColor = POTATO_COLOR
            for _, material in ipairs(Enum.Material:GetEnumItems()) do
                pcall(function() t:SetMaterialColor(material, POTATO_COLOR) end)
            end
        end)
    end
    if enabled.terrain then
        pcall(function()
            Workspace.Terrain.Decoration = false
            Workspace.Terrain.WaterWaveSize = 0
            Workspace.Terrain.WaterWaveSpeed = 0
        end)
    end
    if enabled.materials then
        pcall(function()
            Lighting.Ambient = POTATO_COLOR
            Lighting.OutdoorAmbient = POTATO_COLOR
            Lighting.Brightness = 0
            Lighting.GlobalShadows = false
        end)
    end
    if next(enabled) then
        local any = false
        for _, v in pairs(enabled) do if v then any = true break end end
        if any then pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end) end
    end
end

local function restoreGraphics()
    for obj, props in pairs(tracked) do
        if obj and obj.Parent then
            for prop, value in pairs(props) do pcall(function() obj[prop] = value end) end
        end
    end
    tracked = setmetatable({}, { __mode = "k" })
    for key in pairs(enabled) do enabled[key] = false end
    pcall(function() if originalQuality then settings().Rendering.QualityLevel = originalQuality end end)
    pcall(function()
        local t = Workspace.Terrain
        for prop, value in pairs(originalWater) do t[prop] = value end
        for material, color in pairs(originalTerrainColors) do
            pcall(function() t:SetMaterialColor(material, color) end)
        end
    end)
    pcall(function()
        if originalEnvironment.GlobalShadows ~= nil then Lighting.GlobalShadows = originalEnvironment.GlobalShadows end
        if originalEnvironment.Diffuse ~= nil then Lighting.EnvironmentDiffuseScale = originalEnvironment.Diffuse end
        if originalEnvironment.Specular ~= nil then Lighting.EnvironmentSpecularScale = originalEnvironment.Specular end
        if originalEnvironment.Ambient ~= nil then Lighting.Ambient = originalEnvironment.Ambient end
        if originalEnvironment.OutdoorAmbient ~= nil then Lighting.OutdoorAmbient = originalEnvironment.OutdoorAmbient end
        if originalEnvironment.Brightness ~= nil then Lighting.Brightness = originalEnvironment.Brightness end
    end)
end

Workspace.DescendantAdded:Connect(function(obj)
    task.defer(function()
        if obj and obj.Parent then applyToObject(obj) end
    end)
end)
Lighting.DescendantAdded:Connect(function(obj)
    task.defer(function()
        if obj and obj.Parent then applyToObject(obj) end
    end)
end)

local function setFeature(key, value)
    local desired = {}
    for name, state in pairs(enabled) do desired[name] = state end
    desired[key] = value
    -- Rebuild from the original snapshot so disabling one option does not
    -- accidentally undo the other options that are still enabled.
    restoreGraphics()
    for name, state in pairs(desired) do enabled[name] = state end
    local any = false
    for _, state in pairs(enabled) do if state then any = true break end end
    if any then applyAll() end
end

local function setAllPotato(value)
    for key in pairs(enabled) do enabled[key] = value end
    if value then applyAll() else restoreGraphics() end
    for _, control in pairs(controls) do
        if control and control.Set then pcall(function() control:Set(value, true) end) end
    end
end

FPS:CreateSection({ name = "⚡ PERFORMANCE / BATATA" })
FPS:CreateText({ name = "🎄 VantaX EXTREME POTATO", text = "SEM TEXTURA • CINZA • SEM SOMBRA • 60 FPS" })

controls.master = FPS:CreateToggle({
    name = "ULTRA POTATO MODE",
    description = "Ativa tudo: visual cinza chapado, sem texturas/detalhes e qualidade mínima.",
    flag = "VantaX_UltraPotato",
    value = true,
    callback = function(value) setAllPotato(value) end,
})

FPS:CreateText({ name = "FPS LOCK", text = "60 FPS • CAP FIXO (executor compatível)" })

fpsText = FPS:CreateText({ name = "LIVE FPS", text = "FPS: calculando..." })
local frameCount, lastTick = 0, os.clock()
fpsConnection = RunService.RenderStepped:Connect(function()
    if not fpsCounterOn then return end
    frameCount += 1
    local now = os.clock()
    if now - lastTick >= 1 then
        local current = math.floor(frameCount / (now - lastTick) + 0.5)
        frameCount, lastTick = 0, now
        if fpsText then pcall(function() fpsText:Set("FPS: " .. current .. "  |  CAP: " .. fpsCap) end) end
    end
end)

FPS:CreateToggle({
    name = "FPS COUNTER",
    description = "Mostra a taxa de quadros atual no painel.",
    flag = "VantaX_FPSCounter",
    value = true,
    callback = function(value)
        fpsCounterOn = value
        if fpsText then pcall(function() fpsText:Set(value and "FPS: aguardando..." or "FPS counter pausado") end) end
    end,
})

Textures:CreateSection({ name = "🧱 MINECRAFT + BATATA" })
Textures:CreateText({ name = "BLOCKY MODE", text = "Materiais simples, texturas escondidas e qualidade no mínimo. Não altera o formato dos personagens/mapas." })
controls.textures = Textures:CreateToggle({
    name = "NO TEXTURES",
    description = "Remove decals, texturas, mapas de superfície e imagens de malhas.",
    flag = "VantaX_NoTextures",
    value = true,
    callback = function(v) setFeature("textures", v) end,
})
controls.materials = Textures:CreateToggle({
    name = "LOW MATERIALS",
    description = "Tudo vira plástico cinza uniforme, sem reflexo nem sombra.",
    flag = "VantaX_LowMaterials",
    value = true,
    callback = function(v) setFeature("materials", v) end,
})

Effects:CreateSection({ name = "❄️ EFFECTS / LOW GRAPHICS" })
controls.shadows = Effects:CreateToggle({
    name = "NO SHADOWS",
    flag = "VantaX_NoShadows",
    value = true,
    callback = function(v) setFeature("shadows", v) end,
})
controls.particles = Effects:CreateToggle({
    name = "NO PARTICLES",
    flag = "VantaX_NoParticles",
    value = true,
    callback = function(v) setFeature("particles", v) end,
})
controls.water = Effects:CreateToggle({
    name = "LOW WATER",
    flag = "VantaX_LowWater",
    value = true,
    callback = function(v) setFeature("water", v) end,
})
controls.post = Effects:CreateToggle({
    name = "NO POST EFFECTS",
    flag = "VantaX_NoPostEffects",
    value = true,
    callback = function(v) setFeature("post", v) end,
})
controls.terrain = Effects:CreateToggle({
    name = "LOW TERRAIN",
    description = "Desativa decoração do terreno e nuvens.",
    flag = "VantaX_LowTerrain",
    value = true,
    callback = function(v) setFeature("terrain", v) end,
})

Settings:CreateSection({ name = "🎅 CHRISTMAS SETTINGS" })
Settings:CreateText({ name = "MERRY CHRISTMAS", text = "🎄  ✦  ❄  ✦  🎁  ✦  ☃️  ✦  🔔\nVantaX Hub • Red & Snow Edition" })
Settings:CreateButton({
    name = "RESTORE ORIGINAL GRAPHICS",
    description = "Desfaz as alterações gráficas registradas pelo VantaX.",
    callback = function()
        restoreGraphics()
        for _, control in pairs(controls) do
            if control and control.Set then pcall(function() control:Set(false, true) end) end
        end
        Window:Notify({ title = "VantaX Hub", content = "Gráficos originais restaurados! 🎄", duration = 4 })
    end,
})
Settings:CreateButton({
    name = "REAPPLY POTATO MODE",
    callback = function()
        setAllPotato(true)
        Window:Notify({ title = "VantaX Hub", content = "Modo batata aplicado. FPS depende do aparelho!", duration = 4 })
    end,
})

if type(setfpscap) == "function" then pcall(function() setfpscap(60) end) end
fpsCap = 60

-- Liga o perfil extremo automaticamente ao iniciar.
setAllPotato(true)
if type(setfpscap) == "function" then pcall(function() setfpscap(60) end) end

Window:Notify({
    title = "VantaX Hub 🎄",
    content = "Extreme Potato ativado • cap 60 FPS (se suportado pelo executor).",
    duration = 5,
})

-- Restore the game's graphics and stop the counter when the window is unloaded.
-- Rayfield handles its own unload; the connection is also protected against stale UI.
if fpsConnection then
    task.spawn(function()
        while not Window.unloaded do task.wait(1) end
        restoreGraphics()
        if fpsConnection then fpsConnection:Disconnect() end
    end)
end
