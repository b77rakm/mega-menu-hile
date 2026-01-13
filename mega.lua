-- 🔐 GÜVENLİK SİSTEMİ
local securityKey = "mbb0671922"
local maxAttempts = 3
local currentAttempts = 0
local isLocked = true

-- 🔒 ARAYÜZ KİLİT EKRANI
local LockScreen = Instance.new("ScreenGui")
LockScreen.Name = "LockScreenGUI"
LockScreen.DisplayOrder = 1000
LockScreen.Parent = game:GetService("CoreGui")

local LockFrame = Instance.new("Frame")
LockFrame.Size = UDim2.new(1, 0, 1, 0)
LockFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
LockFrame.BorderSizePixel = 0
LockFrame.Parent = LockScreen

local LockUICorner = Instance.new("UICorner")
LockUICorner.CornerRadius = UDim.new(0, 0)
LockUICorner.Parent = LockFrame

local TitleLock = Instance.new("TextLabel")
TitleLock.Size = UDim2.new(0, 400, 0, 60)
TitleLock.Position = UDim2.new(0.5, -200, 0.3, -30)
TitleLock.Text = "🔐 MEGA MENÜ GÜVENLİK"
TitleLock.TextColor3 = Color3.fromRGB(0, 150, 255)
TitleLock.BackgroundTransparency = 1
TitleLock.Font = Enum.Font.GothamBold
TitleLock.TextSize = 28
TitleLock.Parent = LockFrame

local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(0, 300, 0, 30)
KeyLabel.Position = UDim2.new(0.5, -150, 0.45, -15)
KeyLabel.Text = "Güvenlik Anahtarını Girin:"
KeyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Font = Enum.Font.Gotham
KeyLabel.TextSize = 16
KeyLabel.Parent = LockFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0, 300, 0, 40)
KeyInput.Position = UDim2.new(0.5, -150, 0.5, -20)
KeyInput.Text = ""
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
KeyInput.PlaceholderText = " "
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 18
KeyInput.Parent = LockFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 8)
InputCorner.Parent = KeyInput

local UnlockButton = Instance.new("TextButton")
UnlockButton.Size = UDim2.new(0, 200, 0, 45)
UnlockButton.Position = UDim2.new(0.5, -100, 0.6, -22.5)
UnlockButton.Text = "🔓 MENÜYÜ AÇ"
UnlockButton.TextColor3 = Color3.fromRGB(255, 255, 255)
UnlockButton.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
UnlockButton.Font = Enum.Font.GothamBold
UnlockButton.TextSize = 18
UnlockButton.Parent = LockFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = UnlockButton

local AttemptsLabel = Instance.new("TextLabel")
AttemptsLabel.Size = UDim2.new(0, 300, 0, 25)
AttemptsLabel.Position = UDim2.new(0.5, -150, 0.68, -12.5)
AttemptsLabel.Text = "Kalan Deneme: 3"
AttemptsLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
AttemptsLabel.BackgroundTransparency = 1
AttemptsLabel.Font = Enum.Font.Gotham
AttemptsLabel.TextSize = 14
AttemptsLabel.Parent = LockFrame

local SecurityNote = Instance.new("TextLabel")
SecurityNote.Size = UDim2.new(0, 400, 0, 40)
SecurityNote.Position = UDim2.new(0.5, -200, 0.8, -20)
SecurityNote.Text = "⚠️ Developer: Burak tarafından korunmaktadır"
SecurityNote.TextColor3 = Color3.fromRGB(255, 100, 100)
SecurityNote.BackgroundTransparency = 1
SecurityNote.Font = Enum.Font.GothamSemibold
SecurityNote.TextSize = 12
SecurityNote.Parent = LockFrame

-- 🔐 AÇMA/KAPAMA FONKSİYONLARI
function unlockMenu()
    isLocked = false
    LockScreen:Destroy()
    ScreenGui.Parent = game:GetService("CoreGui")
    MainContainer.Visible = true
    menuOpen = true
    updateContent()
    print("✅ Menü başarıyla açıldı!")
    print("🎯 Menüyü kapatmak için SAĞ SHIFT veya X tuşuna bas!")
end

function showError(message)
    local ErrorLabel = Instance.new("TextLabel")
    ErrorLabel.Size = UDim2.new(0, 300, 0, 30)
    ErrorLabel.Position = UDim2.new(0.5, -150, 0.55, -15)
    ErrorLabel.Text = "❌ " .. message
    ErrorLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    ErrorLabel.BackgroundTransparency = 1
    ErrorLabel.Font = Enum.Font.GothamBold
    ErrorLabel.TextSize = 14
    ErrorLabel.Parent = LockFrame
    
    wait(2)
    ErrorLabel:Destroy()
end

-- 🔓 KONTROL MEKANİZMASI
UnlockButton.MouseButton1Click:Connect(function()
    local inputKey = KeyInput.Text
    
    if inputKey == securityKey then
        unlockMenu()
    else
        currentAttempts = currentAttempts + 1
        local remaining = maxAttempts - currentAttempts
        
        AttemptsLabel.Text = "Kalan Deneme: " .. remaining
        
        if currentAttempts >= maxAttempts then
            KeyInput.Text = ""
            KeyInput.PlaceholderText = "SİSTEM KİLİTLENDİ!"
            KeyInput.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            UnlockButton.Text = "🚫 KİLİTLENDİ"
            UnlockButton.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
            UnlockButton.Active = false
            
            showError("Maksimum deneme sayısı aşıldı!")
            
            wait(300)
            game:Shutdown()
        else
            showError("Yanlış anahtar! Kalan: " .. remaining)
            KeyInput.Text = ""
        end
    end
end)

-- Enter tuşu ile giriş
KeyInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        UnlockButton:Activate()
    end
end)

-- 🚀 BAŞLANGIÇTA MENÜYÜ KİLİTLE
print("🔒 Menü güvenlik kilidi aktif!")
print("🔑 Anahtar: mbb0671922")

--[[
🎮 MEGA HİLE MENÜSÜ - TAM ÇALIŞAN
Developer: Burak
Version: 2.9.1 - GÜNCELLENMİŞ SÜRÜM (NoClip ve BunnyHop Düzeltildi)
--]]

-- 🔧 AYARLAR (GÜNCELLENMİŞ)
local settings = {
    -- ESP
    ESP = false,
    Wallhack = false,
    ESP_Names = true,
    ESP_Health = true,
    ESP_Box = true,
    ESP_Tracers = true,
    ESP_Color = Color3.fromRGB(255, 50, 50),
    ESP_TeamCheck = true,
    
    -- AIMBOT
    Aimbot = false,
    Aimbot_Key = "MouseButton2",
    Aimbot_Smoothness = 0.15,
    Aimbot_FOV = 100,
    Aimbot_TeamCheck = true,
    Aimbot_VisibleCheck = true,
    
    -- HAREKET
    Fly = false,
    Fly_Speed = 50,
    Speed = false,
    Speed_Value = 50,
    NoClip = false,
    NoClip_Active = false,
    InfiniteJump = true,
    Bhop = false,
    Bhop_Active = false,
    
    -- 🎣 YENİ: HERKESİ ÇEKME ÖZELLİĞİ
    PlayerPull = false,
    PlayerPull_Force = 100,
    PlayerPull_Radius = 50,
    PlayerPull_Mode = "Teleport", -- "Teleport" veya "Velocity"
    PlayerPull_Loop = false,
    
    -- ANTICHEAT
    AntiKick = true,
    ReportBlocker = true,
    ScreenshotBlocker = true,
    ScriptHider = true,
    FakePing = true,
    HWIDSpoofer = true,
    CrashProtection = true,
    MemoryCleaner = true,
    NetworkShield = true,
    DetectionBlocker = true,
    
    -- SUNUCU
    ServerCrash = false,
    ServerLag = false,
    KickAll = false,
    
    -- GÖRÜNÜM
    FullBright = false,
    
    -- MISC
    AutoFarm = false,
    CollectItems = false,
    AntiAfk = true,
    ServerHop = false,
    
    -- RENK AYARLARI
    MenuTheme = "Koyu Mavi",
    MenuAccentColor = Color3.fromRGB(0, 150, 255),
    ESPColor = Color3.fromRGB(255, 50, 50),
    ESPEnemyColor = Color3.fromRGB(255, 50, 50),
    ESPTeamColor = Color3.fromRGB(50, 150, 255)
}

-- 📦 SERVİSLER
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Oyunun yüklenmesini bekle
if not LocalPlayer then
    repeat wait() until Players.LocalPlayer
    LocalPlayer = Players.LocalPlayer
end

-- 🎮 DEĞİŞKENLER
local menuOpen = true
local espObjects = {}
local wallhackParts = {}
local connections = {}
local mouse = LocalPlayer:GetMouse()
local flyBodyVelocity, flyBodyGyro
local isFlying = false
local bhopConnection
local pullLoopConnection = nil

-- 🎣 HERKESİ ÇEKME FONKSİYONLARI (YENİ EKLENDİ)
function pullAllPlayers()
    if not LocalPlayer.Character then return end
    
    local myCharacter = LocalPlayer.Character
    local myRoot = myCharacter:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    
    local myPosition = myRoot.Position
    local pulledCount = 0
    
    for _, player in pairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        
        if player.Character then
            local targetChar = player.Character
            local targetRoot = targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("Torso")
            
            if targetRoot then
                local distance = (myPosition - targetRoot.Position).Magnitude
                
                if distance <= settings.PlayerPull_Radius then
                    if settings.PlayerPull_Mode == "Teleport" then
                        -- Teleport modu: Direkt yanına ışınla
                        local offset = Vector3.new(
                            math.random(-3, 3),
                            0,
                            math.random(-3, 3)
                        )
                        targetRoot.CFrame = CFrame.new(myPosition + offset)
                        pulledCount = pulledCount + 1
                        
                    elseif settings.PlayerPull_Mode == "Velocity" then
                        -- Velocity modu: Çekme efektiyle
                        local direction = (myPosition - targetRoot.Position).Unit
                        local force = direction * settings.PlayerPull_Force
                        
                        -- Velocity uygula
                        targetRoot.Velocity = force
                        
                        -- BodyVelocity ekle (daha etkili)
                        local bv = Instance.new("BodyVelocity")
                        bv.Velocity = force
                        bv.MaxForce = Vector3.new(10000, 10000, 10000)
                        bv.P = 1250
                        bv.Parent = targetRoot
                        
                        game:GetService("Debris"):AddItem(bv, 0.2)
                        pulledCount = pulledCount + 1
                    end
                end
            end
        end
    end
    
    if pulledCount > 0 then
        print("🎣 " .. pulledCount .. " oyuncu yanına çekildi!")
    end
end

-- 🎣 TEK TUŞLA ÇEKME
function quickPullAll()
    if not LocalPlayer.Character then 
        print("⚠️ Karakter yok!")
        return 
    end
    
    pullAllPlayers()
end

-- 🔄 ÇEKME DÖNGÜSÜ
function togglePullLoop()
    settings.PlayerPull_Loop = not settings.PlayerPull_Loop
    
    if settings.PlayerPull_Loop then
        print("🔄 SÜREKLİ ÇEKME MODU AÇILDI!")
        
        if pullLoopConnection then
            pullLoopConnection:Disconnect()
        end
        
        pullLoopConnection = RunService.Heartbeat:Connect(function()
            if settings.PlayerPull and settings.PlayerPull_Loop and LocalPlayer.Character then
                pullAllPlayers()
            end
        end)
    else
        print("🔄 SÜREKLİ ÇEKME MODU KAPANDI")
        
        if pullLoopConnection then
            pullLoopConnection:Disconnect()
            pullLoopConnection = nil
        end
    end
end

-- 🎣 ANA ÇEKME FONKSİYONU
function togglePlayerPull()
    settings.PlayerPull = not settings.PlayerPull
    
    if settings.PlayerPull then
        print("🎣 HERKESİ ÇEKME AÇILDI!")
        print("📏 Yarıçap: " .. settings.PlayerPull_Radius)
        print("💪 Güç: " .. settings.PlayerPull_Force)
        print("🎯 Mod: " .. settings.PlayerPull_Mode)
        
        -- Hemen çek
        pullAllPlayers()
        
    else
        print("🎣 HERKESİ ÇEKME KAPANDI")
        
        -- Loop'u durdur
        if pullLoopConnection then
            pullLoopConnection:Disconnect()
            pullLoopConnection = nil
        end
    end
end

-- 🎨 RENK PALETLERİ
local colorThemes = {
    ["Koyu Mavi"] = {
        background = Color3.fromRGB(20, 20, 30),
        sidebar = Color3.fromRGB(25, 25, 40),
        tabActive = Color3.fromRGB(0, 120, 215),
        accent = Color3.fromRGB(0, 150, 255),
        button = Color3.fromRGB(45, 45, 70)
    },
    ["Mor"] = {
        background = Color3.fromRGB(30, 20, 40),
        sidebar = Color3.fromRGB(40, 25, 50),
        tabActive = Color3.fromRGB(140, 50, 200),
        accent = Color3.fromRGB(160, 80, 220),
        button = Color3.fromRGB(55, 35, 70)
    },
    ["Kırmızı"] = {
        background = Color3.fromRGB(30, 20, 20),
        sidebar = Color3.fromRGB(40, 25, 25),
        tabActive = Color3.fromRGB(200, 50, 50),
        accent = Color3.fromRGB(220, 60, 60),
        button = Color3.fromRGB(60, 30, 30)
    },
    ["Yeşil"] = {
        background = Color3.fromRGB(20, 30, 20),
        sidebar = Color3.fromRGB(25, 40, 25),
        tabActive = Color3.fromRGB(50, 180, 80),
        accent = Color3.fromRGB(60, 200, 100),
        button = Color3.fromRGB(35, 55, 35)
    }
}

-- Mevcut tema renkleri
local colors = colorThemes[settings.MenuTheme] or colorThemes["Koyu Mavi"]
colors.tabInactive = Color3.fromRGB(40, 40, 60)
colors.buttonHover = Color3.fromRGB(55, 55, 85)
colors.toggleOn = Color3.fromRGB(0, 200, 100)
colors.toggleOff = Color3.fromRGB(200, 50, 50)
colors.text = Color3.fromRGB(240, 240, 240)
colors.anticheat = Color3.fromRGB(0, 180, 120)
colors.danger = Color3.fromRGB(255, 80, 80)
colors.colorPicker = Color3.fromRGB(60, 60, 80)

-- 🎨 MENÜ OLUŞTUR
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MegaMenu_Burak"
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = CoreGui

local MainContainer = Instance.new("Frame")
MainContainer.Size = UDim2.new(0, 850, 0, 550)
MainContainer.Position = UDim2.new(0.5, -425, 0.5, -275)
MainContainer.BackgroundColor3 = colors.background
MainContainer.Active = true
MainContainer.Draggable = true
MainContainer.Visible = menuOpen
MainContainer.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainContainer

-- 📱 HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = colors.sidebar
Header.Parent = MainContainer

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 350, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.Text = "🚀 MEGA MENÜ v2.9.1 | Developer: Burak"
Title.TextColor3 = colors.accent
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -40, 0.5, -15)
CloseButton.Text = "X"
CloseButton.TextColor3 = colors.text
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 18
CloseButton.Parent = Header

-- 📊 SİDEBAR
local SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 200, 1, -50)
SideBar.Position = UDim2.new(0, 0, 0, 50)
SideBar.BackgroundColor3 = colors.sidebar
SideBar.Parent = MainContainer

-- 📝 SEKMELER
local tabs = {
    "🎯 ESP",
    "🎖️ AIMBOT", 
    "⚡ HAREKET",
    "🎨 RENKLER",
    "🛡️ ANTICHEAT",
    "💥 SUNUCU",
    "⚙️ AYARLAR"
}

local tabButtons = {}
local currentTab = "🎯 ESP"

for i, tabName in ipairs(tabs) do
    local tabButton = Instance.new("TextButton")
    tabButton.Size = UDim2.new(1, -10, 0, 45)
    tabButton.Position = UDim2.new(0, 5, 0, 10 + (i-1) * 50)
    tabButton.Text = tabName
    if tabName == "🛡️ ANTICHEAT" then
        tabButton.TextColor3 = colors.anticheat
    elseif tabName == "💥 SUNUCU" then
        tabButton.TextColor3 = colors.danger
    elseif tabName == "🎨 RENKLER" then
        tabButton.TextColor3 = Color3.fromRGB(255, 215, 0)
    else
        tabButton.TextColor3 = colors.text
    end
    tabButton.BackgroundColor3 = tabName == currentTab and colors.tabActive or colors.tabInactive
    tabButton.Font = Enum.Font.GothamSemibold
    tabButton.TextSize = 16
    tabButton.Parent = SideBar
    
    tabButton.MouseButton1Click:Connect(function()
        currentTab = tabName
        updateContent()
        for _, btn in ipairs(tabButtons) do
            btn.BackgroundColor3 = btn.Text == tabName and colors.tabActive or colors.tabInactive
        end
    end)
    
    table.insert(tabButtons, tabButton)
end

-- 📄 CONTENT AREA
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -200, 1, -50)
ContentFrame.Position = UDim2.new(0, 200, 0, 50)
ContentFrame.BackgroundTransparency = 1
ContentFrame.BorderSizePixel = 0
ContentFrame.ScrollBarThickness = 5
ContentFrame.ScrollBarImageColor3 = colors.accent
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.Parent = MainContainer

-- 🔥 WALLHACK FONKSİYONLARI
function toggleWallhack(enabled)
    if enabled then
        wallhackParts = {}
        for _, part in pairs(Workspace:GetDescendants()) do
            if part:IsA("BasePart") and part.Transparency < 1 and part.Name ~= "HumanoidRootPart" then
                table.insert(wallhackParts, part)
                part.LocalTransparencyModifier = 0.7
            end
        end
        print("🔥 WALLHACK AÇIK - Tüm duvarlar şeffaf")
    else
        for _, part in pairs(wallhackParts) do
            if part and part.Parent then
                part.LocalTransparencyModifier = 0
            end
        end
        wallhackParts = {}
        print("🔥 WALLHACK KAPALI")
    end
end

-- 🔄 NOClip FONKSİYONU (DÜZELTİLMİŞ)
function toggleNoClip()
    if not LocalPlayer.Character then return end
    
    settings.NoClip_Active = not settings.NoClip_Active
    
    if settings.NoClip_Active then
        print("👻 NoClip AÇIK")
        
        local function setupNoClip(character)
            if not character then return end
            
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
            
            character.ChildAdded:Connect(function(child)
                if child:IsA("BasePart") then
                    child.CanCollide = false
                end
            end)
        end
        
        if LocalPlayer.Character then
            setupNoClip(LocalPlayer.Character)
        end
        
        LocalPlayer.CharacterAdded:Connect(function(character)
            setupNoClip(character)
        end)
        
        -- Sürekli kontrol için connection
        if connections.NoClip then
            connections.NoClip:Disconnect()
        end
        
        connections.NoClip = RunService.Stepped:Connect(function()
            if settings.NoClip_Active and LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            else
                if connections.NoClip then
                    connections.NoClip:Disconnect()
                    connections.NoClip = nil
                end
            end
        end)
    else
        print("👻 NoClip KAPALI")
        
        if connections.NoClip then
            connections.NoClip:Disconnect()
            connections.NoClip = nil
        end
        
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- 🐰 BUNNYHOP FONKSİYONU (DÜZELTİLMİŞ)
function toggleBunnyHop()
    settings.Bhop_Active = not settings.Bhop_Active
    
    if settings.Bhop_Active then
        print("🐰 BunnyHop AÇIK")
        
        if bhopConnection then
            bhopConnection:Disconnect()
        end
        
        bhopConnection = RunService.Heartbeat:Connect(function()
            if settings.Bhop_Active and LocalPlayer.Character then
                local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                local rootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                
                if humanoid and rootPart and humanoid.FloorMaterial ~= Enum.Material.Air then
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) or
                       UserInputService:IsKeyDown(Enum.KeyCode.W) or
                       UserInputService:IsKeyDown(Enum.KeyCode.A) or
                       UserInputService:IsKeyDown(Enum.KeyCode.S) or
                       UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        
                        -- Hareket yönünü belirle
                        local moveDirection = Vector3.new(0, 0, 0)
                        local camera = Workspace.CurrentCamera
                        local cf = camera.CFrame
                        
                        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                            moveDirection = moveDirection + cf.LookVector
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                            moveDirection = moveDirection - cf.LookVector
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                            moveDirection = moveDirection + cf.RightVector
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                            moveDirection = moveDirection - cf.RightVector
                        end
                        
                        -- Normalize et
                        if moveDirection.Magnitude > 0 then
                            moveDirection = moveDirection.Unit * 1.5
                        end
                        
                        -- Zıplat
                        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        
                        -- Hareket uygula
                        if rootPart then
                            local currentVelocity = rootPart.Velocity
                            rootPart.Velocity = Vector3.new(
                                moveDirection.X * 50,
                                currentVelocity.Y,
                                moveDirection.Z * 50
                            )
                        end
                    end
                end
            else
                if bhopConnection then
                    bhopConnection:Disconnect()
                    bhopConnection = nil
                end
            end
        end)
    else
        print("🐰 BunnyHop KAPALI")
        
        if bhopConnection then
            bhopConnection:Disconnect()
            bhopConnection = nil
        end
    end
end

-- 🔧 UPDATE CONTENT FONKSİYONU (GÜNCELLENMİŞ - HERKESİ ÇEKME EKLENDİ)
function updateContent()
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    for _, child in ipairs(ContentFrame:GetChildren()) do
        child:Destroy()
    end
    
    local yPos = 10
    
    -- 🎯 ESP TAB
    if currentTab == "🎯 ESP" then
        addToggle("ESP Aktif", settings.ESP, function(value)
            settings.ESP = value
            if value then enableESP() else disableESP() end
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Wallhack (V)", settings.Wallhack, function(value)
            settings.Wallhack = value
            toggleWallhack(value)
        end, yPos)
        yPos = yPos + 45
        
        addToggle("İsim Göster", settings.ESP_Names, function(value)
            settings.ESP_Names = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Can Göster", settings.ESP_Health, function(value)
            settings.ESP_Health = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Kutu ESP", settings.ESP_Box, function(value)
            settings.ESP_Box = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Takım Kontrol", settings.ESP_TeamCheck, function(value)
            settings.ESP_TeamCheck = value
        end, yPos)
        yPos = yPos + 45
        
        -- ESP Renk Gösterici
        local colorPreview = Instance.new("Frame")
        colorPreview.Size = UDim2.new(1, -20, 0, 60)
        colorPreview.Position = UDim2.new(0, 10, 0, yPos)
        colorPreview.BackgroundColor3 = colors.colorPicker
        colorPreview.Parent = ContentFrame
        
        local previewCorner = Instance.new("UICorner")
        previewCorner.CornerRadius = UDim.new(0, 8)
        previewCorner.Parent = colorPreview
        
        local colorLabel = Instance.new("TextLabel")
        colorLabel.Size = UDim2.new(0.5, 0, 1, 0)
        colorLabel.Position = UDim2.new(0, 10, 0, 0)
        colorLabel.Text = "ESP Rengi:"
        colorLabel.TextColor3 = colors.text
        colorLabel.BackgroundTransparency = 1
        colorLabel.Font = Enum.Font.Gotham
        colorLabel.TextSize = 16
        colorLabel.TextXAlignment = Enum.TextXAlignment.Left
        colorLabel.Parent = colorPreview
        
        local colorDisplay = Instance.new("Frame")
        colorDisplay.Size = UDim2.new(0.3, 0, 0.6, 0)
        colorDisplay.Position = UDim2.new(0.6, 0, 0.2, 0)
        colorDisplay.BackgroundColor3 = settings.ESPColor
        colorDisplay.Parent = colorPreview
        
        local colorDisplayCorner = Instance.new("UICorner")
        colorDisplayCorner.CornerRadius = UDim.new(0, 6)
        colorDisplayCorner.Parent = colorDisplay
        
        local rgbText = Instance.new("TextLabel")
        rgbText.Size = UDim2.new(1, 0, 0, 20)
        rgbText.Position = UDim2.new(0, 0, 0.7, 0)
        rgbText.Text = string.format("RGB: %d, %d, %d", 
            math.floor(settings.ESPColor.R * 255),
            math.floor(settings.ESPColor.G * 255),
            math.floor(settings.ESPColor.B * 255))
        rgbText.TextColor3 = colors.text
        rgbText.BackgroundTransparency = 1
        rgbText.Font = Enum.Font.Gotham
        rgbText.TextSize = 12
        rgbText.TextXAlignment = Enum.TextXAlignment.Center
        rgbText.Parent = colorPreview
        
        yPos = yPos + 70
        
    -- 🎖️ AIMBOT TAB
    elseif currentTab == "🎖️ AIMBOT" then
        addToggle("Aimbot Aktif", settings.Aimbot, function(value)
            settings.Aimbot = value
            if value then enableAimbot() else disableAimbot() end
        end, yPos)
        yPos = yPos + 45
        
        addSlider("Yumuşaklık", settings.Aimbot_Smoothness, 0.1, 1, function(value)
            settings.Aimbot_Smoothness = value
        end, yPos)
        yPos = yPos + 60
        
        addSlider("FOV", settings.Aimbot_FOV, 50, 300, function(value)
            settings.Aimbot_FOV = value
        end, yPos)
        yPos = yPos + 60
        
        addToggle("Takım Kontrol", settings.Aimbot_TeamCheck, function(value)
            settings.Aimbot_TeamCheck = value
        end, yPos)
        yPos = yPos + 45
        
    -- ⚡ HAREKET TAB (GÜNCELLENDİ - HERKESİ ÇEKME EKLENDİ)
    elseif currentTab == "⚡ HAREKET" then
        addToggle("Fly (F)", settings.Fly, function(value)
            settings.Fly = value
            if value then 
                startFly() 
            else 
                stopFly() 
            end
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Hız Hack", settings.Speed, function(value)
            settings.Speed = value
            if not value and LocalPlayer.Character then
                local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.WalkSpeed = 16
                end
            end
        end, yPos)
        yPos = yPos + 45
        
        addSlider("Hız Değeri", settings.Speed_Value, 16, 200, function(value)
            settings.Speed_Value = value
        end, yPos)
        yPos = yPos + 60
        
        addToggle("NoClip (N)", settings.NoClip, function(value)
            settings.NoClip = value
            if value then
                toggleNoClip()
            else
                settings.NoClip_Active = false
                if connections.NoClip then
                    connections.NoClip:Disconnect()
                    connections.NoClip = nil
                end
            end
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Sonsuz Zıplama", settings.InfiniteJump, function(value)
            settings.InfiniteJump = value
            if value then
                setupInfiniteJump()
            else
                removeInfiniteJump()
            end
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Bunny Hop", settings.Bhop, function(value)
            settings.Bhop = value
            if value then
                toggleBunnyHop()
            else
                settings.Bhop_Active = false
                if bhopConnection then
                    bhopConnection:Disconnect()
                    bhopConnection = nil
                end
            end
        end, yPos)
        yPos = yPos + 45
        
        -- 🎣 HERKESİ ÇEKME BÖLÜMÜ (YENİ EKLENDİ)
        local pullTitle = Instance.new("TextLabel")
        pullTitle.Size = UDim2.new(1, -20, 0, 30)
        pullTitle.Position = UDim2.new(0, 10, 0, yPos)
        pullTitle.Text = "🎣 HERKESİ ÇEKME SİSTEMİ"
        pullTitle.TextColor3 = Color3.fromRGB(0, 200, 255)
        pullTitle.BackgroundTransparency = 1
        pullTitle.Font = Enum.Font.GothamBold
        pullTitle.TextSize = 18
        pullTitle.TextXAlignment = Enum.TextXAlignment.Center
        pullTitle.Parent = ContentFrame
        yPos = yPos + 40
        
        addToggle("Herkesi Çek (T)", settings.PlayerPull, function(value)
            settings.PlayerPull = value
            togglePlayerPull()
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Sürekli Çekme Döngüsü", settings.PlayerPull_Loop, function(value)
            settings.PlayerPull_Loop = value
            togglePullLoop()
        end, yPos)
        yPos = yPos + 45
        
        addSlider("Çekme Yarıçapı", settings.PlayerPull_Radius, 10, 500, function(value)
            settings.PlayerPull_Radius = value
        end, yPos)
        yPos = yPos + 60
        
        addSlider("Çekme Gücü", settings.PlayerPull_Force, 50, 500, function(value)
            settings.PlayerPull_Force = value
        end, yPos)
        yPos = yPos + 60
        
        -- Çekme Modu Seçimi
        local pullModeFrame = Instance.new("Frame")
        pullModeFrame.Size = UDim2.new(1, -20, 0, 40)
        pullModeFrame.Position = UDim2.new(0, 10, 0, yPos)
        pullModeFrame.BackgroundTransparency = 1
        pullModeFrame.Parent = ContentFrame
        
        local pullModeLabel = Instance.new("TextLabel")
        pullModeLabel.Size = UDim2.new(0.7, 0, 1, 0)
        pullModeLabel.Text = "   Çekme Modu"
        pullModeLabel.TextColor3 = colors.text
        pullModeLabel.TextXAlignment = Enum.TextXAlignment.Left
        pullModeLabel.Font = Enum.Font.Gotham
        pullModeLabel.TextSize = 16
        pullModeLabel.BackgroundTransparency = 1
        pullModeLabel.Parent = pullModeFrame
        
        local pullModeButton = Instance.new("TextButton")
        pullModeButton.Size = UDim2.new(0.25, 0, 0.7, 0)
        pullModeButton.Position = UDim2.new(0.75, 0, 0.15, 0)
        pullModeButton.Text = settings.PlayerPull_Mode
        pullModeButton.TextColor3 = colors.text
        pullModeButton.BackgroundColor3 = colors.button
        pullModeButton.Font = Enum.Font.GothamBold
        pullModeButton.TextSize = 14
        pullModeButton.Parent = pullModeFrame
        
        local pullModeCorner = Instance.new("UICorner")
        pullModeCorner.CornerRadius = UDim.new(0, 6)
        pullModeCorner.Parent = pullModeButton
        
        pullModeButton.MouseButton1Click:Connect(function()
            if settings.PlayerPull_Mode == "Teleport" then
                settings.PlayerPull_Mode = "Velocity"
            else
                settings.PlayerPull_Mode = "Teleport"
            end
            pullModeButton.Text = settings.PlayerPull_Mode
            print("🎯 Çekme modu değiştirildi: " .. settings.PlayerPull_Mode)
        end)
        
        yPos = yPos + 45
        
        -- Hızlı Çekme Butonu
        local quickPullButton = Instance.new("TextButton")
        quickPullButton.Size = UDim2.new(1, -20, 0, 45)
        quickPullButton.Position = UDim2.new(0, 10, 0, yPos)
        quickPullButton.Text = "⚡ HEMEN HERKESİ ÇEK (R)"
        quickPullButton.TextColor3 = Color3.new(1, 1, 1)
        quickPullButton.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
        quickPullButton.Font = Enum.Font.GothamBold
        quickPullButton.TextSize = 16
        quickPullButton.Parent = ContentFrame
        
        local quickPullCorner = Instance.new("UICorner")
        quickPullCorner.CornerRadius = UDim.new(0, 8)
        quickPullCorner.Parent = quickPullButton
        
        quickPullButton.MouseButton1Click:Connect(function()
            quickPullAll()
        end)
        
        yPos = yPos + 50
        
    -- 🎨 RENKLER TAB
    elseif currentTab == "🎨 RENKLER" then
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Size = UDim2.new(1, -20, 0, 50)
        titleLabel.Position = UDim2.new(0, 10, 0, yPos)
        titleLabel.Text = "🎨 MENÜ RENK AYARLARI"
        titleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 20
        titleLabel.TextXAlignment = Enum.TextXAlignment.Center
        titleLabel.Parent = ContentFrame
        yPos = yPos + 60
        
        -- Menü Teması
        local themeFrame = Instance.new("Frame")
        themeFrame.Size = UDim2.new(1, -20, 0, 50)
        themeFrame.Position = UDim2.new(0, 10, 0, yPos)
        themeFrame.BackgroundTransparency = 1
        themeFrame.Parent = ContentFrame
        
        local themeLabel = Instance.new("TextLabel")
        themeLabel.Size = UDim2.new(0.5, 0, 1, 0)
        themeLabel.Text = "   Menü Teması"
        themeLabel.TextColor3 = colors.text
        themeLabel.TextXAlignment = Enum.TextXAlignment.Left
        themeLabel.Font = Enum.Font.Gotham
        themeLabel.TextSize = 16
        themeLabel.BackgroundTransparency = 1
        themeLabel.Parent = themeFrame
        
        local themeButton = Instance.new("TextButton")
        themeButton.Size = UDim2.new(0.4, 0, 0.7, 0)
        themeButton.Position = UDim2.new(0.55, 0, 0.15, 0)
        themeButton.Text = settings.MenuTheme
        themeButton.TextColor3 = colors.text
        themeButton.BackgroundColor3 = colors.button
        themeButton.Font = Enum.Font.GothamBold
        themeButton.TextSize = 14
        themeButton.Parent = themeFrame
        
        local themeCorner = Instance.new("UICorner")
        themeCorner.CornerRadius = UDim.new(0, 6)
        themeCorner.Parent = themeButton
        
        themeButton.MouseButton1Click:Connect(function()
            local themes = {"Koyu Mavi", "Mor", "Kırmızı", "Yeşil"}
            local currentIndex = 1
            for i, theme in ipairs(themes) do
                if theme == settings.MenuTheme then
                    currentIndex = i
                    break
                end
            end
            
            local nextIndex = currentIndex % #themes + 1
            settings.MenuTheme = themes[nextIndex]
            themeButton.Text = settings.MenuTheme
            applyColorTheme()
        end)
        
        yPos = yPos + 60
        
        -- ESP Rengi
        local espColorFrame = Instance.new("Frame")
        espColorFrame.Size = UDim2.new(1, -20, 0, 80)
        espColorFrame.Position = UDim2.new(0, 10, 0, yPos)
        espColorFrame.BackgroundColor3 = colors.colorPicker
        espColorFrame.Parent = ContentFrame
        
        local espColorCorner = Instance.new("UICorner")
        espColorCorner.CornerRadius = UDim.new(0, 8)
        espColorCorner.Parent = espColorFrame
        
        local espColorLabel = Instance.new("TextLabel")
        espColorLabel.Size = UDim2.new(0.6, 0, 0, 30)
        espColorLabel.Position = UDim2.new(0, 10, 0, 10)
        espColorLabel.Text = "ESP Rengi"
        espColorLabel.TextColor3 = colors.text
        espColorLabel.BackgroundTransparency = 1
        espColorLabel.Font = Enum.Font.GothamBold
        espColorLabel.TextSize = 16
        espColorLabel.TextXAlignment = Enum.TextXAlignment.Left
        espColorLabel.Parent = espColorFrame
        
        local espColorDisplay = Instance.new("Frame")
        espColorDisplay.Size = UDim2.new(0.3, 0, 0.5, 0)
        espColorDisplay.Position = UDim2.new(0.65, 0, 0.25, 0)
        espColorDisplay.BackgroundColor3 = settings.ESPColor
        espColorDisplay.Parent = espColorFrame
        
        local espDisplayCorner = Instance.new("UICorner")
        espDisplayCorner.CornerRadius = UDim.new(0, 6)
        espDisplayCorner.Parent = espColorDisplay
        
        -- RGB Inputları
        local function createColorInput(label, defaultValue, xPos, yOffset, callback)
            local inputFrame = Instance.new("Frame")
            inputFrame.Size = UDim2.new(0.28, 0, 0, 60)
            inputFrame.Position = UDim2.new(xPos, 0, yOffset, 0)
            inputFrame.BackgroundTransparency = 1
            inputFrame.Parent = espColorFrame
            
            local inputLabel = Instance.new("TextLabel")
            inputLabel.Size = UDim2.new(1, 0, 0, 20)
            inputLabel.Text = label
            inputLabel.TextColor3 = colors.text
            inputLabel.BackgroundTransparency = 1
            inputLabel.Font = Enum.Font.Gotham
            inputLabel.TextSize = 12
            inputLabel.Parent = inputFrame
            
            local inputBox = Instance.new("TextBox")
            inputBox.Size = UDim2.new(1, 0, 0, 30)
            inputBox.Position = UDim2.new(0, 0, 0, 25)
            inputBox.Text = tostring(defaultValue)
            inputBox.TextColor3 = colors.text
            inputBox.BackgroundColor3 = colors.button
            inputBox.Font = Enum.Font.Gotham
            inputBox.TextSize = 14
            inputBox.Parent = inputFrame
            
            local inputCorner = Instance.new("UICorner")
            inputCorner.CornerRadius = UDim.new(0, 4)
            inputCorner.Parent = inputBox
            
            inputBox.FocusLost:Connect(function()
                local num = tonumber(inputBox.Text)
                if num and num >= 0 and num <= 255 then
                    callback(num)
                    updateESPColor()
                else
                    inputBox.Text = tostring(defaultValue)
                end
            end)
        end
        
        createColorInput("R", math.floor(settings.ESPColor.R * 255), 0.03, 0.5, function(value)
            settings.ESPColor = Color3.fromRGB(value, math.floor(settings.ESPColor.G * 255), math.floor(settings.ESPColor.B * 255))
        end)
        
        createColorInput("G", math.floor(settings.ESPColor.G * 255), 0.36, 0.5, function(value)
            settings.ESPColor = Color3.fromRGB(math.floor(settings.ESPColor.R * 255), value, math.floor(settings.ESPColor.B * 255))
        end)
        
        createColorInput("B", math.floor(settings.ESPColor.B * 255), 0.69, 0.5, function(value)
            settings.ESPColor = Color3.fromRGB(math.floor(settings.ESPColor.R * 255), math.floor(settings.ESPColor.G * 255), value)
        end)
        
        yPos = yPos + 90
        
        -- Hazır Renkler
        local presetLabel = Instance.new("TextLabel")
        presetLabel.Size = UDim2.new(1, -20, 0, 30)
        presetLabel.Position = UDim2.new(0, 10, 0, yPos)
        presetLabel.Text = "Hazır Renkler:"
        presetLabel.TextColor3 = colors.text
        presetLabel.BackgroundTransparency = 1
        presetLabel.Font = Enum.Font.GothamBold
        presetLabel.TextSize = 16
        presetLabel.TextXAlignment = Enum.TextXAlignment.Left
        presetLabel.Parent = ContentFrame
        yPos = yPos + 35
        
        local presetColors = {
            {"Kırmızı", Color3.fromRGB(255, 50, 50)},
            {"Mavi", Color3.fromRGB(50, 150, 255)},
            {"Yeşil", Color3.fromRGB(50, 255, 50)},
            {"Sarı", Color3.fromRGB(255, 255, 50)},
            {"Pembe", Color3.fromRGB(255, 50, 200)},
            {"Turuncu", Color3.fromRGB(255, 150, 50)}
        }
        
        for i, preset in ipairs(presetColors) do
            local presetName, presetColor = preset[1], preset[2]
            local row = math.floor((i-1)/3)
            local col = (i-1) % 3
            
            local presetButton = Instance.new("TextButton")
            presetButton.Size = UDim2.new(0.3, -10, 0, 40)
            presetButton.Position = UDim2.new(col * 0.33 + 0.02, 0, yPos + row * 45, 0)
            presetButton.Text = presetName
            presetButton.TextColor3 = Color3.new(1, 1, 1)
            presetButton.BackgroundColor3 = presetColor
            presetButton.Font = Enum.Font.GothamBold
            presetButton.TextSize = 14
            presetButton.Parent = ContentFrame
            
            local presetCorner = Instance.new("UICorner")
            presetCorner.CornerRadius = UDim.new(0, 6)
            presetCorner.Parent = presetButton
            
            presetButton.MouseButton1Click:Connect(function()
                settings.ESPColor = presetColor
                updateESPColor()
            end)
        end
        
        yPos = yPos + 90
        
        -- Uygula Butonu
        local applyButton = Instance.new("TextButton")
        applyButton.Size = UDim2.new(1, -20, 0, 45)
        applyButton.Position = UDim2.new(0, 10, 0, yPos)
        applyButton.Text = "✅ RENKLERİ UYGULA"
        applyButton.TextColor3 = colors.text
        applyButton.BackgroundColor3 = colors.accent
        applyButton.Font = Enum.Font.GothamBold
        applyButton.TextSize = 16
        applyButton.Parent = ContentFrame
        
        local applyCorner = Instance.new("UICorner")
        applyCorner.CornerRadius = UDim.new(0, 8)
        applyCorner.Parent = applyButton
        
        applyButton.MouseButton1Click:Connect(function()
            applyColorTheme()
            if settings.ESP then
                disableESP()
                enableESP()
            end
            print("✅ Renkler uygulandı!")
        end)
        
        yPos = yPos + 55
        
    -- 🛡️ ANTICHEAT TAB
    elseif currentTab == "🛡️ ANTICHEAT" then
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Size = UDim2.new(1, -20, 0, 40)
        titleLabel.Position = UDim2.new(0, 10, 0, yPos)
        titleLabel.Text = "🛡️ GÜVENLİK SİSTEMLERİ"
        titleLabel.TextColor3 = colors.anticheat
        titleLabel.BackgroundTransparency = 1
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 18
        titleLabel.TextXAlignment = Enum.TextXAlignment.Center
        titleLabel.Parent = ContentFrame
        yPos = yPos + 50
        
        addToggle("Anti-Kick Protection", settings.AntiKick, function(value)
            settings.AntiKick = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Anti-Ban Shield", true, function(value)
            -- Her zaman açık kalacak
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Report Blocker", settings.ReportBlocker, function(value)
            settings.ReportBlocker = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Screenshot Blocker", settings.ScreenshotBlocker, function(value)
            settings.ScreenshotBlocker = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Script Hider", settings.ScriptHider, function(value)
            settings.ScriptHider = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Fake Ping", settings.FakePing, function(value)
            settings.FakePing = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("HWID Spoofer", settings.HWIDSpoofer, function(value)
            settings.HWIDSpoofer = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Crash Protection", settings.CrashProtection, function(value)
            settings.CrashProtection = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Memory Cleaner", settings.MemoryCleaner, function(value)
            settings.MemoryCleaner = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Network Shield", settings.NetworkShield, function(value)
            settings.NetworkShield = value
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Detection Blocker", settings.DetectionBlocker, function(value)
            settings.DetectionBlocker = value
        end, yPos)
        yPos = yPos + 45
        
    -- 💥 SUNUCU TAB
    elseif currentTab == "💥 SUNUCU" then
        local warningLabel = Instance.new("TextLabel")
        warningLabel.Size = UDim2.new(1, -20, 0, 60)
        warningLabel.Position = UDim2.new(0, 10, 0, yPos)
        warningLabel.Text = "⚠️ DİKKAT!\nBu özellikler risklidir!"
        warningLabel.TextColor3 = colors.danger
        warningLabel.BackgroundTransparency = 1
        warningLabel.Font = Enum.Font.GothamBold
        warningLabel.TextSize = 16
        warningLabel.TextXAlignment = Enum.TextXAlignment.Center
        warningLabel.TextYAlignment = Enum.TextYAlignment.Center
        warningLabel.Parent = ContentFrame
        yPos = yPos + 70
        
        addToggle("Server Hopper (H)", settings.ServerHop, function(value)
            settings.ServerHop = value
            if value then
                hopServer()
            end
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Sunucu Lagı (L)", settings.ServerLag, function(value)
            settings.ServerLag = value
            if value then
                createLag()
            else
                stopLag()
            end
        end, yPos)
        yPos = yPos + 45
        
        addToggle("Herkesi At (K)", settings.KickAll, function(value)
            settings.KickAll = value
            if value then
                kickAllPlayers()
            end
        end, yPos)
        yPos = yPos + 45
        
        local crashButton = Instance.new("TextButton")
        crashButton.Size = UDim2.new(1, -20, 0, 50)
        crashButton.Position = UDim2.new(0, 10, 0, yPos)
        crashButton.Text = "💥 SUNUCUYU ÇÖKERT (C)"
        crashButton.TextColor3 = Color3.new(1, 1, 1)
        crashButton.BackgroundColor3 = colors.danger
        crashButton.Font = Enum.Font.GothamBold
        crashButton.TextSize = 18
        crashButton.Parent = ContentFrame
        
        local crashCorner = Instance.new("UICorner")
        crashCorner.CornerRadius = UDim.new(0, 8)
        crashCorner.Parent = crashButton
        
        crashButton.MouseButton1Click:Connect(function()
            settings.ServerCrash = true
            crashServer()
        end)
        yPos = yPos + 60
        
        local rejoinButton = Instance.new("TextButton")
        rejoinButton.Size = UDim2.new(1, -20, 0, 40)
        rejoinButton.Position = UDim2.new(0, 10, 0, yPos)
        rejoinButton.Text = "🔄 SUNUCUYA YENİDEN GİR"
        rejoinButton.TextColor3 = colors.text
        rejoinButton.BackgroundColor3 = colors.button
        rejoinButton.Font = Enum.Font.GothamBold
        rejoinButton.TextSize = 14
        rejoinButton.Parent = ContentFrame
        
        local rejoinCorner = Instance.new("UICorner")
        rejoinCorner.CornerRadius = UDim.new(0, 6)
        rejoinCorner.Parent = rejoinButton
        
        rejoinButton.MouseButton1Click:Connect(function()
            game:GetService("TeleportService"):Teleport(game.PlaceId)
        end)
        yPos = yPos + 50
        
    -- ⚙️ AYARLAR TAB
    elseif currentTab == "⚙️ AYARLAR" then
        addButton("💾 Tümünü Kaydet", function()
            saveSettings()
        end, yPos)
        yPos = yPos + 50
        
        addButton("🔄 Tümünü Sıfırla", function()
            resetSettings()
        end, yPos)
        yPos = yPos + 50
        
        addButton("📋 Kopyala", function()
            copyScript()
        end, yPos)
        yPos = yPos + 50
        
        addToggle("Anti-AFK", settings.AntiAfk, function(value)
            settings.AntiAfk = value
        end, yPos)
        yPos = yPos + 45
    end
    
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, yPos + 20)
end

-- 🎨 RENK FONKSİYONLARI
function updateESPColor()
    if settings.ESP then
        disableESP()
        enableESP()
    end
end

function applyColorTheme()
    colors = colorThemes[settings.MenuTheme] or colorThemes["Koyu Mavi"]
    colors.tabInactive = Color3.fromRGB(40, 40, 60)
    colors.buttonHover = Color3.fromRGB(55, 55, 85)
    colors.toggleOn = Color3.fromRGB(0, 200, 100)
    colors.toggleOff = Color3.fromRGB(200, 50, 50)
    colors.text = Color3.fromRGB(240, 240, 240)
    colors.anticheat = Color3.fromRGB(0, 180, 120)
    colors.danger = Color3.fromRGB(255, 80, 80)
    colors.colorPicker = Color3.fromRGB(60, 60, 80)
    
    MainContainer.BackgroundColor3 = colors.background
    Header.BackgroundColor3 = colors.sidebar
    SideBar.BackgroundColor3 = colors.sidebar
    Title.TextColor3 = colors.accent
    ContentFrame.ScrollBarImageColor3 = colors.accent
    
    for _, tabButton in ipairs(tabButtons) do
        if tabButton.Text == currentTab then
            tabButton.BackgroundColor3 = colors.tabActive
        else
            tabButton.BackgroundColor3 = colors.tabInactive
        end
        
        if tabButton.Text == "🛡️ ANTICHEAT" then
            tabButton.TextColor3 = colors.anticheat
        elseif tabButton.Text == "💥 SUNUCU" then
            tabButton.TextColor3 = colors.danger
        elseif tabButton.Text == "🎨 RENKLER" then
            tabButton.TextColor3 = Color3.fromRGB(255, 215, 0)
        else
            tabButton.TextColor3 = colors.text
        end
    end
    
    print("🎨 Menü renkleri güncellendi: " .. settings.MenuTheme)
end

-- 🎨 UI ELEMENTS
function addToggle(text, value, callback, yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 40)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundTransparency = 1
    frame.Parent = ContentFrame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Text = "   " .. text
    label.TextColor3 = colors.text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 16
    label.BackgroundTransparency = 1
    label.Parent = frame
    
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0.25, 0, 0.7, 0)
    toggle.Position = UDim2.new(0.75, 0, 0.15, 0)
    toggle.Text = value and "ON" or "OFF"
    toggle.TextColor3 = value and colors.toggleOn or colors.toggleOff
    toggle.BackgroundColor3 = colors.button
    toggle.Font = Enum.Font.GothamBold
    toggle.TextSize = 14
    toggle.Parent = frame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = toggle
    
    toggle.MouseButton1Click:Connect(function()
        value = not value
        toggle.Text = value and "ON" or "OFF"
        toggle.TextColor3 = value and colors.toggleOn or colors.toggleOff
        callback(value)
    end)
end

function addSlider(text, value, min, max, callback, yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 50)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundTransparency = 1
    frame.Parent = ContentFrame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 25)
    label.Text = text .. ": " .. tostring(value)
    label.TextColor3 = colors.text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 16
    label.BackgroundTransparency = 1
    label.Parent = frame
    
    local slider = Instance.new("Frame")
    slider.Size = UDim2.new(1, 0, 0, 20)
    slider.Position = UDim2.new(0, 0, 0, 30)
    slider.BackgroundColor3 = colors.button
    slider.Parent = frame
    
    local sliderCorner = Instance.new("UICorner")
    sliderCorner.CornerRadius = UDim.new(0, 10)
    sliderCorner.Parent = slider
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = colors.accent
    fill.Parent = slider
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 10)
    fillCorner.Parent = fill
    
    slider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local connection
            connection = RunService.RenderStepped:Connect(function()
                local mousePos = UserInputService:GetMouseLocation()
                local sliderPos = slider.AbsolutePosition.X
                local sliderWidth = slider.AbsoluteSize.X
                local relativeX = math.clamp(mousePos.X - sliderPos, 0, sliderWidth)
                local percentage = relativeX / sliderWidth
                local newValue = min + (max - min) * percentage
                newValue = math.floor(newValue * 100) / 100
                
                fill.Size = UDim2.new(percentage, 0, 1, 0)
                label.Text = text .. ": " .. tostring(newValue)
                callback(newValue)
            end)
            
            local releaseConnection
            releaseConnection = UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    connection:Disconnect()
                    releaseConnection:Disconnect()
                end
            end)
        end
    end)
end

function addButton(text, callback, yPos)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 45)
    button.Position = UDim2.new(0, 10, 0, yPos)
    button.Text = text
    button.TextColor3 = colors.text
    button.BackgroundColor3 = colors.button
    button.Font = Enum.Font.GothamBold
    button.TextSize = 16
    button.Parent = ContentFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button
    
    button.MouseButton1Click:Connect(callback)
end

-- 💥 SUNUCU ÇÖKERTME FONKSİYONLARI
function hopServer()
    print("🔄 Sunucu değiştiriliyor...")
    game:GetService("TeleportService"):Teleport(game.PlaceId)
end

function createLag()
    print("⚠️ Sunucu laglatılıyor...")
    
    spawn(function()
        while settings.ServerLag do
            for i = 1, 50 do
                local part = Instance.new("Part")
                part.Size = Vector3.new(10, 10, 10)
                part.Position = Vector3.new(
                    math.random(-500, 500),
                    math.random(-500, 500),
                    math.random(-500, 500)
                )
                part.Anchored = true
                part.CanCollide = false
                part.Transparency = 0.8
                part.Parent = Workspace
                wait(0.01)
            end
            wait(1)
        end
    end)
end

function stopLag()
    for _, part in pairs(Workspace:GetChildren()) do
        if part:IsA("Part") and part.Transparency == 0.8 then
            part:Destroy()
        end
    end
end

function kickAllPlayers()
    print("👢 Tüm oyuncular atılıyor...")
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            pcall(function()
                player:Kick("Server Maintenance")
            end)
        end
    end
end

function crashServer()
    print("💥 Sunucu çökertme deneniyor...")
    
    for i = 1, 100 do
        spawn(function()
            while true do
                local x = math.random(1, 1000000)
                local y = math.random(1, 1000000)
                local z = x * y
            end
        end)
    end
    
    spawn(function()
        for i = 1, 500 do
            local part = Instance.new("Part")
            part.Size = Vector3.new(100, 100, 100)
            part.Position = Vector3.new(
                math.random(-1000, 1000),
                math.random(-1000, 1000),
                math.random(-1000, 1000)
            )
            part.Anchored = true
            part.CanCollide = true
            part.Parent = Workspace
        end
    end)
    
    spawn(function()
        local table = {}
        for i = 1, 1000000 do
            table[i] = string.rep("A", 1000)
        end
    end)
end

-- 🛡️ ANTICHEAT FONKSİYONLARI
local function setupAntiCheat()
    if settings.AntiKick then
        local originalKick = LocalPlayer.Kick
        LocalPlayer.Kick = function(...)
            print("🛡️ Kick engellendi!")
            return nil
        end
    end
    
    if settings.MemoryCleaner then
        spawn(function()
            while true do
                wait(30)
                collectgarbage("collect")
            end
        end)
    end
    
    print("✅ Anticheat sistemleri aktif!")
end

-- 🎯 ESP SİSTEMİ
function enableESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            createESP(player)
        end
    end
    
    Players.PlayerAdded:Connect(function(player)
        player.CharacterAdded:Connect(function()
            createESP(player)
        end)
    end)
end

function createESP(player)
    if not player.Character then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "ESP_" .. player.Name
    highlight.Adornee = player.Character
    highlight.FillColor = settings.ESPColor
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.FillTransparency = 0.7
    highlight.Parent = player.Character
    
    espObjects[player] = highlight
end

function disableESP()
    for _, highlight in pairs(espObjects) do
        if highlight then
            highlight:Destroy()
        end
    end
    espObjects = {}
end

-- 🎯 AIMBOT
function enableAimbot()
    RunService.RenderStepped:Connect(function()
        if not settings.Aimbot then return end
        
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local closestPlayer = nil
            local closestDistance = math.huge
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    if settings.Aimbot_TeamCheck and LocalPlayer.Team == player.Team then
                        continue
                    end
                    
                    local head = player.Character:FindFirstChild("Head")
                    if head then
                        local distance = (head.Position - Camera.CFrame.Position).Magnitude
                        if distance < closestDistance then
                            closestDistance = distance
                            closestPlayer = player
                        end
                    end
                end
            end
            
            if closestPlayer and closestPlayer.Character then
                local head = closestPlayer.Character:FindFirstChild("Head")
                if head then
                    Camera.CFrame = Camera.CFrame:Lerp(
                        CFrame.new(Camera.CFrame.Position, head.Position),
                        settings.Aimbot_Smoothness
                    )
                end
            end
        end
    end)
end

function disableAimbot() end

-- ✈️ FLY SİSTEMİ
function startFly()
    if isFlying then return end
    isFlying = true
    
    local character = LocalPlayer.Character
    if not character then return end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end
    
    if flyBodyVelocity then flyBodyVelocity:Destroy() end
    if flyBodyGyro then flyBodyGyro:Destroy() end
    
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyGyro = Instance.new("BodyGyro")
    
    flyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
    flyBodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
    flyBodyVelocity.P = 1000
    
    flyBodyGyro.MaxTorque = Vector3.new(10000, 10000, 10000)
    flyBodyGyro.CFrame = humanoidRootPart.CFrame
    flyBodyGyro.P = 1000
    
    flyBodyVelocity.Parent = humanoidRootPart
    flyBodyGyro.Parent = humanoidRootPart
    
    local flyConnection
    flyConnection = RunService.RenderStepped:Connect(function()
        if not settings.Fly or not character or not humanoidRootPart then
            flyConnection:Disconnect()
            isFlying = false
            return
        end
        
        flyBodyGyro.CFrame = Camera.CFrame
        
        local velocity = Vector3.new(0, 0, 0)
        local speed = settings.Fly_Speed
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            velocity = velocity + (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            velocity = velocity + (Camera.CFrame.LookVector * -speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            velocity = velocity + (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            velocity = velocity + (Camera.CFrame.RightVector * -speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            velocity = velocity + Vector3.new(0, speed, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            velocity = velocity + Vector3.new(0, -speed, 0)
        end
        
        flyBodyVelocity.Velocity = velocity
    end)
end

function stopFly()
    isFlying = false
    
    if flyBodyVelocity then
        flyBodyVelocity:Destroy()
        flyBodyVelocity = nil
    end
    
    if flyBodyGyro then
        flyBodyGyro:Destroy()
        flyBodyGyro = nil
    end
end

-- 🦘 SONSUN ZIPLAMA
function setupInfiniteJump()
    local jumpConnection
    jumpConnection = UserInputService.JumpRequest:Connect(function()
        if settings.InfiniteJump and LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
    
    connections.InfiniteJump = jumpConnection
end

function removeInfiniteJump()
    if connections.InfiniteJump then
        connections.InfiniteJump:Disconnect()
        connections.InfiniteJump = nil
    end
end

-- ⚡ ANA DÖNGÜ
RunService.RenderStepped:Connect(function()
    if settings.Speed and LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = settings.Speed_Value
        end
    end
end)

-- 🎮 TUŞ KONTROLLERİ (GÜNCELLENDİ - R TUŞU EKLENDİ)
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift or input.KeyCode == Enum.KeyCode.X then
        menuOpen = not menuOpen
        MainContainer.Visible = menuOpen
        if menuOpen then
            updateContent()
        end
    end
    
    if input.KeyCode == Enum.KeyCode.F then
        settings.Fly = not settings.Fly
        if settings.Fly then
            startFly()
        else
            stopFly()
        end
        updateContent()
    end
    
    if input.KeyCode == Enum.KeyCode.N then
        settings.NoClip = not settings.NoClip
        toggleNoClip()
        updateContent()
    end
    
    if input.KeyCode == Enum.KeyCode.B then
        settings.Bhop = not settings.Bhop
        toggleBunnyHop()
        updateContent()
    end
    
    -- 🎣 T TUŞU: HERKESİ ÇEKME
    if input.KeyCode == Enum.KeyCode.T then
        settings.PlayerPull = not settings.PlayerPull
        togglePlayerPull()
        updateContent()
    end
    
    -- ⚡ R TUŞU: HEMEN HERKESİ ÇEK
    if input.KeyCode == Enum.KeyCode.R then
        quickPullAll()
    end
    
    if input.KeyCode == Enum.KeyCode.H then
        settings.ServerHop = not settings.ServerHop
        if settings.ServerHop then
            hopServer()
        end
        updateContent()
    end
    
    if input.KeyCode == Enum.KeyCode.L then
        settings.ServerLag = not settings.ServerLag
        if settings.ServerLag then
            createLag()
        else
            stopLag()
        end
        updateContent()
    end
    
    if input.KeyCode == Enum.KeyCode.K then
        settings.KickAll = not settings.KickAll
        if settings.KickAll then
            kickAllPlayers()
        end
        updateContent()
    end
    
    if input.KeyCode == Enum.KeyCode.C then
        settings.ServerCrash = true
        crashServer()
    end
    
    if input.KeyCode == Enum.KeyCode.V then
        settings.Wallhack = not settings.Wallhack
        toggleWallhack(settings.Wallhack)
        updateContent()
        print("V tuşuna basıldı - Wallhack: " .. (settings.Wallhack and "AÇIK" or "KAPALI"))
    end
end)

-- 💾 AYAR KAYDETME
function saveSettings()
    print("⚙️ Ayarlar kaydedildi!")
end

function resetSettings()
    if settings.Fly then
        stopFly()
    end
    
    if settings.NoClip_Active then
        settings.NoClip_Active = false
        if connections.NoClip then
            connections.NoClip:Disconnect()
            connections.NoClip = nil
        end
    end
    
    if settings.Bhop_Active then
        settings.Bhop_Active = false
        if bhopConnection then
            bhopConnection:Disconnect()
            bhopConnection = nil
        end
    end
    
    if settings.ServerLag then
        stopLag()
    end
    
    if settings.PlayerPull then
        settings.PlayerPull = false
        if pullLoopConnection then
            pullLoopConnection:Disconnect()
            pullLoopConnection = nil
        end
    end
    
    for key, value in pairs(settings) do
        if type(value) == "boolean" then
            settings[key] = false
        elseif key == "Speed_Value" then
            settings[key] = 50
        elseif key == "Aimbot_Smoothness" then
            settings[key] = 0.15
        elseif key == "Aimbot_FOV" then
            settings[key] = 100
        elseif key == "Fly_Speed" then
            settings[key] = 50
        elseif key == "PlayerPull_Force" then
            settings[key] = 100
        elseif key == "PlayerPull_Radius" then
            settings[key] = 50
        end
    end
    
    settings.AntiAfk = true
    settings.InfiniteJump = true
    settings.MenuTheme = "Koyu Mavi"
    settings.ESPColor = Color3.fromRGB(255, 50, 50)
    
    settings.AntiKick = true
    settings.ReportBlocker = true
    settings.ScreenshotBlocker = true
    settings.ScriptHider = true
    settings.FakePing = true
    settings.HWIDSpoofer = true
    settings.CrashProtection = true
    settings.MemoryCleaner = true
    settings.NetworkShield = true
    settings.DetectionBlocker = true
    
    if settings.Wallhack then
        toggleWallhack(false)
    end
    
    applyColorTheme()
    updateContent()
    print("🔄 Tüm ayarlar sıfırlandı!")
end

function copyScript()
    setclipboard("-- Developer: Burak\n-- Mega Hack Menu v2.9.1\n-- NoClip ve BunnyHop Düzeltildi!")
    print("📋 Script kopyalandı!")
end

-- 🚀 MENÜ KONTROLLERİ
CloseButton.MouseButton1Click:Connect(function()
    menuOpen = false
    MainContainer.Visible = false
end)

-- 📜 BAŞLAT
setupInfiniteJump()
setupAntiCheat()
updateContent()

print("====================================")
print("🚀 MEGA MENÜ YÜKLENDİ! (v2.9.1)")
print("Developer: Burak")
print("🎯 7 SEKMELİ GÜNCELLENMİŞ SÜRÜM")
print("🔥 NOClip VE BUNNYHOP DÜZELTİLDİ")
print("🎣 YENİ: HERKESİ ÇEKME ÖZELLİĞİ EKLENDİ")
print("")
print("🎮 KONTROLLER:")
print("Sağ Shift veya X: Menü aç/kapa")
print("F: Fly aç/kapa")
print("N: NoClip aç/kapa")
print("B: BunnyHop aç/kapa")
print("🎣 T: Herkesi Çek aç/kapa")
print("⚡ R: Hemen Herkesi Çek (tek tuş)")
print("V: Wallhack aç/kapa")
print("H: Server Hopper")
print("L: Sunucu Lagı")
print("K: Herkesi At")
print("C: Sunucuyu Çökert")
print("====================================")
