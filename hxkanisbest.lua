-- hxkanisbest | Envy Hub Loader + Temizleyici + Buton Kilitleyici
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

-- 1. ADIM: ENVY HUB'I YÜKLE
loadstring(game:HttpGet("https://raw.githubusercontent.com/EnvyHubTop/EnvyHub/refs/heads/main/HubEnvy"))()

-- 2. ADIM: ARKA PLANDA AGRESİF TEMİZLEYİCİ ÇALIŞSIN
task.spawn(function()
    while task.wait(0.2) do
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
                        end
                    end
                end
            end

            if LP.Character then
                for _, child in pairs(LP.Character:GetDescendants()) do
                    if child:IsA("BillboardGui") or child:IsA("SurfaceGui") then
                        if string.find(string.lower(child.Name), "envy") or string.find(string.lower(child.Name), "discord") then
                            child:Destroy()
                        else
                            for _, txt in pairs(child:GetDescendants()) do
                                if txt:IsA("TextLabel") and (string.find(string.lower(txt.Text), "envy") or string.find(string.lower(txt.Text), "discord")) then
                                    child:Destroy()
                                    break
                                end
                            end
                        end
                    end
                end
            end

            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
                    if string.find(string.lower(obj.Name), "envy") or string.find(string.lower(obj.Name), "discord") then
                        obj:Destroy()
                    else
                        for _, txt in pairs(obj:GetDescendants()) do
                            if txt:IsA("TextLabel") and (string.find(string.lower(txt.Text), "envy") or string.find(string.lower(txt.Text), "discord")) then
                                obj:Destroy()
                                break
                            end
                        end
                    end
                end
            end
        end)
    end
end)

-- 3. ADIM: SAĞDAKİ BUTONLARI BUL VE KİLİTLE
local targetButtons = {}
local isLocked = false

task.spawn(function()
    while task.wait(1) do
        local guis = {CoreGui, LP:FindFirstChild("PlayerGui")}
        for _, container in pairs(guis) do
            if container then
                for _, obj in pairs(container:GetDescendants()) do
                    -- Hedef butonları metinlerinden tanıyoruz
                    if (obj:IsA("TextButton") or obj:IsA("TextLabel")) and obj.Text ~= "" then
                        local txt = obj.Text
                        if txt == "TP DOWN" or txt == "BAT AIMBOT" or txt == "AUTO LEFT" or txt == "AUTO RIGHT" or txt == "DROP BR" or txt == "CARRY SPD" or txt == "LAGGER CARRY" or txt == "LAGGER MODE" then
                            if not table.find(targetButtons, obj) then
                                table.insert(targetButtons, obj)
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- 4. ADIM: KİLİT BUTONUNU EKLE (Sol Alt Köşe)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "hxkanisbest_LockBtn"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 9999
ScreenGui.Parent = CoreGui

local LockBtn = Instance.new("TextButton")
LockBtn.Size = UDim2.new(0, 45, 0, 45)
LockBtn.Position = UDim2.new(0, 20, 1, -75)
LockBtn.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
LockBtn.Text = "🔓"
LockBtn.TextColor3 = Color3.fromRGB(255, 30, 30)
LockBtn.TextSize = 22
LockBtn.Font = Enum.Font.GothamBold
LockBtn.AutoButtonColor = false
LockBtn.Parent = ScreenGui
Instance.new("UICorner", LockBtn).CornerRadius = UDim.new(1, 0)

local stroke = Instance.new("UIStroke", LockBtn)
stroke.Color = Color3.fromRGB(200, 20, 20)
stroke.Thickness = 2

-- Kilit Mantığı
LockBtn.MouseButton1Click:Connect(function()
    isLocked = not isLocked
    
    if isLocked then
        LockBtn.Text = "🔒" -- Kilitli ikonu
        LockBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    else
        LockBtn.Text = "🔓" -- Açık ikonu
        LockBtn.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    end

    for _, btn in pairs(targetButtons) do
        if btn and btn.Parent then
            -- Butonların sürüklenmesini engelle
            btn.Active = not isLocked
            btn.Draggable = not isLocked
            for _, child in pairs(btn:GetDescendants()) do
                if child:IsA("Draggable") then
                    child.Enabled = not isLocked
                end
            end
        end
    end
end)
