-- [[ GB NEGAO PREMIMUM UI - V7 COMPLETO ATUALIZADO ]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("GbNegao_Premium") then playerGui.GbNegao_Premium:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GbNegao_Premium"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local function applyStyle(obj, radius, color)
    local corner = Instance.new("UICorner", obj)
    corner.CornerRadius = UDim.new(0, radius)
    if color then obj.BackgroundColor3 = color end
end

--- --- TELA DE LOGIN ---
local loginFrame = Instance.new("Frame", screenGui)
loginFrame.Size = UDim2.new(0, 320, 0, 180)
loginFrame.Position = UDim2.new(0.5, -160, 0.5, -90)
loginFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
applyStyle(loginFrame, 12)

local passInput = Instance.new("TextBox", loginFrame)
passInput.Size = UDim2.new(0.8, 0, 0, 45)
passInput.Position = UDim2.new(0.1, 0, 0.35, 0)
passInput.PlaceholderText = "Senha"
passInput.Text = ""
passInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
passInput.TextColor3 = Color3.new(1, 1, 1)
applyStyle(passInput, 8)

local loginBtn = Instance.new("TextButton", loginFrame)
loginBtn.Size = UDim2.new(0.8, 0, 0, 40)
loginBtn.Position = UDim2.new(0.1, 0, 0.7, 0)
loginBtn.Text = "ENTRAR"
loginBtn.BackgroundColor3 = Color3.fromRGB(141, 7, 7)
loginBtn.TextColor3 = Color3.new(1, 1, 1)
loginBtn.Font = Enum.Font.GothamBold
applyStyle(loginBtn, 8)

--- --- INTERFACE PRINCIPAL ---
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 500, 0, 380)
mainFrame.Position = UDim2.new(0.5, -250, 0.5, -190)
mainFrame.BackgroundColor3 = Color3.fromRGB(141, 7, 7)
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui
applyStyle(mainFrame, 15)

local sidebar = Instance.new("Frame", mainFrame)
sidebar.Size = UDim2.new(0, 120, 1, -20)
sidebar.Position = UDim2.new(0, 10, 0, 10)
sidebar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
sidebar.BackgroundTransparency = 0.4
applyStyle(sidebar, 10)

local container = Instance.new("Frame", mainFrame)
container.Size = UDim2.new(1, -150, 1, -50)
container.Position = UDim2.new(0, 140, 0, 40)
container.BackgroundTransparency = 1

-- Páginas
local combatPage = Instance.new("Frame", container)
combatPage.Size = UDim2.new(1, 0, 1, 0)
combatPage.BackgroundTransparency = 1

local farmPage = Instance.new("Frame", container)
farmPage.Size = UDim2.new(1, 0, 1, 0)
farmPage.BackgroundTransparency = 1
farmPage.Visible = false

local visualsPage = Instance.new("Frame", container)
visualsPage.Size = UDim2.new(1, 0, 1, 0)
visualsPage.BackgroundTransparency = 1
visualsPage.Visible = false

local playersPage = Instance.new("Frame", container)
playersPage.Size = UDim2.new(1, 0, 1, 0)
playersPage.BackgroundTransparency = 1
playersPage.Visible = false

local settingsPage = Instance.new("Frame", container)
settingsPage.Size = UDim2.new(1, 0, 1, 0)
settingsPage.BackgroundTransparency = 1
settingsPage.Visible = false

local function createNavBtn(name, pos, page)
    local btn = Instance.new("TextButton", sidebar)
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Position = pos
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    applyStyle(btn, 6)
    
    btn.MouseButton1Click:Connect(function()
        combatPage.Visible = false
        farmPage.Visible = false
        visualsPage.Visible = false
        playersPage.Visible = false
        settingsPage.Visible = false
        page.Visible = true
    end)
end

createNavBtn("COMBAT", UDim2.new(0.05, 0, 0, 10), combatPage)
createNavBtn("FARM", UDim2.new(0.05, 0, 0, 60), farmPage)
createNavBtn("VISUALS", UDim2.new(0.05, 0, 0, 110), visualsPage)
createNavBtn("PLAYERS", UDim2.new(0.05, 0, 0, 160), playersPage)
createNavBtn("SETTINGS", UDim2.new(0.05, 0, 0, 210), settingsPage)

--- --- CONTEÚDO VISUALS ---
local espBtn = Instance.new("TextButton", visualsPage)
espBtn.Size = UDim2.new(1, 0, 0, 45)
espBtn.Text = "ATIVAR SKELETON ESP"
espBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
espBtn.TextColor3 = Color3.new(1, 1, 1)
applyStyle(espBtn, 8)

espBtn.MouseButton1Click:Connect(function()
    if espBtn.Text == "ATIVAR SKELETON ESP" then
        espBtn.Text = "ESP: ON (VISUAL APENAS)"
        espBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    else
        espBtn.Text = "ATIVAR SKELETON ESP"
        espBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end
end)

--- --- CONTEÚDO COMBAT ---
local hbActive = false
local hbBtn = Instance.new("TextButton", combatPage)
hbBtn.Size = UDim2.new(1, 0, 0, 45)
hbBtn.Text = "HITBOX: OFF"
hbBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
hbBtn.TextColor3 = Color3.new(1, 1, 1)
applyStyle(hbBtn, 8)

local sizeBox = Instance.new("TextBox", combatPage)
sizeBox.Size = UDim2.new(1, 0, 0, 40)
sizeBox.Position = UDim2.new(0, 0, 0, 55)
sizeBox.PlaceholderText = "Tamanho"
sizeBox.Text = "10"
sizeBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
sizeBox.TextColor3 = Color3.new(1, 1, 1)
applyStyle(sizeBox, 6)

local transBox = Instance.new("TextBox", combatPage)
transBox.Size = UDim2.new(1, 0, 0, 40)
transBox.Position = UDim2.new(0, 0, 0, 105)
transBox.PlaceholderText = "Transparência"
transBox.Text = "0.7"
transBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
transBox.TextColor3 = Color3.new(1, 1, 1)
applyStyle(transBox, 6)

local delToolBtn = Instance.new("TextButton", combatPage)
delToolBtn.Size = UDim2.new(1, 0, 0, 45)
delToolBtn.Position = UDim2.new(0, 0, 0, 155)
delToolBtn.Text = "GERAR DELETE TOOL"
delToolBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
delToolBtn.TextColor3 = Color3.new(1, 1, 1)
applyStyle(delToolBtn, 8)

--- --- CONTEÚDO SETTINGS ---
for i, data in ipairs({
    {n = "Vermelho", c = Color3.fromRGB(141, 7, 7)},
    {n = "Azul", c = Color3.fromRGB(7, 70, 141)},
    {n = "Roxo", c = Color3.fromRGB(80, 7, 141)},
    {n = "Preto", c = Color3.fromRGB(15, 15, 15)}
}) do
    local cBtn = Instance.new("TextButton", settingsPage)
    cBtn.Size = UDim2.new(1, 0, 0, 35)
    cBtn.Position = UDim2.new(0, 0, 0, 35 + (i * 40))
    cBtn.Text = data.n
    cBtn.BackgroundColor3 = data.c
    cBtn.TextColor3 = Color3.new(1, 1, 1)
    applyStyle(cBtn, 6)
    cBtn.MouseButton1Click:Connect(function() mainFrame.BackgroundColor3 = data.c end)
end

--- --- LÓGICA HITBOX ---
hbBtn.MouseButton1Click:Connect(function()
    hbActive = not hbActive
    hbBtn.Text = hbActive and "HITBOX: ON" or "HITBOX: OFF"
    hbBtn.BackgroundColor3 = hbActive and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(30, 30, 30)
    
    if not hbActive then
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local t = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                if t then 
                    t.Size = Vector3.new(2, 2, 1) 
                    t.Transparency = 0 
                    t.CanCollide = true 
                    t.Massless = false
                end
            end
        end
    end
end)

delToolBtn.MouseButton1Click:Connect(function()
    local t = Instance.new("Tool")
    t.Name = "Gb Deletador"
    t.RequiresHandle = false
    t.Activated:Connect(function()
        local m = LocalPlayer:GetMouse()
        if m.Target then m.Target:Destroy() end
    end)
    t.Parent = LocalPlayer.Backpack
end)

loginBtn.MouseButton1Click:Connect(function()
    if passInput.Text == "7" then loginFrame:Destroy() mainFrame.Visible = true end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.Insert then
        mainFrame.Visible = not mainFrame.Visible
    end
end)

RunService.RenderStepped:Connect(function()
    if hbActive then
        pcall(function()
            local s = tonumber(sizeBox.Text) or 10
            local tr = tonumber(transBox.Text) or 0.7
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local t = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                    if t then
                        t.Size = Vector3.new(s, s, s)
                        t.Transparency = tr
                        t.CanCollide = false 
                        t.Massless = true    
                        t.Material = Enum.Material.Neon 
                    end
                end
            end
        end)
    end
end)
