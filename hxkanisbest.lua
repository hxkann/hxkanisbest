-- hxkanisbest | Envy Hub Loader + Tam Temizleyici
loadstring(game:HttpGet("https://raw.githubusercontent.com/EnvyHubTop/EnvyHub/refs/heads/main/HubEnvy"))()

task.wait(3)

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

-- 1. ADIM: Ekrandaki ve Karakter Üstündeki Tüm "Envy" ve "Discord" Yazılarını Yok Et
task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            -- GUI'lerdeki yazıları temizle (Menü vs.)
            local guisToScan = {CoreGui, LP:FindFirstChild("PlayerGui")}
            for _, gui in pairs(guisToScan) do
                if gui then
                    for _, obj in pairs(gui:GetDescendants()) do
                        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                            local txt = string.lower(obj.Text)
                            if string.find(txt, "envy") or string.find(txt, "discord.gg/envyhub") then
                                obj.Text = string.gsub(obj.Text, "[Ee][Nn][Vv][Yy] [Hh][Uu][Bb]", "hxkanisbest")
                                if string.find(string.lower(obj.Text), "discord") or string.find(string.lower(obj.Text), "envy") then
                                    obj.Text = "hxkanisbest"
                                end
                            end
                        elseif obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
                            if string.find(string.lower(obj.Name), "envy") then obj:Destroy() end
                        end
                    end
                end
            end

            -- Karakterin üstündeki reklamları (Workspace) temizle
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
                    if string.find(string.lower(obj.Name), "envy") then
                        obj:Destroy()
                    else
                        for _, txt in pairs(obj:GetDescendants()) do
                            if txt:IsA("TextLabel") or txt:IsA("TextButton") then
                                local t = string.lower(txt.Text)
                                if string.find(t, "envy") or string.find(t, "discord.gg/envyhub") then
                                    txt.Text = "hxkanisbest"
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)

-- 2. ADIM: HX Logomuzu Ekle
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

local corner = Instance.new("UICorner", HX)
corner.CornerRadius = UDim.new(1, 0)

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

task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(stroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 5}):Play()
        task.wait(0.8)
        TweenService:Create(stroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 2.5}):Play()
        task.wait(0.8)
    end
end)

HX.MouseButton1Click:Connect(function()
    for _, gui in pairs(CoreGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "hxkanisbest_Logo" then
            pcall(function()
                gui.Enabled = not gui.Enabled
            end)
        end
    end
end)
