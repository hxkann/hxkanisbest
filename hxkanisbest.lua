-- hxkanisbest | Envy Hub Loader + Agresif Temizleyici (Perdesiz)
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local TweenService = game:GetService("TweenService")

-- 1. ADIM: ENVY HUB'I YÜKLE (Perde yok, direkt yükle)
loadstring(game:HttpGet("https://raw.githubusercontent.com/EnvyHubTop/EnvyHub/refs/heads/main/HubEnvy"))()

-- 2. ADIM: ARKA PLANDA AGRESİF TEMİZLEYİCİ ÇALIŞSIN
task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            -- A) Menülerdeki yazıları değiştir (Envy Hub -> hxkanisbest)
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

            -- B) Karakterin üstündeki panoları (BillboardGui) yok et
            if LP.Character then
                for _, child in pairs(LP.Character:GetDescendants()) do
                    if child:IsA("BillboardGui") or child:IsA("SurfaceGui") then
                        if string.find(string.lower(child.Name), "envy") or string.find(string.lower(child.Name), "discord") then
                            child:Destroy()
                        else
                            -- İsmi farklı olsa bile içindeki yazıya bak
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

            -- C) Oyun dünyasındaki (Workspace) diğer panoları yok et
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

-- 3. ADIM: HX LOGOSUNU EKLE (Envy Hub açıldıktan hemen sonra)
task.wait(3) -- Envy Hub'ın yüklenmesi için 3 saniye bekle

if CoreGui:FindFirstChild("hxkanisbest_Logo") then
    CoreGui.hxkanisbest_Logo:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "hxkanisbest_Logo"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 9999
ScreenGui.Parent = CoreGui

local HX = Instance.new("TextButton")
HX.Size = UDim2.new(0, 55, 0, 55)
HX.Position = UDim2.new(0, 20, 1, -75)
HX.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
HX.Text = "HX"
HX.TextColor3 = Color3.fromRGB(255, 30, 30)
HX.TextSize = 22
HX.Font = Enum.Font.GothamBold
HX.AutoButtonColor = false
HX.Parent = ScreenGui
Instance.new("UICorner", HX).CornerRadius = UDim.new(1, 0)

local stroke = Instance.new("UIStroke", HX)
stroke.Color = Color3.fromRGB(200, 20, 20)
stroke.Thickness = 2.5

local Notif = Instance.new("TextLabel")
Notif.Size = UDim2.new(0, 220, 0, 35)
Notif.Position = UDim2.new(0.5, -110, 0, 20)
Notif.BackgroundColor3 = Color3.fromRGB(180, 15, 15)
Notif.Text = "✦ hxkanisbest yüklendi ✦"
Notif.TextColor3 = Color3.fromRGB(255, 255, 255)
Notif.TextSize = 14
Notif.Font = Enum.Font.GothamBold
Notif.Parent = ScreenGui
Instance.new("UICorner", Notif).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", Notif).Color = Color3.fromRGB(255, 100, 100)

task.delay(3, function()
    TweenService:Create(Notif, TweenInfo.new(0.5), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
    task.wait(0.6)
    Notif:Destroy()
end)

-- HX Logosu Animasyonu (Nabız)
task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(stroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 5}):Play()
        task.wait(0.8)
        TweenService:Create(stroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 2.5}):Play()
        task.wait(0.8)
    end
end)

-- HX Logosuna tıklayınca menüyü aç/kapat
HX.MouseButton1Click:Connect(function()
    for _, gui in pairs(CoreGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "hxkanisbest_Logo" then
            pcall(function()
                gui.Enabled = not gui.Enabled
            end)
        end
    end
end)
