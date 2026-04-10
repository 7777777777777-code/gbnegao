-- [[ GB NEGAO PREMIMUM UI - V7 COMPLETO + DESLIZE (TWEEN) ]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService") -- Necessário para o deslize
local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("GbNegao_Premium") then playerGui.GbNegao_Premium:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GbNegao_Premium"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local toggleKey = Enum.KeyCode.Insert
local isBinding = false
local autoFarmAtivo = false

local function applyStyle(obj, radius, color)
    local corner = Instance.new("UICorner", obj)
    corner.CornerRadius = UDim.new(0, radius)
    if color then obj.BackgroundColor3 = color end
end

-- [[ FUNÇÃO DE DESLIZE (TWEEN) - NÃO TELEPORTA ]]
local function irPara(pos)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        local distancia = (hrp.Position - pos).Magnitude
        local velocidade = 45 -- Ajuste aqui a velocidade do deslize (maior = mais rápido)
        local tempo = distancia / velocidade
        
        local info = TweenInfo.new(tempo, Enum.EasingStyle.Linear)
        local tween = TweenService:Create(hrp, info, {CFrame = CFrame.new(pos)})
        
        tween:Play()
        tween.Completed:Wait()
    end
end

local function interagir()
    local vim = game:GetService("VirtualInputManager")
    vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.1)
    vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

local function equiparItem(nome)
    local tool = LocalPlayer.Backpack:FindFirstChild(nome)
    if tool then LocalPlayer.Character.Humanoid:EquipTool(tool) end
end

-- OP7DD METE FORTE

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
        combatPage.Visible = false; farmPage.Visible = false; playersPage.Visible = false; settingsPage.Visible = false
        page.Visible = true
    end)
end

createNavBtn("COMBAT", UDim2.new(0.05, 0, 0, 10), combatPage)
createNavBtn("FARM", UDim2.new(0.05, 0, 0, 60), farmPage)
createNavBtn("PLAYERS", UDim2.new(0.05, 0, 0, 110), playersPage)
createNavBtn("SETTINGS", UDim2.new(0.05, 0, 0, 160), settingsPage)

--- --- ABA PLAYERS ---
local speedActive = false
local speedVal = 0.5 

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

--- --- ABA FARM ---
local farmBtn = Instance.new("TextButton", farmPage)
farmBtn.Size = UDim2.new(1, 0, 0, 45)
farmBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
farmBtn.Text = "Auto Farm potato: OFF"
farmBtn.TextColor3 = Color3.new(1, 1, 1)
applyStyle(farmBtn, 8)

farmBtn.MouseButton1Click:Connect(function()
    autoFarmAtivo = not autoFarmAtivo
    farmBtn.Text = autoFarmAtivo and "Auto Farm: ON" or "Auto Farm: OFF"
    farmBtn.BackgroundColor3 = autoFarmAtivo and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(30, 30, 30)
end)

--- --- ABA SETTINGS ---
local fixBtn = Instance.new("TextButton", settingsPage)
fixBtn.Size = UDim2.new(1, 0, 0, 40); fixBtn.Text = "FIX FLOOR"; applyStyle(fixBtn, 8, Color3.fromRGB(30,100,30)); fixBtn.TextColor3 = Color3.new(1,1,1)
fixBtn.MouseButton1Click:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local p = Instance.new("Part", game.Workspace); p.Name = "FixFloorPart"; p.Size = Vector3.new(20, 1, 20)
        p.Position = LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(0, 3.5, 0); p.Anchored = true; p.BrickColor = BrickColor.new("Bright green"); p.Material = Enum.Material.Neon
    end
end)

local bindBtn = Instance.new("TextButton", settingsPage)
bindBtn.Size = UDim2.new(1, 0, 0, 40)
bindBtn.Position = UDim2.new(0, 0, 0, 45)
bindBtn.Text = "MENU KEY: INSERT"
bindBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
bindBtn.TextColor3 = Color3.new(1, 1, 1)
applyStyle(bindBtn, 8)

bindBtn.MouseButton1Click:Connect(function()
    isBinding = true
    bindBtn.Text = "... PRESSIONE UMA TECLA ..."
end)

local colorWheel = Instance.new("ImageLabel", settingsPage)
colorWheel.Size = UDim2.new(0, 120, 0, 120)
colorWheel.Position = UDim2.new(0.5, -60, 0, 140)
colorWheel.Image = "rbxassetid://6020299385"
colorWheel.BackgroundTransparency = 1

local colorPickerBtn = Instance.new("ImageButton", colorWheel)
colorPickerBtn.Size = UDim2.new(1, 0, 1, 0); colorPickerBtn.BackgroundTransparency = 1; colorPickerBtn.Image = ""

-- RGB WHEEL CORRIGIDA (CÁLCULO DE ÂNGULO REAL)
colorPickerBtn.MouseButton1Down:Connect(function()
    local moveConn
    moveConn = RunService.RenderStepped:Connect(function()
        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then moveConn:Disconnect() return end
        local mousePos = UserInputService:GetMouseLocation()
        local rPos = Vector2.new(mousePos.X - colorWheel.AbsolutePosition.X, mousePos.Y - (colorWheel.AbsolutePosition.Y + 36))
        local center = Vector2.new(colorWheel.AbsoluteSize.X/2, colorWheel.AbsoluteSize.Y/2)
        local angle = math.atan2(rPos.Y - center.Y, rPos.X - center.X)
        local hue = (math.deg(angle) + 180) / 360
        mainFrame.BackgroundColor3 = Color3.fromHSV(hue % 1, 0.8, 0.8)
    end)
end)

--- --- ABA COMBAT ---
local hbActive = false
local hbBtn = Instance.new("TextButton", combatPage)
hbBtn.Size = UDim2.new(1, 0, 0, 45); hbBtn.Text = "HITBOX: OFF"
hbBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30); applyStyle(hbBtn, 8); hbBtn.TextColor3 = Color3.new(1,1,1)

local sizeBox = Instance.new("TextBox", combatPage); sizeBox.Size = UDim2.new(1, 0, 0, 40); sizeBox.Position = UDim2.new(0, 0, 0, 50); sizeBox.PlaceholderText = "Tamanho"; sizeBox.Text = "10"; applyStyle(sizeBox, 6, Color3.fromRGB(20,20,20)); sizeBox.TextColor3 = Color3.new(1,1,1)
local transBox = Instance.new("TextBox", combatPage); transBox.Size = UDim2.new(1, 0, 0, 40); transBox.Position = UDim2.new(0, 0, 0, 95); transBox.PlaceholderText = "Transparência"; transBox.Text = "0.7"; applyStyle(transBox, 6, Color3.fromRGB(20,20,20)); transBox.TextColor3 = Color3.new(1,1,1)

local delBtn = Instance.new("TextButton", combatPage)
delBtn.Size = UDim2.new(1, 0, 0, 45); delBtn.Position = UDim2.new(0,0,0,145); delBtn.Text = "GERAR GEMINI PUTA"; applyStyle(delBtn, 8, Color3.fromRGB(30,30,30)); delBtn.TextColor3 = Color3.new(1,1,1)

hbBtn.MouseButton1Click:Connect(function()
    hbActive = not hbActive
    hbBtn.Text = hbActive and "HITBOX: ON" or "HITBOX: OFF"
    hbBtn.BackgroundColor3 = hbActive and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(30, 30, 30)
end)

delBtn.MouseButton1Click:Connect(function()
    local t = Instance.new("Tool", LocalPlayer.Backpack); t.Name = "GEMINI PUTA"; t.RequiresHandle = false
    t.Activated:Connect(function() local tar = LocalPlayer:GetMouse().Target if tar and tar.Name ~= "FixFloorPart" then tar:Destroy() end end)
end)

RunService.RenderStepped:Connect(function()
    if hbActive then
        pcall(function()
            local s, tr = tonumber(sizeBox.Text) or 10, tonumber(transBox.Text) or 0.7
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local t = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                    if t then t.Size = Vector3.new(s, s, s); t.Transparency = tr; t.CanCollide = false; t.Massless = true; t.Material = Enum.Material.Neon end
                end
            end
        end)
    end
end)

loginBtn.MouseButton1Click:Connect(function()
    if passInput.Text == "7" then loginFrame:Destroy() mainFrame.Visible = true end
end)

UserInputService.InputBegan:Connect(function(input)
    if not isBinding and input.KeyCode == toggleKey then mainFrame.Visible = not mainFrame.Visible
    elseif isBinding and input.UserInputType == Enum.UserInputType.Keyboard then
        toggleKey = input.KeyCode; bindBtn.Text = "MENU KEY: " .. toggleKey.Name; isBinding = false
    end
end)

--- --- LÓGICA AUTO FARM (AGORA COM DESLIZE) ---
task.spawn(function()
    while true do
        task.wait(0.5)
        if autoFarmAtivo then
            local function check() 
                return autoFarmAtivo and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") 
            end

            if not check() then continue end
            if LocalPlayer.Character:FindFirstChildOfClass("Tool") then
                LocalPlayer.Character.Humanoid:UnequipTools()
            end
            task.wait(0.5)

            -- LOCAL 1
            if not check() then continue end
            irPara(Vector3.new(-478.62, 3.86, -434.95))
            interagir()
            task.wait(1)

            -- LOCAL 2: Batata
            if not check() then continue end
            irPara(Vector3.new(-462.28, 3.86, -467.48))
            workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Vector3.new(-462.28, 1.8, -467.48))
            task.wait(0.5)
            
            local itemParaEquipar = LocalPlayer.Backpack:FindFirstChild("Potato")
            if itemParaEquipar then
                LocalPlayer.Character.Humanoid:EquipTool(itemParaEquipar)
                task.wait(1.2)
                local vim = game:GetService("VirtualInputManager")
                vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                local tempoInicial = tick()
                while tick() - tempoInicial < 3.5 do 
                    if not check() then break end
                    task.wait(0.1)
                end
                vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
            end
            task.wait(0.5)

            -- LOCAL 3
            if not check() then continue end
            irPara(Vector3.new(-462.12, 3.86, -473.57))
            interagir()
            task.wait(3)

            -- LOCAL 4: Farinha
            if not check() then continue end
            irPara(Vector3.new(-462.76, 3.86, -522.47))
            equiparItem("Flour")
            equiparItem("Farinha")
            task.wait(1)
            interagir()
            task.wait(3)

            -- LOCAL 5
            if not check() then continue end
            irPara(Vector3.new(-515.28, 3.86, -461.52))
            interagir()
            
            for i = 1, 61 do
                if not check() then break end
                task.wait(1)
            end
            
            if check() then
                interagir()
                task.wait(2)
            end
        end
    end
end)
