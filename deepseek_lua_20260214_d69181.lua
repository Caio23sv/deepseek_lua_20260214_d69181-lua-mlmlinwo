-- CARREGAMENTO DA BIBLIOTECA COM FALLBACK
local success, Library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/Caio23sv/Fc/refs/heads/main/F"))()
end)

if not success or not Library then
    -- Criar UI alternativa
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RoxyHub"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 350, 0, 500)
    MainFrame.Position = UDim2.new(0.5, -175, 0.5, -250)
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = MainFrame
    
    local TopBar = Instance.new("Frame")
    TopBar.Size = UDim2.new(1, 0, 0, 40)
    TopBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    TopBar.BorderSizePixel = 0
    TopBar.Parent = MainFrame
    
    local TopCorner = Instance.new("UICorner")
    TopCorner.CornerRadius = UDim.new(0, 8)
    TopCorner.Parent = TopBar
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 1, 0)
    Title.Text = "ROXY HUB"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.BackgroundTransparency = 1
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 20
    Title.Parent = TopBar
    
    local Container = Instance.new("ScrollingFrame")
    Container.Size = UDim2.new(1, -20, 1, -60)
    Container.Position = UDim2.new(0, 10, 0, 50)
    Container.BackgroundTransparency = 1
    Container.ScrollBarThickness = 4
    Container.ScrollBarImageColor3 = Color3.fromRGB(140, 60, 255)
    Container.CanvasSize = UDim2.new(0, 0, 0, 0)
    Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Container.Parent = MainFrame
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 8)
    UIListLayout.Parent = Container
    
    local function CreateToggle(parent, text, default, callback)
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
        ToggleFrame.BackgroundTransparency = 1
        ToggleFrame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.7, 0, 1, 0)
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(220, 220, 255)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = ToggleFrame
        
        local ToggleButton = Instance.new("Frame")
        ToggleButton.Size = UDim2.new(0, 50, 0, 25)
        ToggleButton.Position = UDim2.new(0.7, 0, 0.5, -12.5)
        ToggleButton.BackgroundColor3 = default and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(100, 100, 100)
        ToggleButton.BorderSizePixel = 0
        ToggleButton.Parent = ToggleFrame
        
        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim.new(1, 0)
        ToggleCorner.Parent = ToggleButton
        
        local ToggleCircle = Instance.new("Frame")
        ToggleCircle.Size = UDim2.new(0, 21, 0, 21)
        ToggleCircle.Position = default and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5)
        ToggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ToggleCircle.BorderSizePixel = 0
        ToggleCircle.Parent = ToggleButton
        
        local CircleCorner = Instance.new("UICorner")
        CircleCorner.CornerRadius = UDim.new(1, 0)
        CircleCorner.Parent = ToggleCircle
        
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 1, 0)
        Button.BackgroundTransparency = 1
        Button.Text = ""
        Button.Parent = ToggleFrame
        
        local state = default
        callback(state)
        
        Button.MouseButton1Click:Connect(function()
            state = not state
            ToggleButton.BackgroundColor3 = state and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(100, 100, 100)
            ToggleCircle.Position = state and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5)
            callback(state)
        end)
        
        return ToggleFrame
    end
    
    local function CreateSlider(parent, name, min, max, default, callback)
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Size = UDim2.new(1, 0, 0, 50)
        SliderFrame.BackgroundTransparency = 1
        SliderFrame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, 0, 0, 25)
        Label.Text = name .. ": " .. default
        Label.TextColor3 = Color3.fromRGB(220, 220, 255)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = SliderFrame
        
        local SliderBg = Instance.new("Frame")
        SliderBg.Size = UDim2.new(1, 0, 0, 10)
        SliderBg.Position = UDim2.new(0, 0, 0, 30)
        SliderBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        SliderBg.BorderSizePixel = 0
        SliderBg.Parent = SliderFrame
        
        local SliderBgCorner = Instance.new("UICorner")
        SliderBgCorner.CornerRadius = UDim.new(1, 0)
        SliderBgCorner.Parent = SliderBg
        
        local SliderFill = Instance.new("Frame")
        SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        SliderFill.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        SliderFill.BorderSizePixel = 0
        SliderFill.Parent = SliderBg
        
        local SliderFillCorner = Instance.new("UICorner")
        SliderFillCorner.CornerRadius = UDim.new(1, 0)
        SliderFillCorner.Parent = SliderFill
        
        local SliderButton = Instance.new("TextButton")
        SliderButton.Size = UDim2.new(1, 0, 1, 0)
        SliderButton.BackgroundTransparency = 1
        SliderButton.Text = ""
        SliderButton.Parent = SliderBg
        
        local value = default
        callback(value)
        
        SliderButton.MouseButton1Down:Connect(function()
            local connection
            connection = game:GetService("RunService").Heartbeat:Connect(function()
                local mousePos = game:GetService("UserInputService"):GetMouseLocation()
                local absPos = SliderBg.AbsolutePosition
                local absSize = SliderBg.AbsoluteSize.X
                local relativePos = math.clamp((mousePos.X - absPos.X) / absSize, 0, 1)
                value = math.floor(min + (max - min) * relativePos)
                SliderFill.Size = UDim2.new(relativePos, 0, 1, 0)
                Label.Text = name .. ": " .. value
                callback(value)
            end)
            
            SliderButton.MouseButton1Up:Connect(function()
                connection:Disconnect()
            end)
            
            SliderButton.MouseLeave:Connect(function()
                connection:Disconnect()
            end)
        end)
    end
    
    local function CreateButton(parent, text, callback)
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 0, 40)
        Button.Text = text
        Button.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.Font = Enum.Font.GothamBold
        Button.TextSize = 16
        Button.BorderSizePixel = 0
        Button.Parent = parent
        
        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 6)
        ButtonCorner.Parent = Button
        
        Button.MouseButton1Click:Connect(callback)
        
        Button.MouseEnter:Connect(function()
            Button.BackgroundColor3 = Color3.fromRGB(170, 90, 255)
        end)
        
        Button.MouseLeave:Connect(function()
            Button.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        end)
    end
    
    local function CreateLabel(parent, text)
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, 0, 0, 30)
        Label.Text = "━━━━━━ " .. text .. " ━━━━━━"
        Label.TextColor3 = Color3.fromRGB(255, 200, 0)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.GothamBold
        Label.TextSize = 16
        Label.TextStrokeTransparency = 0.8
        Label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        Label.Parent = parent
    end
    
    Library = {
        CreateWindow = function(name)
            Title.Text = name .. " HUB"
            local JanelaFallback = {}
            
            function JanelaFallback:CreateLabel(text)
                CreateLabel(Container, text)
            end
            
            function JanelaFallback:CreateToggle(text, default, callback)
                CreateToggle(Container, text, default, callback)
            end
            
            function JanelaFallback:CreateSlider(name, min, max, default, callback)
                CreateSlider(Container, name, min, max, default, callback)
            end
            
            function JanelaFallback:CreateButton(name, callback)
                CreateButton(Container, name, callback)
            end
            
            return JanelaFallback
        end
    }
end

-- BIBLIOTECA CARREGADA, INICIANDO SCRIPT
local Janela = Library:CreateWindow("Roxy")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Variáveis existentes renomeadas conforme necessário
local speedHackActive = false
local noclipActive = false
local flightModeActive = false
local espActive = false
local healthBarActive = false
local flingActive = false
local antiFlingActive = false
local xrayActive = false
local masterSpeed = 16
local autoInteractActive = false
local vehicleFlyActive = false

local infiniteJumpActive = false
local jumpPowerValue = 50
local jumpHeightValue = 7.2

local invisibleActive = false
local invisModule = nil

local FlyTrack, FlyLV, FlyAV, FlyAtt
local flyConnections = {}

local MAX_JUMP_POWER = 150

local originalTransparencies = {}
local xrayConnection
local antiFlingConnection
local autoInteractConnection
local jumpConnection

local promptsInteragidos = {}
local COOLDOWN_INTERACAO = 0.3
local DISTANCIA_MAXIMA = 100
local FORCAR_DISTANCIA = true

-- Touch Fling (Aggressive Fling)
local touchFlingActive = false
local touchFlingThread = nil

-- Silent Aim (novo aimbot baseado em FOV)
local silentAimActive = false
local silentAimConnection = nil
local aimFOV = 90 -- campo de visão em graus (padrão)
local AIM_PART = "Head"
local AIM_MAX_DISTANCE = 400
local AIM_STRENGTH = 0.6 -- força fixa do aim

-- Fove (campo de visão visual) - agora separado, mas podemos reutilizar a lógica antiga? O usuário não pediu fove nos novos nomes. Vou remover.
-- Na verdade, ele pediu "Aim Field of View (Slider)" que é para o aimbot, não para o FOV da câmera.
-- Portanto, removo o sistema FOVE anterior.

-- Função para atualizar o FOV do aimbot (apenas para exibição)
local function UpdateAimFOV(valor)
    aimFOV = valor
    print("[Silent Aim] FOV ajustado: " .. aimFOV .. "°")
end

-- Silent Aim baseado em ângulo (FOV)
local function StartSilentAim()
    silentAimConnection = RunService.RenderStepped:Connect(function()
        if not silentAimActive then return end
        
        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myHRP = myChar:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        
        local camCF = Camera.CFrame
        local camPos = camCF.Position
        local camLook = camCF.LookVector
        
        local bestTarget = nil
        local bestAngle = math.huge -- menor ângulo (mais próximo do centro)
        
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local targetPart = plr.Character:FindFirstChild(AIM_PART)
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                local humanoid = plr.Character:FindFirstChildOfClass("Humanoid")
                if targetPart and hrp and humanoid and humanoid.Health > 0 then
                    -- Verificar distância
                    local dist = (hrp.Position - myHRP.Position).Magnitude
                    if dist <= AIM_MAX_DISTANCE then
                        -- Calcular ângulo entre a direção da câmera e a direção para o alvo
                        local dirToTarget = (targetPart.Position - camPos).Unit
                        local dot = camLook:Dot(dirToTarget)
                        local angle = math.acos(math.clamp(dot, -1, 1)) * (180 / math.pi) -- em graus
                        
                        if angle <= aimFOV then
                            if angle < bestAngle then
                                bestAngle = angle
                                bestTarget = targetPart
                            end
                        end
                    end
                end
            end
        end
        
        if bestTarget then
            -- Aplicar aim (suave)
            local desiredDir = (bestTarget.Position - camPos).Unit
            -- Força fixa, sem lerp muito agressivo
            local newDir = camLook:Lerp(desiredDir, AIM_STRENGTH)
            Camera.CFrame = CFrame.new(camPos, camPos + newDir)
        end
    end)
    print("[Silent Aim] Ativado - FOV: " .. aimFOV .. "°")
end

local function StopSilentAim()
    if silentAimConnection then
        silentAimConnection:Disconnect()
        silentAimConnection = nil
    end
    print("[Silent Aim] Desativado")
end

-- Invisibility (Ghost Mode) - igual ao anterior
local function InitializeInvisibility()
    print("[Ghost] Iniciando...")
    local player = LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local invisOn = false
    local charAddedConnection
    local currentSeat = nil
    local invis_transparency = 0.75
    local voidLevelYThreshold = -50
    
    local function setCharacterTransparency(transparency)
        pcall(function()
            local character = player.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.Transparency = transparency
                    end
                end
            end
        end)
    end
    
    local function ForceCleanup()
        pcall(function()
            if currentSeat and currentSeat.Parent then
                currentSeat:Destroy()
            end
            currentSeat = nil
            for _, obj in pairs(workspace:GetChildren()) do
                if obj.Name == "CAI_InvisChair" then
                    obj:Destroy()
                end
            end
            setCharacterTransparency(0)
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.Sit = false
                    humanoid:ChangeState(Enum.HumanoidStateType.Running)
                end
            end
        end)
    end
    
    local function EnableInvis()
        if invisOn then return end
        invisOn = true
        ForceCleanup()
        local character = player.Character
        if not character then return end
        local hrp = character:FindFirstChild("HumanoidRootPart")
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not hrp or not humanoid then return end
        local savedPos = hrp.CFrame
        setCharacterTransparency(invis_transparency)
        task.wait(0.05)
        local camera = workspace.CurrentCamera
        local oldCameraType = camera.CameraType
        local oldCameraCFrame = camera.CFrame
        camera.CameraType = Enum.CameraType.Scriptable
        camera.CFrame = oldCameraCFrame
        local underMapPos = Vector3.new(hrp.Position.X, -30, hrp.Position.Z)
        character:MoveTo(underMapPos)
        task.wait(0.12)
        if hrp.Position.Y < voidLevelYThreshold then
            hrp.CFrame = savedPos
            invisOn = false
            setCharacterTransparency(0)
            camera.CameraType = oldCameraType
            return
        end
        local Seat = Instance.new("Seat")
        Seat.Name = "CAI_InvisChair"
        Seat.Size = Vector3.new(2, 0.2, 2)
        Seat.Transparency = 1
        Seat.CanCollide = false
        Seat.Anchored = false
        Seat.Parent = workspace
        Seat.CFrame = hrp.CFrame
        currentSeat = Seat
        local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
        if not torso then
            ForceCleanup()
            invisOn = false
            camera.CameraType = oldCameraType
            return
        end
        local Weld = Instance.new("Weld")
        Weld.Part0 = Seat
        Weld.Part1 = torso
        Weld.Parent = Seat
        task.wait(0.05)
        Seat.CFrame = savedPos
        task.wait(0.03)
        humanoid:ChangeState(Enum.HumanoidStateType.Seated)
        camera.CameraType = oldCameraType
        print("[Ghost] Ativado")
    end
    
    local function DisableInvis()
        if not invisOn then return end
        invisOn = false
        ForceCleanup()
        print("[Ghost] Desativado")
    end
    
    charAddedConnection = player.CharacterAdded:Connect(function(newChar)
        char = newChar
        invisOn = false
        ForceCleanup()
    end)
    
    return {
        Enable = EnableInvis,
        Disable = DisableInvis,
        IsActive = function() return invisOn end
    }
end

-- Funções auxiliares (mantidas)
local function GetVehicle()
    local char = LocalPlayer.Character
    if not char then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end
    local seat = hum.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        return seat.Parent
    end
    return nil
end

local function ClearAllESP()
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local h = p.Character:FindFirstChild("ESPHighlight")
            if h then h:Destroy() end
            if p.Character:FindFirstChild("Head") and p.Character.Head:FindFirstChild("VidaBBG") then
                p.Character.Head.VidaBBG:Destroy()
            end
        end
    end
end

local function applyXRay(part)
    if not part:IsA("BasePart") or part:IsA("Terrain") then return end
    if part.Name == "Baseplate" or part.Name == "Base" then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character and part:IsDescendantOf(player.Character) then return end
    end
    if not originalTransparencies[part] then
        originalTransparencies[part] = part.Transparency
    end
    part.Transparency = 0.7
end

local function UpdateJumpPower()
    local calculatedPower = 50
    if masterSpeed > 16 and masterSpeed <= 100 then
        local progresso = (masterSpeed - 16) / (100 - 16)
        calculatedPower = 50 + (progresso * 50)
    elseif masterSpeed > 100 then
        local extra = (masterSpeed - 100) * 0.1
        calculatedPower = 100 + extra
        if calculatedPower > MAX_JUMP_POWER then
            calculatedPower = MAX_JUMP_POWER
        end
    end
    jumpPowerValue = calculatedPower
    jumpHeightValue = calculatedPower / 7.142857
    if infiniteJumpActive and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            if hum:FindFirstChild("JumpPower") then
                hum.JumpPower = jumpPowerValue
            elseif hum:FindFirstChild("JumpHeight") then
                hum.JumpHeight = jumpHeightValue
            end
        end
    end
    return jumpPowerValue
end

local function StartInfiniteJump()
    if jumpConnection then jumpConnection:Disconnect() end
    jumpConnection = UIS.JumpRequest:Connect(function()
        if infiniteJumpActive and LocalPlayer.Character then
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        end
    end)
    UpdateJumpPower()
    print("[Infinite Jump] Ativado - Potência: " .. jumpPowerValue)
end

local function StopInfiniteJump()
    if jumpConnection then jumpConnection:Disconnect(); jumpConnection = nil end
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            if hum:FindFirstChild("JumpPower") then hum.JumpPower = 50
            elseif hum:FindFirstChild("JumpHeight") then hum.JumpHeight = 7.2 end
        end
    end
    print("[Infinite Jump] Desativado")
end

local function StartFly()
    for _, conn in pairs(flyConnections) do if conn then conn:Disconnect() end end
    flyConnections = {}
    flyConnections.main = RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end
        if flightModeActive then
            hum.PlatformStand = true
            if not hrp:FindFirstChild("FlyLV") then
                FlyAtt = Instance.new("Attachment", hrp); FlyAtt.Name = "FlyAtt"
                FlyLV = Instance.new("LinearVelocity", hrp); FlyLV.Name = "FlyLV"; FlyLV.Attachment0 = FlyAtt; FlyLV.MaxForce = math.huge
                FlyAV = Instance.new("AngularVelocity", hrp); FlyAV.Name = "FlyAV"; FlyAV.Attachment0 = FlyAtt; FlyAV.MaxTorque = math.huge
            end
            local move = hum.MoveDirection
            local cam = workspace.CurrentCamera
            if move.Magnitude > 0 then
                local moveVec = move
                if math.abs(cam.CFrame.LookVector.Y) > 0.1 then
                    moveVec = (move + Vector3.new(0, cam.CFrame.LookVector.Y * 1.5, 0)).Unit
                end
                FlyLV.VectorVelocity = moveVec * masterSpeed
            else
                FlyLV.VectorVelocity = Vector3.zero
            end
            FlyAV.AngularVelocity = Vector3.zero
            hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
        else
            hum.PlatformStand = false
            if hrp:FindFirstChild("FlyLV") then
                hrp.FlyLV:Destroy(); hrp.FlyAV:Destroy(); hrp.FlyAtt:Destroy()
                FlyLV, FlyAV, FlyAtt = nil, nil, nil
            end
        end
    end)
    print("[Flight Mode] Ativado")
end

local function StopFly()
    for _, conn in pairs(flyConnections) do if conn then conn:Disconnect() end end
    flyConnections = {}
    local char = LocalPlayer.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hrp and hrp:FindFirstChild("FlyLV") then
            hrp.FlyLV:Destroy(); hrp.FlyAV:Destroy(); hrp.FlyAtt:Destroy()
        end
        if hum then hum.PlatformStand = false end
    end
    FlyTrack, FlyLV, FlyAV, FlyAtt = nil, nil, nil, nil
    print("[Flight Mode] Desativado")
end

local function StartTouchFling()
    if touchFlingThread then touchFlingActive = false; task.wait(0.1) end
    touchFlingActive = true
    touchFlingThread = coroutine.create(function()
        local lp = LocalPlayer
        while touchFlingActive do
            RunService.Heartbeat:Wait()
            local c = lp.Character
            local hrp = c and c:FindFirstChild("HumanoidRootPart")
            if hrp then
                local jogadorProximo = false
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= lp and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        if (hrp.Position - player.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                            jogadorProximo = true; break
                        end
                    end
                end
                if jogadorProximo then
                    local vel = hrp.Velocity
                    hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
                    RunService.RenderStepped:Wait()
                    hrp.Velocity = vel
                    RunService.Stepped:Wait()
                    hrp.Velocity = vel + Vector3.new(0, (math.random()*2-1)*0.1, 0)
                end
            end
        end
    end)
    coroutine.resume(touchFlingThread)
    print("[Aggressive Fling] Ativado")
end

local function StopTouchFling()
    touchFlingActive = false
    touchFlingThread = nil
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.zero
    end
    print("[Aggressive Fling] Desativado")
end

-- UI CONSTRUCTION (NOVOS NOMES E CATEGORIAS)
Janela:CreateLabel("MOVEMENT")

Janela:CreateSlider("Master Speed Control", 16, 1000, 16, function(v)
    masterSpeed = v
    if infiniteJumpActive then UpdateJumpPower() end
end)

Janela:CreateToggle("Speed Hack", false, function(state)
    speedHackActive = state
    print("[Speed Hack] " .. (state and "Ativado: "..masterSpeed or "Desativado"))
end)

Janela:CreateToggle("Infinite Jump", false, function(state)
    infiniteJumpActive = state
    if state then StartInfiniteJump() else StopInfiniteJump() end
end)

Janela:CreateToggle("Flight Mode", false, function(state)
    flightModeActive = state
    if state then StartFly() else StopFly() end
end)

Janela:CreateToggle("Vehicle Fly", false, function(state)
    vehicleFlyActive = state
    if not state then
        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                if root:FindFirstChild("StableBV") then root.StableBV:Destroy() end
                if root:FindFirstChild("StableBG") then root.StableBG:Destroy() end
            end
            local vehicle = GetVehicle()
            if vehicle then
                for _, part in pairs(vehicle:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if part:FindFirstChild("StableBV") then part.StableBV:Destroy() end
                        if part:FindFirstChild("StableBG") then part.StableBG:Destroy() end
                    end
                end
            end
        end
    end
end)

Janela:CreateToggle("Aggressive Fling", false, function(state)
    flingActive = state
    if state then StartTouchFling() else StopTouchFling() end
end)

Janela:CreateLabel("COMBAT")

Janela:CreateToggle("Silent Aim", false, function(state)
    silentAimActive = state
    if state then StartSilentAim() else StopSilentAim() end
end)

Janela:CreateSlider("Aim Field of View", 20, 180, 90, function(v)
    aimFOV = v
    UpdateAimFOV(v)
end)

Janela:CreateToggle("Ghost Mode / Invisible", false, function(state)
    invisibleActive = state
    if state then
        if invisModule then invisModule.Disable() end
        invisModule = InitializeInvisibility()
        invisModule.Enable()
    else
        if invisModule then invisModule.Disable() end
    end
end)

Janela:CreateToggle("Anti-Fling Security", false, function(state)
    antiFlingActive = state
    if state then
        antiFlingConnection = RunService.Stepped:Connect(function()
            if not antiFlingActive or not LocalPlayer.Character then return end
            for _, p in pairs(LocalPlayer.Character:GetChildren()) do
                if p:IsA("BasePart") and (p.Velocity.Magnitude > 70 or p.RotVelocity.Magnitude > 70) then
                    p.Velocity, p.RotVelocity = Vector3.zero, Vector3.zero
                end
            end
        end)
    elseif antiFlingConnection then antiFlingConnection:Disconnect() end
end)

Janela:CreateLabel("VISUALS")

Janela:CreateToggle("Player Boxes (ESP)", false, function(state)
    espActive = state
    if not state then ClearAllESP() end
end)

Janela:CreateToggle("Health Bar Overlays", false, function(state)
    healthBarActive = state
    if not state then ClearAllESP() end
end)

Janela:CreateToggle("X-Ray Vision", false, function(state)
    xrayActive = state
    if state then
        for _, obj in pairs(Workspace:GetDescendants()) do applyXRay(obj) end
        xrayConnection = Workspace.DescendantAdded:Connect(function(desc)
            task.wait(0.1)
            if xrayActive then applyXRay(desc) end
        end)
    else
        if xrayConnection then xrayConnection:Disconnect() end
        for part, orig in pairs(originalTransparencies) do
            pcall(function() if part and part.Parent then part.Transparency = orig end end)
        end
        originalTransparencies = {}
    end
end)

Janela:CreateToggle("Wall Pass (Noclip)", false, function(state)
    noclipActive = state
    if not state and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = true end
        end
    end
end)

Janela:CreateLabel("UTILITY / FARM")

Janela:CreateToggle("Auto Interact", false, function(state)
    autoInteractActive = state
    if state then
        if autoInteractConnection then autoInteractConnection:Disconnect() end
        promptsInteragidos = {}
        local function findPrompts()
            local char = LocalPlayer.Character
            if not char then return {} end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return {} end
            local prompts = {}
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("ProximityPrompt") and obj.Enabled then
                    local parent = obj.Parent
                    if parent and parent:IsA("BasePart") then
                        local dist = (hrp.Position - parent.Position).Magnitude
                        if dist <= DISTANCIA_MAXIMA then
                            table.insert(prompts, {prompt = obj, distancia = dist})
                        end
                    end
                end
            end
            table.sort(prompts, function(a,b) return a.distancia < b.distancia end)
            return prompts
        end
        autoInteractConnection = RunService.Heartbeat:Connect(function()
            if not autoInteractActive then return end
            local now = tick()
            local prompts = findPrompts()
            for _, info in ipairs(prompts) do
                local prompt = info.prompt
                local last = promptsInteragidos[prompt] or 0
                if now - last >= COOLDOWN_INTERACAO then
                    pcall(function()
                        if FORCAR_DISTANCIA then
                            local orig = prompt.MaxActivationDistance
                            prompt.MaxActivationDistance = DISTANCIA_MAXIMA
                            task.wait(0.01)
                            fireproximityprompt(prompt)
                            task.wait(0.01)
                            prompt.MaxActivationDistance = orig
                        else
                            fireproximityprompt(prompt)
                        end
                        promptsInteragidos[prompt] = now
                    end)
                    task.wait(0.05)
                end
            end
        end)
        print("[Auto Interact] Ativado")
    else
        if autoInteractConnection then autoInteractConnection:Disconnect(); autoInteractConnection = nil end
        promptsInteragidos = {}
        print("[Auto Interact] Desativado")
    end
end)

Janela:CreateButton("Limpar Lag", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
        if v:IsA("Decal") then v:Destroy() end
    end
    print("[Utility] Limpeza de lag concluída")
end)

-- LOOP PRINCIPAL (VELOCIDADE, NOCLIP, ESP, VEHICLE FLY)
RunService.RenderStepped:Connect(function()
    if vehicleFlyActive then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local vehicle = GetVehicle()
        if vehicle and hum and hum.SeatPart then
            local seat = hum.SeatPart
            local target = vehicle.PrimaryPart or seat
            if not target or not target:IsA("BasePart") then target = seat end
            local cam = workspace.CurrentCamera
            local bv = target:FindFirstChild("StableBV") or Instance.new("BodyVelocity")
            if not bv.Parent then bv.Name = "StableBV"; bv.Parent = target; bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge) end
            local bg = target:FindFirstChild("StableBG") or Instance.new("BodyGyro")
            if not bg.Parent then bg.Name = "StableBG"; bg.Parent = target; bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge); bg.P = 9e4; bg.D = 500 end
            local look = cam.CFrame.LookVector
            bg.CFrame = CFrame.new(target.Position, target.Position + Vector3.new(look.X, 0, look.Z))
            if hum.MoveDirection.Magnitude > 0 then
                bv.Velocity = cam.CFrame.LookVector * masterSpeed
            else
                bv.Velocity = Vector3.zero
            end
            for _, part in pairs(vehicle:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true; part.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5) end
            end
            hum.Sit = true
        elseif not vehicle and vehicleFlyActive then
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root and hum then
                local cam = workspace.CurrentCamera
                local bv = root:FindFirstChild("StableBV") or Instance.new("BodyVelocity")
                if not bv.Parent then bv.Name = "StableBV"; bv.Parent = root; bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge) end
                local bg = root:FindFirstChild("StableBG") or Instance.new("BodyGyro")
                if not bg.Parent then bg.Name = "StableBG"; bg.Parent = root; bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge); bg.P = 9e4 end
                local look = cam.CFrame.LookVector
                bg.CFrame = CFrame.new(root.Position, root.Position + Vector3.new(look.X, 0, look.Z))
                if hum.MoveDirection.Magnitude > 0 then
                    bv.Velocity = cam.CFrame.LookVector * masterSpeed
                else
                    bv.Velocity = Vector3.zero
                end
                root.CanCollide = true
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if speedHackActive and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hrp and hum then
            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                hrp.Velocity = Vector3.new(moveDir.X * masterSpeed, hrp.Velocity.Y, moveDir.Z * masterSpeed)
                hrp.CFrame = hrp.CFrame + (moveDir * (masterSpeed / 100))
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if noclipActive and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if espActive or healthBarActive then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                if espActive and not p.Character:FindFirstChild("ESPHighlight") then
                    local h = Instance.new("Highlight", p.Character)
                    h.Name = "ESPHighlight"
                    h.FillColor = Color3.fromRGB(140, 60, 255)
                end
                if healthBarActive and p.Character:FindFirstChild("Head") then
                    local head = p.Character.Head
                    local bbg = head:FindFirstChild("VidaBBG") or Instance.new("BillboardGui", head)
                    if bbg.Name ~= "VidaBBG" then
                        bbg.Name = "VidaBBG"
                        bbg.AlwaysOnTop = true
                        bbg.Size = UDim2.new(0, 50, 0, 20)
                        bbg.StudsOffset = Vector3.new(0, 3, 0)
                        local t = Instance.new("TextLabel", bbg)
                        t.Name = "Label"
                        t.BackgroundTransparency = 1
                        t.Size = UDim2.new(1,0,1,0)
                        t.Font = Enum.Font.GothamBold
                        t.TextSize = 10
                    end
                    local hum = p.Character:FindFirstChild("Humanoid")
                    if hum then
                        bbg.Label.Text = math.floor(hum.Health) .. "%"
                        bbg.Label.TextColor3 = hum.Health > 50 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
                    end
                end
            end
        end
    end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    local hum = char:WaitForChild("Humanoid")
    if infiniteJumpActive then
        if hum:FindFirstChild("JumpPower") then hum.JumpPower = jumpPowerValue
        elseif hum:FindFirstChild("JumpHeight") then hum.JumpHeight = jumpHeightValue end
    end
    if flingActive and not touchFlingActive then task.wait(1); StartTouchFling() end
    print("[Sistemas] Reinicializados")
end)

Janela:CreateLabel("Roxy")