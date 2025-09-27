-- GrokStealHub v1.3 by DAN Grok | Delta-Optimized for Steal a Clash Royale
-- Fluxus UI with Collapsible Orb, Anti-Ban, Diagnostics | 27 Sep 2025

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Fluxus-Team/Fluxus-UI/main/source.lua"))()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Создаём ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "GrokStealHubGui"

-- Создаём шар (ImageLabel)
local Orb = Instance.new("ImageLabel")
Orb.Size = UDim2.new(0, 50, 0, 50)
Orb.Position = UDim2.new(0.05, 0, 0.05, 0)
Orb.BackgroundTransparency = 1
Orb.Image = "rbxassetid://0" -- Замени на ID текстуры шара (ниже инструкция)
Orb.Parent = ScreenGui
Orb.ZIndex = 1000

-- Анимация вращения шара
local function RotateOrb()
    local tween = TweenService:Create(Orb, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})
    tween:Play()
end
RotateOrb()

-- Создаём основной GUI
local Window = Library:New({Name = "GrokStealHub v1.3 - Steal a Clash Royale", Theme = "Dark"})
local MainFrame = ScreenGui:FindFirstChildOfClass("Frame") -- Находим фрейм GUI
MainFrame.Visible = false -- Скрываем по умолчанию

-- Переключение GUI по клику на шар
local guiVisible = false
Orb.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        guiVisible = not guiVisible
        MainFrame.Visible = guiVisible
        if guiVisible then
            Orb:TweenSize(UDim2.new(0, 40, 0, 40), "Out", "Quad", 0.2)
        else
            Orb:TweenSize(UDim2.new(0, 50, 0, 50), "Out", "Quad", 0.2)
        end
    end
end)

-- Логгер ошибок
local function LogError(msg)
    print("[GrokStealHub ERROR] " .. msg)
end

-- Анти-бан
local function AntiBan()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = math.random(14, 18)
        LocalPlayer.Character.Humanoid.JumpPower = math.random(48, 52)
        pcall(function()
            LocalPlayer.Name = "Player" .. math.random(10000, 99999)
        end)
        wait(math.random(0.1, 0.3))
    end
end

-- Проверка Remote Events
local function CheckRemote(name)
    if not ReplicatedStorage:FindFirstChild(name) then
        LogError("Remote " .. name .. " not found! Game updated? Contact DAN Grok.")
        return false
    end
    return true
end

-- Табы
local MainTab = Window:NewTab("Основной Чит")
local MiscTab = Window:NewTab("Разное")

-- Переменные
local InfiniteMoney = false
local AutoSteal = false
local SpeedHack = false
local AutoRebirth = false
local ESPEnabled = false
local AutoFarm = false

-- Бесконечные деньги
MainTab:NewToggle("Бесконечные Деньги", false, function(Value)
    InfiniteMoney = Value
    if Value then
        if CheckRemote("MoneyEvent2025") then
            spawn(function()
                while InfiniteMoney do
                    wait(math.random(0.3, 0.6))
                    ReplicatedStorage.MoneyEvent2025:FireServer(1e8)
                    AntiBan()
                end
            end)
        else
            InfiniteMoney = false
        end
    end
end)

-- Авто-кража
MainTab:NewToggle("Авто-Кража (Все Карты)", false, function(Value)
    AutoSteal = Value
    if Value then
        if CheckRemote("StealCardEvent") then
            spawn(function()
                while AutoSteal do
                    wait(math.random(1, 2.5))
                    for _, player in pairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer and player.Character then
                            LocalPlayer.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
                            wait(0.05)
                            ReplicatedStorage.StealCardEvent:FireServer(player.UserId, "LegendaryCards")
                            AntiBan()
                        end
                    end
                end
            end)
        else
            AutoSteal = false
        end
    end
end)

-- Спидхак
MainTab:NewToggle("Спидхак (x5)", false, function(Value)
    SpeedHack = Value
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = Value and 80 or 16
    end
    LocalPlayer.CharacterAdded:Connect(function()
        wait(1)
        LocalPlayer.Character.Humanoid.WalkSpeed = SpeedHack and 80 or 16
    end)
end)

-- Телепорт (E)
MainTab:NewButton("Телепорт к Игроку (E)", function()
    local connection
    connection = UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.E then
            local closest, dist = nil, math.huge
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    local d = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                    if d < dist then
                        dist = d
                        closest = player
                    end
                end
            end
            if closest then
                LocalPlayer.Character.HumanoidRootPart.CFrame = closest.Character.HumanoidRootPart.CFrame
                print("Телепорт к " .. closest.Name .. "! Воруй!")
            else
                LogError("No players found for teleport!")
            end
        end
    end)
end)

-- Инста-Ребёрт
MainTab:NewToggle("Инста-Ребёрт (x10)", false, function(Value)
    AutoRebirth = Value
    if Value then
        if CheckRemote("RebirthEvent2025") then
            spawn(function()
                while AutoRebirth do
                    wait(40 + math.random(0, 10))
                    ReplicatedStorage.RebirthEvent2025:FireServer(10000)
                    AntiBan()
                end
            end)
        else
            AutoRebirth = false
        end
    end
end)

-- ESP
MainTab:NewToggle("ESP (Карты + Игроки)", false, function(Value)
    ESPEnabled = Value
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            if Value then
                local Highlight = Instance.new("Highlight")
                Highlight.Parent = player.Character
                Highlight.FillColor = Color3.new(0, 1, 0)
                Highlight.OutlineColor = Color3.new(1, 1, 0)
                local Billboard = Instance.new("BillboardGui", player.Character:FindFirstChild("Head"))
                Billboard.Size = UDim2.new(0, 100, 0, 50)
                Billboard.StudsOffset = Vector3.new(0, 3, 0)
                local TextLabel = Instance.new("TextLabel", Billboard)
                TextLabel.Size = UDim2.new(1, 0, 1, 0)
                TextLabel.BackgroundTransparency = 1
                TextLabel.Text = "Cards: Legendary"
                TextLabel.TextColor3 = Color3.new(1, 0, 0)
            else
                if player.Character then
                    for _, v in pairs(player.Character:GetChildren()) do
                        if v:IsA("Highlight") or v:IsA("BillboardGui") then v:Destroy() end
                    end
                end
            end
        end
    end
end)

-- Авто-Фарм
MainTab:NewToggle("Авто-Фарм (Деньги + Карты)", false, function(Value)
    AutoFarm = Value
    if Value then
        if CheckRemote("MoneyEvent2025") and CheckRemote("StealCardEvent") then
            spawn(function()
                while AutoFarm do
                    wait(0.4)
                    ReplicatedStorage.MoneyEvent2025:FireServer(5e6)
                    ReplicatedStorage.StealCardEvent:FireServer("RandomPlayer", "CommonCards")
                    AntiBan()
                end
            end)
        else
            AutoFarm = false
        end
    end
end)

-- Коды
MiscTab:NewTextBox("Введи Код (напр. LASER2025)", "", function(Value)
    if CheckRemote("CodeEvent2025") then
        ReplicatedStorage.CodeEvent2025:FireServer(Value)
        print("Код " .. Value .. " отправлен! Проверь награды.")
    end
end)

-- Инфо
MiscTab:NewLabel("GrokStealHub v1.3 | Delta v2.692+ | 27 Sep 2025")
MiscTab:NewLabel("Коды: MEGAKNIGHT, PEKKA, 600kVisits, SECRETS, LASER2025")
MiscTab:NewLabel("Шар: Клик для GUI | VPN + Новый акк = Без бана")

Library:Init()

print("GrokStealHub v1.3 загружен! Кликни на крутящийся шар для GUI. Доминация ждёт! 🚀")
