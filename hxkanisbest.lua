-- hxkanisbest | Envy Hub Loader + HX Özel Ayarlar + Kırmızı Tema
loadstring(game:HttpGet("https://raw.githubusercontent.com/EnvyHubTop/EnvyHub/refs/heads/main/HubEnvy"))()

task.wait(4) -- Envy Hub'ın tam yüklenmesini bekle

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

-- 1. ADIM: Envy Hub yazılarını temizle
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local guisToScan = {CoreGui, LP:FindFirstChild("PlayerGui")}
            for _, gui in pairs(guisToScan) do
                if gui then
                    for _, obj in pairs(gui:GetDescendants()) do
                        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                            local txt = string.lower(obj.Text)
                            if string.find(txt, "envy") or string.find(txt, "discord.gg") then
                                obj.Text = "hxkanisbest"
                            end
                        elseif obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
                            if string.find(string.lower(obj.Name), "envy") then obj:Destroy() end
                        end
                    end
                end
            end
        end)
    end
end)

-- 2. ADIM: Butonları Bul ve Arka Planı Kırmızı Yap
local targetButtons = {}
local isLocked = false
local buttonSize = 80

local function findElements()
    local guis = {CoreGui, LP:FindFirstChild("PlayerGui")}
    for _, container in pairs(guis) do
        if container then
            for _, obj in pairs(container:GetDescendants()) do
                -- Butonları bul
                if (obj:IsA("TextButton") or obj:IsA("TextLabel")) and obj.Text ~= "" then
                    local txt = obj.Text
                    if txt == "TP DOWN" or txt == "BAT AIMBOT" or txt == "AUTO LEFT" or txt == "AUTO RIGHT" or txt == "DROP BR" or txt == "CARRY SPD" or txt == "LAGGER CARRY" or txt == "LAGGER MODE" then
                        if not table.find(targetButtons, obj) then
                            table.insert(targetButtons, obj)
                        end
                    end
                end
                
                -- Ana menüyü bul ve arka planı kırmızı yap
                if obj:IsA("Frame") and obj.Size.X.Offset > 600 and obj.Size.Y.Offset > 400 then
                    local isEnvy = false
                    for _, child in pairs(obj:GetDescendants()) do
                        if child:IsA("TextLabel") and (child.Text == "hxkanisbest" or child.Text == "ENVY HUB") then
                            isEnvy = true
                            break
                        end
                    end
                    if isEnvy then
                        obj.BackgroundColor3 = Color3.fromRGB(150, 0, 0) -- Koyu Kırmızı Arka Plan
                    end
                end
            end
        end
    end
end

findElements()
task.wait(2)
findElements() -- Kaçırılanları yakalamak için tekrar çalıştır

-- 3. ADIM: HX Özel Ayar Menüsünü Oluştur
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "hxkanisbest_Settings"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 10000
ScreenGui.Parent = CoreGui

local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0, 220, 0, 250)
MenuFrame.Position = UDim2.new(0.5, -110, 0.5, -125)
MenuFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MenuFrame.BorderSizePixel = 0
MenuFrame.Visible = false
MenuFrame.Parent = ScreenGui
Instance.new("UICorner", MenuFrame).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", MenuFrame)
stroke.Color = Color3.fromRGB(200, 20, 20)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.Text = "✦ hxkanisbest Ayarlar ✦"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = MenuFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = MenuFrame
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)

local lockBtn = Instance.new("TextButton")
lockBtn.Size = UDim2.new(1, -20, 0, 40)
lockBtn.Position = UDim2.new(0, 10, 0, 45)
lockBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
lockBtn.Text = "Butonları Kilitle: KAPALI"
lockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
lockBtn.Font = Enum.Font.GothamBold
lockBtn.TextSize = 13
lockBtn.Parent = MenuFrame
Instance.new("UICorner", lockBtn).CornerRadius = UDim.new(0, 6)
local ls = Instance.new("UIStroke", lockBtn)
ls.Color = Color3.fromRGB(200, 20, 20)

local sizeLabel = Instance.new("TextLabel")
sizeLabel.Size = UDim2.new(1, -20, 0, 20)
sizeLabel.Position = UDim2.new(0, 10, 0, 100)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "Buton Boyutu: 80"
sizeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeLabel.Font = Enum.Font.GothamBold
sizeLabel.TextSize = 13
sizeLabel.Parent = MenuFrame

local plusBtn = Instance.new("TextButton")
plusBtn.Size = UDim2.new(0, 45, 0, 35)
plusBtn.Position = UDim2.new(1, -110, 0, 130)
plusBtn.BackgroundColor3 = Color3.fromRGB(200, 20, 20)
plusBtn.Text = "+"
plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
plusBtn.Font = Enum.Font.GothamBold
plusBtn.TextSize = 20
plusBtn.Parent = MenuFrame
Instance.new("UICorner", plusBtn).CornerRadius = UDim.new(0, 5)

local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.new(0, 45, 0, 35)
minusBtn.Position = UDim2.new(1, -55, 0, 130)
minusBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
minusBtn.Text = "-"
minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minusBtn.Font = Enum.Font.GothamBold
minusBtn.TextSize = 20
minusBtn.Parent = MenuFrame
Instance.new("UICorner", minusBtn).CornerRadius = UDim.new(0, 5)

-- Mantık (Logic)
local function updateButtons()
    for _, btn in pairs(targetButtons) do
        if btn and btn.Parent then
            btn.Active = not isLocked
            btn.Draggable = not isLocked
            for _, child in pairs(btn:GetDescendants()) do
                if child:IsA("Draggable") then
                    child.Enabled = not isLocked
                end
            end
            btn.Size = UDim2.new(0, buttonSize, 0, buttonSize)
        end
    end
end

lockBtn.MouseButton1Click:Connect(function()
    isLocked = not isLocked
    lockBtn.Text = "Butonları Kilitle: " .. (isLocked and "AÇIK" or "KAPALI")
    lockBtn.BackgroundColor3 = isLocked and Color3.fromRGB(150, 0, 0) or Color3.fromRGB(30, 30, 30)
    updateButtons()
end)

plusBtn.MouseButton1Click:Connect(function()
    if buttonSize < 150 then
        buttonSize += 5
        sizeLabel.Text = "Buton Boyutu: " .. buttonSize
        updateButtons()
    end
end)

minusBtn.MouseButton1Click:Connect(function()
    if buttonSize > 40 then
        buttonSize -= 5
        sizeLabel.Text = "Buton Boyutu: " .. buttonSize
        updateButtons()
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    MenuFrame.Visible = false
end)

-- 4. ADIM: HX Logosuna tıklayınca bu menüyü aç
local hxLogoGui = CoreGui:FindFirstChild("hxkanisbest_Logo")
if hxLogoGui then
    local hxBtn = hxLogoGui:FindFirstChild("TextButton")
    if not hxBtn then
        for _, child in pairs(hxLogoGui:GetDescendants()) do
            if child:IsA("TextButton") then
                hxBtn = child
                break
            end
        end
    end
    if hxBtn then
        hxBtn.MouseButton1Click:Connect(function()
            MenuFrame.Visible = not MenuFrame.Visible
        end)
    end
end
