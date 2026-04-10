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

local toggleKey = Enum.KeyCode.Insert
local isBinding = false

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
local combatPage = Instance.new("Frame", container); combatPage.Size = UDim2.new(1, 0, 1, 0); combatPage.BackgroundTransparency = 1
local farmPage = Instance.new("Frame", container); farmPage.Size = UDim2.new(1, 0, 1, 0); farmPage.BackgroundTransparency = 1; farmPage.Visible = false
local visualsPage = Instance.new("Frame", container); visualsPage.Size = UDim2.new(1, 0, 1, 0); visualsPage.BackgroundTransparency = 1; visualsPage.Visible = false
local playersPage = Instance.new("Frame", container); playersPage.Size = UDim2.new(1, 0, 1, 0); playersPage.BackgroundTransparency = 1; playersPage.Visible = false
local settingsPage = Instance.new("Frame", container); settingsPage.Size = UDim2.new(1, 0, 1, 0); settingsPage.BackgroundTransparency = 1; settingsPage.Visible = false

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
        combatPage.Visible = false; farmPage.Visible = false; visualsPage.Visible = false; playersPage.Visible = false; settingsPage.Visible = false
        page.Visible = true
    end)
end

createNavBtn("COMBAT", UDim2.new(0.05, 0, 0, 10), combatPage)
createNavBtn("FARM", UDim2.new(0.05, 0, 0, 60), farmPage)
createNavBtn("VISUALS", UDim2.new(0.05, 0, 0, 110), visualsPage)
createNavBtn("PLAYERS", UDim2.new(0.05, 0, 0, 160), playersPage)
createNavBtn("SETTINGS", UDim2.new(0.05, 0, 0, 210), settingsPage)

--- --- ABA PLAYERS (SPEED SOUTH BRONX) ---
local speedActive = false
local speedVal = 0.5 -- Multiplicador seguro

local speedBtn = Instance.new("TextButton", playersPage)
speedBtn.Size = UDim2.new(1, 0, 0, 45)
speedBtn.Text = "SPEED: OFF"
speedBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
speedBtn.TextColor3 = Color3.new(1, 1, 1)
applyStyle(speedBtn, 8)

speedBtn.MouseButton1Click:Connect(function()
    speedActive = not speedActive
    speedBtn.Text = speedActive and "SPEED: ON" or "SPEED: OFF"
    speedBtn.BackgroundColor3 = speedActive and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(30, 30, 30)
end)

RunService.Heartbeat:Connect(function()
    if speedActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum and hum.MoveDirection.Magnitude > 0 then
            LocalPlayer.Character:TranslateBy(hum.MoveDirection * speedVal)
        end
    end
end)

--- --- ABA SETTINGS (RODA DE CORES & KEYBIND) ---
local bindBtn = Instance.new("TextButton", settingsPage)
bindBtn.Size = UDim2.new(1, 0, 0, 40)
bindBtn.Text = "MENU KEY: INSERT"
bindBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
bindBtn.TextColor3 = Color3.new(1, 1, 1)
applyStyle(bindBtn, 8)

bindBtn.MouseButton1Click:Connect(function()
    isBinding = true
    bindBtn.Text = "... PRESSIONE UMA TECLA ..."
end)

UserInputService.InputBegan:Connect(function(input)
    if isBinding and input.UserInputType == Enum.UserInputType.Keyboard then
        toggleKey = input.KeyCode
        bindBtn.Text = "MENU KEY: " .. toggleKey.Name
        isBinding = false
    elseif not isBinding and input.KeyCode == toggleKey then
        mainFrame.Visible = not mainFrame.Visible
    end
end)

local colorWheel = Instance.new("ImageLabel", settingsPage)
colorWheel.Size = UDim2.new(0, 150, 0, 150)
colorWheel.Position = UDim2.new(0.5, -75, 0, 60)
colorWheel.Image = "rbxassetid://6020299385" -- Roda de cores assets
colorWheel.BackgroundTransparency = 1

local colorPickerBtn = Instance.new("TextButton", colorWheel)
colorPickerBtn.Size = UDim2.new(1, 0, 1, 0)
colorPickerBtn.BackgroundTransparency = 1
colorPickerBtn.Text = ""

colorPickerBtn.MouseButton1Click:Connect(function()
    local mousePos = UserInputService:GetMouseLocation() - colorWheel.AbsolutePosition
    local x, y = mousePos.X / colorWheel.AbsoluteSize.X, mousePos.Y / colorWheel.AbsoluteSize.Y
    mainFrame.BackgroundColor3 = Color3.fromHSV(x, 1, 1)
end)

--- --- LÓGICA HITBOX (ORIGINAL) ---
local hbActive = false
local hbBtn = Instance.new("TextButton", combatPage)
hbBtn.Size = UDim2.new(1, 0, 0, 45)
hbBtn.Text = "HITBOX: OFF"
hbBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30); applyStyle(hbBtn, 8)

local sizeBox = Instance.new("TextBox", combatPage); sizeBox.Size = UDim2.new(1, 0, 0, 40); sizeBox.Position = UDim2.new(0, 0, 0, 55); sizeBox.PlaceholderText = "Tamanho"; sizeBox.Text = "10"; sizeBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20); applyStyle(sizeBox, 6); sizeBox.TextColor3 = Color3.new(1,1,1)
local transBox = Instance.new("TextBox", combatPage); transBox.Size = UDim2.new(1, 0, 0, 40); transBox.Position = UDim2.new(0, 0, 0, 105); transBox.PlaceholderText = "Transparência"; transBox.Text = "0.7"; transBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20); applyStyle(transBox, 6); transBox.TextColor3 = Color3.new(1,1,1)

hbBtn.MouseButton1Click:Connect(function()
    hbActive = not hbActive
    hbBtn.Text = hbActive and "HITBOX: ON" or "HITBOX: OFF"
    hbBtn.BackgroundColor3 = hbActive and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(30, 30, 30)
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
                        t.Size = Vector3.new(s, s, s); t.Transparency = tr; t.CanCollide = false; t.Massless = true; t.Material = Enum.Material.Neon
                    end
                end
            end
        end)
    end
end)

loginBtn.MouseButton1Click:Connect(function()
    if passInput.Text == "7" then loginFrame:Destroy() mainFrame.Visible = true end
end)
