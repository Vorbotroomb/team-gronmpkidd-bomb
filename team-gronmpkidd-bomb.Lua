-- TEAM GRONMPKIDD - TIMED ANNIHILATION (ALARM AT 10s)
local Player = game:GetService("Players").LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Som do Alarme (Toca apenas no final)
local AlarmSound = Instance.new("Sound", game:GetService("SoundService"))
AlarmSound.SoundId = "rbxassetid://1840227705"
AlarmSound.Looped = true
AlarmSound.Volume = 5

-- Som do Banimento (Final)
local BanSound = Instance.new("Sound", game:GetService("SoundService"))
BanSound.SoundId = "rbxassetid://17567749644"
BanSound.Volume = 10

-- Criando a Interface
local Screen = Instance.new("ScreenGui", PlayerGui)
Screen.Name = "Gronmpkidd_Destroyer"
Screen.ResetOnSpawn = false

-- 1. BOTÃO INICIAL (DESTROY)
local DestroyBtn = Instance.new("TextButton", Screen)
DestroyBtn.Name = "MainButton"
DestroyBtn.Size = UDim2.new(0, 120, 0, 40)
DestroyBtn.Position = UDim2.new(0.5, -60, 0.05, 0)
DestroyBtn.BackgroundColor3 = Color3.new(0.5, 0, 0)
DestroyBtn.Text = "DESTROY"
DestroyBtn.TextColor3 = Color3.new(1, 1, 1)
DestroyBtn.Font = Enum.Font.SourceSansBold
DestroyBtn.TextSize = 20
Instance.new("UICorner", DestroyBtn)

-- 2. PAINEL DO TIMER
local TimerFrame = Instance.new("Frame", Screen)
TimerFrame.Size = UDim2.new(0, 250, 0, 200)
TimerFrame.Position = UDim2.new(0.5, -125, 0.5, -100)
TimerFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TimerFrame.Visible = false
TimerFrame.Active = true
TimerFrame.Draggable = true
Instance.new("UICorner", TimerFrame)

local Title = Instance.new("TextLabel", TimerFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "SET EXPLOSION TIME"
Title.TextColor3 = Color3.new(1, 0, 0)
Title.BackgroundTransparency = 1
Title.TextSize = 18

local function CreateInput(name, pos, placeholder)
    local i = Instance.new("TextBox", TimerFrame)
    i.Name = name
    i.Size = UDim2.new(0, 60, 0, 30)
    i.Position = pos
    i.PlaceholderText = placeholder
    i.Text = "0"
    i.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    i.TextColor3 = Color3.new(1, 1, 1)
    return i
end

local InH = CreateInput("Hours", UDim2.new(0.1, 0, 0.3, 0), "HH")
local InM = CreateInput("Mins", UDim2.new(0.4, 0, 0.3, 0), "MM")
local InS = CreateInput("Secs", UDim2.new(0.7, 0, 0.3, 0), "SS")

local StartBtn = Instance.new("TextButton", TimerFrame)
StartBtn.Size = UDim2.new(0.8, 0, 0, 40)
StartBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
StartBtn.Text = "START COUNTDOWN"
StartBtn.TextColor3 = Color3.new(1, 1, 1)

DestroyBtn.MouseButton1Click:Connect(function()
    TimerFrame.Visible = not TimerFrame.Visible
end)

StartBtn.MouseButton1Click:Connect(function()
    local totalSeconds = (tonumber(InH.Text) or 0) * 3600 + (tonumber(InM.Text) or 0) * 60 + (tonumber(InS.Text) or 0)
    
    TimerFrame.Visible = false
    DestroyBtn.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)

    -- Loop da contagem
    for i = totalSeconds, 0, -1 do
        -- Ativa o som apenas quando faltar 10 segundos
        if i == 10 then
            AlarmSound:Play()
            DestroyBtn.BackgroundColor3 = Color3.new(0.6, 0, 0) -- Fica vermelho pra avisar
        end
        
        local h = math.floor(i / 3600)
        local m = math.floor((i % 3600) / 60)
        local s = i % 60
        DestroyBtn.Text = string.format("%02d:%02d:%02d", h, m, s)
        wait(1)
    end

    -- FINAL: BANIMENTO
    AlarmSound:Stop()
    BanSound:Play()
    
    DestroyBtn.Text = "SERVER BANNED"
    DestroyBtn.BackgroundColor3 = Color3.new(1, 0, 0)
    
    wait(2) -- Tempo para ouvir o som final antes do kick

    pcall(function()
        Player:Kick("\n[TEAM GRONMPKIDD]\nVocê e todos os outros foram banidos.\nMotivo: O tempo acabou.")
    end)
end)

print("Gronmpkidd Destroyer (10s Alarm) Loaded!")
