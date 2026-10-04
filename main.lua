-- [[ Lixz Hub - Quantum Onyx Edition ]] --
-- [[ Auto Farm Level, Auto Fruit & Server Hop ]] --

local ScreenGui = Instance.new("ScreenGui")
local ToggleButton = Instance.new("ImageButton")
local MainFrame = Instance.new("Frame")
local Sidebar = Instance.new("Frame")
local ContentFrame = Instance.new("Frame")
local TitleLabel = Instance.new("TextLabel")
local SubTitle = Instance.new("TextLabel")
local KitsuneLogo = Instance.new("ImageLabel")

-- Abas e Páginas
local LevelTab = Instance.new("TextButton")
local FruitTab = Instance.new("TextButton")
local LevelPage = Instance.new("ScrollingFrame")
local FruitPage = Instance.new("ScrollingFrame")

-- Botões
local AutoFarmLevelBtn = Instance.new("TextButton")
local AutoFarmFruitBtn = Instance.new("TextButton")
local HopServerBtn = Instance.new("TextButton")

-- Estilos (UICorner)
local UICorner_Main = Instance.new("UICorner")
local UICorner_Sidebar = Instance.new("UICorner")
local UICorner_Toggle = Instance.new("UICorner")
local UICorner_Btn1 = Instance.new("UICorner")
local UICorner_Btn2 = Instance.new("UICorner")
local UICorner_Btn3 = Instance.new("UICorner")

local KitsuneAsset = "rbxassetid://15539282333"

getgenv().LixzHub = {
    AutoFarmLevel = false,
    AutoFarmFruit = false,
    AutoStoreFruit = true
}

-- UI Setup
ScreenGui.Name = "LixzHubQuantumOnyx"
ScreenGui.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

ToggleButton.Name = "ToggleOnyx"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
ToggleButton.Position = UDim2.new(0.02, 0, 0.15, 0)
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Image = KitsuneAsset
ToggleButton.Active = true
ToggleButton.Draggable = true

UICorner_Toggle.CornerRadius = UDim.new(0, 14)
UICorner_Toggle.Parent = ToggleButton

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
MainFrame.Position = UDim2.new(0.25, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 480, 0, 290)
MainFrame.Visible = true
MainFrame.Active = true
MainFrame.Draggable = true

UICorner_Main.CornerRadius = UDim.new(0, 12)
UICorner_Main.Parent = MainFrame

Sidebar.Name = "Sidebar"
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Sidebar.Size = UDim2.new(0, 130, 1, 0)

UICorner_Sidebar.CornerRadius = UDim.new(0, 12)
UICorner_Sidebar.Parent = Sidebar

KitsuneLogo.Name = "KitsuneLogo"
KitsuneLogo.Parent = Sidebar
KitsuneLogo.BackgroundTransparency = 1
KitsuneLogo.Position = UDim2.new(0.25, 0, 0.05, 0)
KitsuneLogo.Size = UDim2.new(0, 60, 0, 60)
KitsuneLogo.Image = KitsuneAsset

TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = Sidebar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 0, 0.28, 0)
TitleLabel.Size = UDim2.new(1, 0, 0, 20)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "LIXZ HUB"
TitleLabel.TextColor3 = Color3.fromRGB(240, 240, 245)
TitleLabel.TextSize = 14

SubTitle.Name = "SubTitle"
SubTitle.Parent = Sidebar
SubTitle.BackgroundTransparency = 1
SubTitle.Position = UDim2.new(0, 0, 0.35, 0)
SubTitle.Size = UDim2.new(1, 0, 0, 12)
SubTitle.Font = Enum.Font.Gotham
SubTitle.Text = "Onyx Edition"
SubTitle.TextColor3 = Color3.fromRGB(120, 120, 140)
SubTitle.TextSize = 10

LevelTab.Name = "LevelTab"
LevelTab.Parent = Sidebar
LevelTab.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
LevelTab.Position = UDim2.new(0.08, 0, 0.46, 0)
LevelTab.Size = UDim2.new(0.84, 0, 0, 32)
LevelTab.Font = Enum.Font.GothamSemibold
LevelTab.Text = " Farm Level"
LevelTab.TextColor3 = Color3.fromRGB(220, 220, 230)
LevelTab.TextSize = 12

FruitTab.Name = "FruitTab"
FruitTab.Parent = Sidebar
FruitTab.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
FruitTab.Position = UDim2.new(0.08, 0, 0.60, 0)
FruitTab.Size = UDim2.new(0.84, 0, 0, 32)
FruitTab.Font = Enum.Font.GothamSemibold
FruitTab.Text = " Frutas"
FruitTab.TextColor3 = Color3.fromRGB(140, 140, 160)
FruitTab.TextSize = 12

local TabCorner1 = Instance.new("UICorner")
TabCorner1.CornerRadius = UDim.new(0, 8)
TabCorner1.Parent = LevelTab

local TabCorner2 = Instance.new("UICorner")
TabCorner2.CornerRadius = UDim.new(0, 8)
TabCorner2.Parent = FruitTab

ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0.28, 0, 0.05, 0)
ContentFrame.Size = UDim2.new(0.70, 0, 0.90, 0)

LevelPage.Name = "LevelPage"
LevelPage.Parent = ContentFrame
LevelPage.BackgroundTransparency = 1
LevelPage.Size = UDim2.new(1, 0, 1, 0)
LevelPage.ScrollBarThickness = 2
LevelPage.Visible = true

AutoFarmLevelBtn.Name = "AutoFarmLevelBtn"
AutoFarmLevelBtn.Parent = LevelPage
AutoFarmLevelBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
AutoFarmLevelBtn.Position = UDim2.new(0, 0, 0.05, 0)
AutoFarmLevelBtn.Size = UDim2.new(0.95, 0, 0, 42)
AutoFarmLevelBtn.Font = Enum.Font.Gotham
AutoFarmLevelBtn.Text = "Auto Farm Level: OFF"
AutoFarmLevelBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
AutoFarmLevelBtn.TextSize = 13

UICorner_Btn1.CornerRadius = UDim.new(0, 8)
UICorner_Btn1.Parent = AutoFarmLevelBtn

FruitPage.Name = "FruitPage"
FruitPage.Parent = ContentFrame
FruitPage.BackgroundTransparency = 1
FruitPage.Size = UDim2.new(1, 0, 1, 0)
FruitPage.ScrollBarThickness = 2
FruitPage.Visible = false

AutoFarmFruitBtn.Name = "AutoFarmFruitBtn"
AutoFarmFruitBtn.Parent = FruitPage
AutoFarmFruitBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
AutoFarmFruitBtn.Position = UDim2.new(0, 0, 0.05, 0)
AutoFarmFruitBtn.Size = UDim2.new(0.95, 0, 0, 42)
AutoFarmFruitBtn.Font = Enum.Font.Gotham
AutoFarmFruitBtn.Text = "Auto Pegar Frutas: OFF"
AutoFarmFruitBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
AutoFarmFruitBtn.TextSize = 13

UICorner_Btn2.CornerRadius = UDim.new(0, 8)
UICorner_Btn2.Parent = AutoFarmFruitBtn

HopServerBtn.Name = "HopServerBtn"
HopServerBtn.Parent = FruitPage
HopServerBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
HopServerBtn.Position = UDim2.new(0, 0, 0.25, 0)
HopServerBtn.Size = UDim2.new(0.95, 0, 0, 42)
HopServerBtn.Font = Enum.Font.Gotham
HopServerBtn.Text = "Server Hop (Trocar Servidor)"
HopServerBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
HopServerBtn.TextSize = 13

UICorner_Btn3.CornerRadius = UDim.new(0, 8)
UICorner_Btn3.Parent = HopServerBtn

LevelTab.MouseButton1Click:Connect(function()
    LevelPage.Visible = true
    FruitPage.Visible = false
    LevelTab.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
    LevelTab.TextColor3 = Color3.fromRGB(220, 220, 230)
    FruitTab.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    FruitTab.TextColor3 = Color3.fromRGB(140, 140, 160)
end)

FruitTab.MouseButton1Click:Connect(function()
    LevelPage.Visible = false
    FruitPage.Visible = true
    FruitTab.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
    FruitTab.TextColor3 = Color3.fromRGB(220, 220, 230)
    LevelTab.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    LevelTab.TextColor3 = Color3.fromRGB(140, 140, 160)
end)

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Serviços
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

-- Voo e Noclip
local function FlyTo(targetCFrame)
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    
    local hrp = character.HumanoidRootPart
    
    for _, part in pairs(character:GetChildren()) do
        if part:IsA("BasePart") then
            part.CanCollide = false
        end
    end
    
    local distance = (hrp.Position - targetCFrame.Position).Magnitude
    local speed = 350
    local info = TweenInfo.new(distance / speed, Enum.EasingStyle.Linear)
    local tween = TweenService:Create(hrp, info, {CFrame = targetCFrame})
    
    tween:Play()
    tween.Completed:Wait()
end

-- Tabela de Quests (Sea 1)
local function GetSea1QuestData()
    local level = LocalPlayer.Data.Level.Value
    
    if level >= 1 and level < 10 then
        return "BanditQuest1", 1, "Bandit", CFrame.new(1059, 16, 1549)
    elseif level >= 10 and level < 15 then
        return "JungleQuest", 1, "Monkey", CFrame.new(-1600, 36, 153)
    elseif level >= 15 and level < 30 then
        return "JungleQuest", 2, "Gorilla", CFrame.new(-1600, 36, 153)
    elseif level >= 30 and level < 40 then
        return "BuggyQuest1", 1, "Pirate", CFrame.new(-1141, 4, 3856)
    elseif level >= 40 and level < 60 then
        return "BuggyQuest1", 2, "Brute", CFrame.new(-1141, 4, 3856)
    elseif level >= 60 and level < 90 then
        return "DesertQuest", 1, "Desert Bandit", CFrame.new(894, 6, 4385)
    elseif level >= 90 and level < 100 then
        return "DesertQuest", 2, "Desert Officer", CFrame.new(894, 6, 4385)
    elseif level >= 100 and level < 120 then
        return "SnowQuest", 1, "Snow Bandit", CFrame.new(1385, 87, -1298)
    elseif level >= 120 and level < 150 then
        return "SnowQuest", 2, "Snowman", CFrame.new(1385, 87, -1298)
    elseif level >= 150 and level < 175 then
        return "MarineQuest2", 1, "Chief Petty Officer", CFrame.new(-5035, 28, 4324)
    elseif level >= 175 and level < 190 then
        return "SkyQuest", 1, "Sky Bandit", CFrame.new(-4839, 717, -2621)
    elseif level >= 190 and level < 250 then
        return "SkyQuest", 2, "Dark Master", CFrame.new(-4839, 717, -2621)
    elseif level >= 250 and level < 275 then
        return "ColosseumQuest", 1, "Toga Warrior", CFrame.new(-1588, 7, -2982)
    elseif level >= 275 and level < 300 then
        return "ColosseumQuest", 2, "Gladiator", CFrame.new(-1588, 7, -2982)
    elseif level >= 300 and level < 325 then
        return "MagmaQuest", 1, "Military Soldier", CFrame.new(-5313, 12, 8515)
    elseif level >= 325 and level < 375 then
        return "MagmaQuest", 2, "Military Spy", CFrame.new(-5313, 12, 8515)
    elseif level >= 375 and level < 400 then
        return "FishmanQuest", 1, "Fishman Warrior", CFrame.new(61122, 18, 1569)
    elseif level >= 400 and level < 450 then
        return "FishmanQuest", 2, "Fishman Commando", CFrame.new(61122, 18, 1569)
    elseif level >= 450 and level < 475 then
        return "SkyExp1Quest", 1, "God's Guard", CFrame.new(-4721, 845, -1950)
    elseif level >= 475 and level < 525 then
        return "SkyExp1Quest", 2, "Shanda", CFrame.new(-4721, 845, -1950)
    elseif level >= 525 and level < 550 then
        return "SkyExp2Quest", 1, "Royal Squad", CFrame.new(-7906, 5611, -2280)
    elseif level >= 550 and level < 625 then
        return "SkyExp2Quest", 2, "Royal Soldier", CFrame.new(-7906, 5611, -2280)
    elseif level >= 625 and level < 650 then
        return "FountainQuest", 1, "Galley Pirate", CFrame.new(5258, 38, 4050)
    else
        return "FountainQuest", 2, "Galley Captain", CFrame.new(5258, 38, 4050)
    end
end

-- Equipa Arma
local function EquipWeapon()
    local char = LocalPlayer.Character
    if not char then return end
    
    for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") and (tool.ToolTip == "Melee" or tool.ToolTip == "Sword" or tool.ToolTip == "Blox Fruit") then
            char.Humanoid:EquipTool(tool)
            break
        end
    end
end

-- Execução do Auto Farm
local function ExecuteAutoFarm()
    local questName, questLevel, mobName, questCFrame = GetSea1QuestData()
    local mainGui = LocalPlayer.PlayerGui:FindFirstChild("Main")
    
    if not mainGui or not mainGui:FindFirstChild("Quest") or not mainGui.Quest.Visible then
        FlyTo(questCFrame * CFrame.new(0, 3, 0))
        task.wait(0.3)
        ReplicatedStorage.CommF_:InvokeServer("StartQuest", questName, questLevel)
        task.wait(0.5)
        return
    end
    
    local targetMob = nil
    if workspace:FindFirstChild("Enemies") then
        for _, mob in pairs(workspace.Enemies:GetChildren()) do
            if mob.Name == mobName and mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
                targetMob = mob
                break
            end
        end
    end
    
    if targetMob then
        EquipWeapon()
        FlyTo(targetMob.HumanoidRootPart.CFrame * CFrame.new(0, 8, 0) * CFrame.Angles(math.rad(-90), 0, 0))
        VirtualUser:Button1Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    else
        FlyTo(questCFrame * CFrame.new(0, 30, 0))
    end
end

-- Guardar e Farmar Frutas
local function StoreFruit(fruit)
    if getgenv().LixzHub.AutoStoreFruit then
        task.wait(0.5)
        ReplicatedStorage:FindFirstChild("Remotes"):FindFirstChild("CommF_"):InvokeServer("StoreFruit", fruit.Name, fruit)
    end
end

local function FarmFruits()
    for _, item in pairs(workspace:GetChildren()) do
        if item:IsA("Tool") or item:FindFirstChild("Handle") then
            if string.find(item.Name, "Fruit") or string.find(item.Name, "Fruta") then
                if item:FindFirstChild("Handle") then
                    FlyTo(item.Handle.CFrame)
                    task.wait(0.5)
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                        LocalPlayer.Character.Humanoid:EquipTool(item)
                    end
                    StoreFruit(item)
                end
            end
        end
    end
end

-- Server Hop
local function HopServer()
    local PlaceID = game.PlaceId
    local foundAnything = ""
    
    local function TPReturnCode()
        local Site
        if foundAnything == "" then
            Site = HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. PlaceID .. '/servers/Public?sortOrder=Asc&limit=100'))
        else
            Site = HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. PlaceID .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. foundAnything))
        end
        
        if Site.nextPageCursor and Site.nextPageCursor ~= "null" and Site.nextPageCursor ~= nil then
            foundAnything = Site.nextPageCursor
        end
        
        for _, v in pairs(Site.data) do
            local ID = tostring(v.id)
            if tonumber(v.playing) < tonumber(v.maxPlayers) then
                pcall(function()
                    TeleportService:TeleportToPlaceInstance(PlaceID, ID, LocalPlayer)
                end)
                task.wait(4)
            end
        end
    end

    TPReturnCode()
end

-- Eventos dos Botões
AutoFarmLevelBtn.MouseButton1Click:Connect(function()
    getgenv().LixzHub.AutoFarmLevel = not getgenv().LixzHub.AutoFarmLevel
    if getgenv().LixzHub.AutoFarmLevel then
        AutoFarmLevelBtn.Text = "Auto Farm Level: ON"
        AutoFarmLevelBtn.BackgroundColor3 = Color3.fromRGB(35, 120, 60)
    else
        AutoFarmLevelBtn.Text = "Auto Farm Level: OFF"
        AutoFarmLevelBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    end
end)

AutoFarmFruitBtn.MouseButton1Click:Connect(function()
    getgenv().LixzHub.AutoFarmFruit = not getgenv().LixzHub.AutoFarmFruit
    if getgenv().LixzHub.AutoFarmFruit then
        AutoFarmFruitBtn.Text = "Auto Pegar Frutas: ON"
        AutoFarmFruitBtn.BackgroundColor3 = Color3.fromRGB(35, 120, 60)
    else
        AutoFarmFruitBtn.Text = "Auto Pegar Frutas: OFF"
        AutoFarmFruitBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    end
end)

HopServerBtn.MouseButton1Click:Connect(function()
    HopServer()
end)

-- Loop principal
task.spawn(function()
    while task.wait(0.1) do
        if getgenv().LixzHub.AutoFarmLevel then
            pcall(ExecuteAutoFarm)
        end
        if getgenv().LixzHub.AutoFarmFruit then
            pcall(FarmFruits)
        end
    end
end)
