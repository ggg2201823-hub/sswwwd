-- ======================================================================
-- R_0BYX HACKER
-- ======================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Безопасно ждем прогрузки персонажа и интерфейса
repeat task.wait() until LocalPlayer.Character and LocalPlayer:FindFirstChild("PlayerGui")

local character = LocalPlayer.Character
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

local State = {
    NoClip = false,
    Fly = false,
    FlySpeed = 50,
    WalkSpeed = 16,
    HighJump = false,
    HighJumpPower = 100,
    InfJump = false,
    Spinbot = false,
    SpinSpeed = 50,
    ESP_Body = false,
    AntiVoid = false
}

local CarFlyState = {
    Active = false,
    Speed = 80
}

local CarSpeedState = {
    Active = false,
    Multiplier = 2
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "R0byxGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 260, 0, 780)
MainFrame.Position = UDim2.new(0.05, 0, 0.15, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(0.6, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
Title.Text = "   R_0BYX HACKER"
Title.TextColor3 = Color3.fromRGB(255, 105, 180)
Title.TextXAlignment = Enum.TextXAlignment.Left

local MinimizeBtn = Instance.new("TextButton", MainFrame)
MinimizeBtn.Size = UDim2.new(0.2, 0, 0, 30)
MinimizeBtn.Position = UDim2.new(0.6, 0, 0, 0)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Size = UDim2.new(0.2, 0, 0, 30)
CloseBtn.Position = UDim2.new(0.8, 0, 0, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)

local Scroll = Instance.new("ScrollingFrame", MainFrame)
Scroll.Size = UDim2.new(1, 0, 1, -30)
Scroll.Position = UDim2.new(0, 0, 0, 30)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0, 0, 0, 2050)
Scroll.ScrollBarThickness = 4

local isMinimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    Scroll.Visible = not isMinimized
    MainFrame.Size = isMinimized and UDim2.new(0, 260, 0, 30) or UDim2.new(0, 260, 0, 780)
    MinimizeBtn.Text = isMinimized and "+" or "-"
end)

local UIList = Instance.new("UIListLayout", Scroll)
UIList.Padding = UDim.new(0, 4)
UIList.SortOrder = Enum.SortOrder.LayoutOrder

local function CreateButton(text, callback)
    local btn = Instance.new("TextButton", Scroll)
    btn.Size = UDim2.new(1, -10, 0, 26)
    btn.Position = UDim2.new(0, 5, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.MouseButton1Click:Connect(function() callback(btn) end)
    return btn
end

local function CreateInput(placeholder, callback)
    local box = Instance.new("TextBox", Scroll)
    box.Size = UDim2.new(1, -10, 0, 26)
    box.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = placeholder
    box.Text = ""
    box.FocusLost:Connect(function(enterPressed)
        if enterPressed and box.Text ~= "" then callback(box.Text) end
    end)
    return box
end

local function CreateHeader(text)
    local lbl = Instance.new("TextLabel", Scroll)
    lbl.Size = UDim2.new(1, -10, 0, 20)
    lbl.BackgroundTransparency = 1
    lbl.Text = "--- " .. text .. " ---"
    lbl.TextColor3 = Color3.fromRGB(255, 182, 193)
    lbl.TextSize = 12
end

pcall(function()
    ScreenGui.Parent = playerGui
end)

-- 1. MOVEMENT
CreateHeader("MOVEMENT")

RunService.Stepped:Connect(function()
    if State.NoClip and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

CreateButton("NoClip: OFF", function(btn)
    State.NoClip = not State.NoClip
    btn.Text = "NoClip: " .. (State.NoClip and "ON" or "OFF")
    btn.BackgroundColor3 = State.NoClip and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
end)

RunService.Heartbeat:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = State.WalkSpeed
    end
end)

CreateInput("WalkSpeed", function(val)
    local num = tonumber(val)
    if num then State.WalkSpeed = num end
end)

UserInputService.JumpRequest:Connect(function()
    if State.HighJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        hrp.Velocity = Vector3.new(hrp.Velocity.X, State.HighJumpPower, hrp.Velocity.Z)
    elseif State.InfJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

CreateButton("High Jump: OFF", function(btn)
    State.HighJump = not State.HighJump
    btn.Text = "High Jump: " .. (State.HighJump and "ON" or "OFF")
    btn.BackgroundColor3 = State.HighJump and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
end)

CreateInput("HighJump Power", function(val)
    local num = tonumber(val)
    if num then State.HighJumpPower = num end
end)

local bv, bg
CreateButton("Fly: OFF", function(btn)
    State.Fly = not State.Fly
    btn.Text = "Fly: " .. (State.Fly and "ON" or "OFF")
    btn.BackgroundColor3 = State.Fly and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
    local char = LocalPlayer.Character
    if State.Fly and char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        bv = Instance.new("BodyVelocity", hrp)
        bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bg = Instance.new("BodyGyro", hrp)
        bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        task.spawn(function()
            while State.Fly and char:FindFirstChild("Humanoid") do
                local dir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + Camera.CFrame.RightVector end
                bv.Velocity = dir.Magnitude > 0 and dir.Unit * State.FlySpeed or Vector3.new(0, 0, 0)
                bg.CFrame = Camera.CFrame
                RunService.RenderStepped:Wait()
            end
            if bv then bv:Destroy() end; if bg then bg:Destroy() end
        end)
    else
        if bv then bv:Destroy() end; if bg then bg:Destroy() end
    end
end)

CreateInput("Fly Speed", function(val) State.FlySpeed = tonumber(val) or 50 end)

CreateButton("InfJump: OFF", function(btn)
    State.InfJump = not State.InfJump
    btn.Text = "InfJump: " .. (State.InfJump and "ON" or "OFF")
    btn.BackgroundColor3 = State.InfJump and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
end)

-- 2. VEHICLE EXPLOITS
CreateHeader("VEHICLE EXPLOITS")

local function GetCar()
    local char = LocalPlayer.Character
    if not char then return nil end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid.SeatPart then
        local seat = humanoid.SeatPart
        local model = seat.Parent
        if model and model:IsA("Model") then
            return model
        end
    end
    return nil
end

CreateButton("Car Fly: OFF", function(btn)
    CarFlyState.Active = not CarFlyState.Active
    btn.Text = "Car Fly: " .. (CarFlyState.Active and "ON" or "OFF")
    btn.BackgroundColor3 = CarFlyState.Active and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
    
    local car = GetCar()
    if CarFlyState.Active and car then
        local rootPart = car.PrimaryPart or car:FindFirstChild("HumanoidRootPart") or car:FindFirstChildWhichIsA("BasePart")
        if rootPart then
            local cFv = Instance.new("BodyVelocity")
            cFv.Name = "XenoCarVelocity"
            cFv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
            cFv.Velocity = Vector3.new(0, 0, 0)
            cFv.Parent = rootPart
            
            local cFg = Instance.new("BodyGyro")
            cFg.Name = "XenoCarGyro"
            cFg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
            cFg.CFrame = rootPart.CFrame
            cFg.Parent = rootPart
            
            task.spawn(function()
                while CarFlyState.Active and car.Parent do
                    local cam = workspace.CurrentCamera
                    local dir = Vector3.new()
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                    
                    cFv.Velocity = dir.Magnitude > 0 and dir.Unit * CarFlyState.Speed or Vector3.new(0, 0, 0)
                    cFg.CFrame = cam.CFrame
                    RunService.RenderStepped:Wait()
                end
                if cFv then cFv:Destroy() end
                if cFg then cFg:Destroy() end
            end)
        end
    else
        if car then
            for _, child in pairs(car:GetDescendants()) do
                if child.Name == "XenoCarVelocity" or child.Name == "XenoCarGyro" then
                    child:Destroy()
                end
            end
        end
    end
end)

CreateInput("Car Fly Speed", function(val)
    local num = tonumber(val)
    if num then CarFlyState.Speed = num end
end)

CreateButton("Car Speed Boost: OFF", function(btn)
    CarSpeedState.Active = not CarSpeedState.Active
    btn.Text = "Car Speed Boost: " .. (CarSpeedState.Active and "ON" or "OFF")
    btn.BackgroundColor3 = CarSpeedState.Active and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
    
    task.spawn(function()
        while CarSpeedState.Active do
            local car = GetCar()
            if car then
                local rootPart = car.PrimaryPart or car:FindFirstChild("HumanoidRootPart") or car:FindFirstChildWhichIsA("BasePart")
                if rootPart and rootPart.AssemblyLinearVelocity.Magnitude > 2 then
                    rootPart.AssemblyLinearVelocity = rootPart.AssemblyLinearVelocity * CarSpeedState.Multiplier
                end
            end
            task.wait(0.05)
        end
    end)
end)

CreateInput("Car Speed Multiplier", function(val)
    local num = tonumber(val)
    if num then 
        CarSpeedState.Multiplier = math.clamp(num, 1, 10)
    end
end)

-- 3. BROOKHAVEN COUCH TROLLING
CreateHeader("BROOKHAVEN COUCH TROLLING")

local selectedTarget = nil

local SelectedLabel = Instance.new("TextButton", Scroll)
SelectedLabel.Size = UDim2.new(1, -10, 0, 26)
SelectedLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
SelectedLabel.TextColor3 = Color3.fromRGB(255, 182, 193)
SelectedLabel.Text = "Цель: [Никто не выбран]"

local DropdownContainer = Instance.new("Frame", Scroll)
DropdownContainer.Size = UDim2.new(1, -10, 0, 0)
DropdownContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
DropdownContainer.Visible = false
DropdownContainer.ClipsDescendants = true

local DropdownList = Instance.new("UIListLayout", DropdownContainer)
DropdownList.SortOrder = Enum.SortOrder.LayoutOrder

local function RefreshPlayerDropdown()
    for _, child in pairs(DropdownContainer:GetChildren()) do
        if child:IsA("TextButton") then 
            child:Destroy() 
        end
    end
    
    local count = 0
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            count = count + 1
            local pBtn = Instance.new("TextButton", DropdownContainer)
            pBtn.Size = UDim2.new(1, 0, 0, 24)
            pBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
            pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            pBtn.Text = p.Name
            pBtn.MouseButton1Click:Connect(function()
                selectedTarget = p
                SelectedLabel.Text = "Цель: " .. p.Name
                DropdownContainer.Visible = false
                DropdownContainer.Size = UDim2.new(1, -10, 0, 0)
            end)
        end
    end
    DropdownContainer.Size = UDim2.new(1, -10, 0, count * 24)
end

SelectedLabel.MouseButton1Click:Connect(function()
    if DropdownContainer.Visible then
        DropdownContainer.Visible = false
        DropdownContainer.Size = UDim2.new(1, -10, 0, 0)
    else
        RefreshPlayerDropdown()
        DropdownContainer.Visible = true
    end
end)

CreateButton("ТП к дивану и назад", function(btn)
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local hrp = char.HumanoidRootPart
    local originalPos = hrp.CFrame
    hrp.CFrame = CFrame.new(-82.6, 26.8, -130.0)
    task.wait(2)
    if hrp and originalPos then hrp.CFrame = originalPos end
end)

CreateButton("Взять диван в руки", function(btn)
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    local char = LocalPlayer.Character
    if not backpack or not char then return end
    local couch = backpack:FindFirstChild("Couch") or char:FindFirstChild("Couch")
    if couch then couch.Parent = char end
end)

CreateButton("Телепорт к цели", function()
    if selectedTarget and selectedTarget.Character and selectedTarget.Character:FindFirstChild("HumanoidRootPart") then
        local localChar = LocalPlayer.Character
        if localChar and localChar:FindFirstChild("HumanoidRootPart") then
            localChar.HumanoidRootPart.CFrame = selectedTarget.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        end
    end
end)

CreateButton("Убить диваном", function(btn)
    if not selectedTarget or not selectedTarget.Character or not selectedTarget.Character:FindFirstChild("HumanoidRootPart") then
        btn.Text = "Цель не выбрана!"
        task.wait(1.5)
        btn.Text = "Убить диваном"
        return
    end

    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    local char = LocalPlayer.Character
    if not backpack or not char or not char:FindFirstChild("HumanoidRootPart") or not char:FindFirstChild("Humanoid") then
        btn.Text = "Ошибка персонажа!"
        task.wait(1.5)
        btn.Text = "Убить диваном"
        return
    end

    local couch = backpack:FindFirstChild("Couch") or char:FindFirstChild("Couch")
    if couch then
        couch.Parent = char
    else
        btn.Text = "Сначала возьми диван!"
        task.wait(2)
        btn.Text = "Убить диваном"
        return
    end

    local hrp = char.HumanoidRootPart
    local humanoid = char.Humanoid
    local startPos = hrp.CFrame

    humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

    if not _G.InfiniteCouchSpin then
        _G.InfiniteCouchSpin = true
    else
        _G.InfiniteCouchSpin = false
        return
    end

    btn.Text = "Остановить круговорот"
    btn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)

    task.spawn(function()
        local startTime = tick()
        while _G.InfiniteCouchSpin and couch.Parent == char and selectedTarget and selectedTarget.Character and selectedTarget.Character:FindFirstChild("HumanoidRootPart") and hrp do
            local targetHrp = selectedTarget.Character.HumanoidRootPart
            local angle = (tick() - startTime) * 80
            local offset = Vector3.new(math.cos(angle) * 0.4, -1.5, math.sin(angle) * 0.4)
            hrp.CFrame = (targetHrp.CFrame + offset) * CFrame.Angles(math.rad(90), 0, 0)
            
            targetHrp.AssemblyLinearVelocity = Vector3.new(0, -300, 0)
            task.wait()
        end

        _G.InfiniteCouchSpin = false
        couch.Parent = backpack
        task.wait(0.05)
        hrp.CFrame = startPos

        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)

        btn.Text = "Убить диваном"
        btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    end)
end)

CreateButton("ТП игрока за карту", function(btn)
    if not selectedTarget or not selectedTarget.Character or not selectedTarget.Character:FindFirstChild("HumanoidRootPart") then
        btn.Text = "Цель не выбрана!"
        task.wait(1.5)
        btn.Text = "ТП игрока за карту"
        return
    end

    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    local char = LocalPlayer.Character
    if not backpack or not char or not char:FindFirstChild("HumanoidRootPart") or not char:FindFirstChild("Humanoid") then
        btn.Text = "Ошибка персонажа!"
        task.wait(1.5)
        btn.Text = "ТП игрока за карту"
        return
    end

    local couch = backpack:FindFirstChild("Couch") or char:FindFirstChild("Couch")
    if couch then
        couch.Parent = char
    else
        btn.Text = "Сначала возьми диван!"
        task.wait(2)
        btn.Text = "ТП игрока за карту"
        return
    end

    btn.Text = "ВЫПОЛНЕНИЕ..."
    btn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)

    local hrp = char.HumanoidRootPart
    local humanoid = char.Humanoid
    local startPos = hrp.CFrame

    humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

    task.spawn(function()
        local startTime = tick()
        while tick() - startTime < 0.5 do
            if selectedTarget and selectedTarget.Character and selectedTarget.Character:FindFirstChild("HumanoidRootPart") and hrp then
                local targetHrp = selectedTarget.Character.HumanoidRootPart
                local angle = (tick() - startTime) * 120
                local offset = Vector3.new(math.cos(angle) * 0.3, -1.0, math.sin(angle) * 0.3)
                hrp.CFrame = (targetHrp.CFrame + offset) * CFrame.Angles(math.rad(90), 0, 0)
                targetHrp.AssemblyLinearVelocity = Vector3.new(0, -999, 0)
            end
            task.wait()
        end

        if selectedTarget and selectedTarget.Character and selectedTarget.Character:FindFirstChild("HumanoidRootPart") then
            local targetHrp = selectedTarget.Character.HumanoidRootPart
            targetHrp.CFrame = CFrame.new(-30105578.00, -5000.00, -30105520.00)
            targetHrp.AssemblyLinearVelocity = Vector3.new(0, -9999, 0)
        end

        couch.Parent = backpack
        task.wait(0.02)
        hrp.CFrame = startPos

        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)

        btn.Text = "ТП игрока за карту"
        btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    end)
end)

-- 4. EXPLOITS & TOOLS
CreateHeader("EXPLOITS & TOOLS")

local function GiveTPTool()
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    if not backpack then return end
    local tool = Instance.new("Tool")
    tool.Name = "R0byx Teleporter"
    tool.RequiresHandle = false
    tool.Activated:Connect(function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") and Mouse.Hit then
            char.HumanoidRootPart.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0))
        end
    end)
    tool.Parent = backpack
end

CreateButton("Get TP Tool", function() GiveTPTool() end)

CreateButton("Ghost Invis", function(btn)
    pcall(function()
        loadstring(game:HttpGet('https://pastebin.com/raw/3Rnd9rHf'))()
    end)
end)

RunService.Heartbeat:Connect(function()
    if State.AntiVoid and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        if hrp.Position.Y < -50 then
            hrp.Velocity = Vector3.new(0, 0, 0)
            hrp.CFrame = CFrame.new(0, 50, 0)
        end
    end
end)

CreateButton("Anti-Void: OFF", function(btn)
    State.AntiVoid = not State.AntiVoid
    btn.Text = "Anti-Void: " .. (State.AntiVoid and "ON" or "OFF")
    btn.BackgroundColor3 = State.AntiVoid and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
end)

RunService.RenderStepped:Connect(function()
    if State.Spinbot and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(State.SpinSpeed), 0)
    end
end)

CreateButton("Spinbot: OFF", function(btn)
    State.Spinbot = not State.Spinbot
    btn.Text = "Spinbot: " .. (State.Spinbot and "ON" or "OFF")
    btn.BackgroundColor3 = State.Spinbot and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
end)

-- 5. VISUALS
CreateHeader("VISUALS")

CreateButton("ESP Тела: OFF", function(btn)
    State.ESP_Body = not State.ESP_Body
    btn.Text = "ESP Тела: " .. (State.ESP_Body and "ON" or "OFF")
    btn.BackgroundColor3 = State.ESP_Body and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(45, 45, 55)
    
    if not State.ESP_Body then
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character then
                local hl = p.Character:FindFirstChild("ESP_Chams")
                if hl then hl:Destroy() end
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if State.ESP_Body then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local highlight = p.Character:FindFirstChild("ESP_Chams")
                if not highlight then
                    pcall(function()
                        highlight = Instance.new("Highlight")
                        highlight.Name = "ESP_Chams"
                        highlight.FillColor = Color3.fromRGB(255, 105, 180)
                        highlight.Parent = p.Character
                    end)
                end
            end
        end
    end
end)

-- 6. MENU CONTROL
CreateHeader("MENU CONTROL")

local TgLabel = Instance.new("TextButton", Scroll)
TgLabel.Size = UDim2.new(1, -10, 0, 26)
TgLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
TgLabel.TextColor3 = Color3.fromRGB(255, 105, 180)
TgLabel.Text = "t.me/R_0BYXHACKER"
TgLabel.TextSize = 12
TgLabel.MouseButton1Click:Connect(function()
    pcall(function()
        setclipboard("t.me/R_0BYXHACKER")
    end)
    TgLabel.Text = "Ссылка скопирована!"
    task.wait(1.5)
    TgLabel.Text = "t.me/R_0BYXHACKER"
end)

CreateButton("Удалить меню", function()
    ScreenGui:Destroy()
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe then
        if input.KeyCode == Enum.KeyCode.Insert then
            MainFrame.Visible = not MainFrame.Visible
        elseif input.KeyCode == Enum.KeyCode.Minus or input.KeyCode == Enum.KeyCode.KeypadMinus then
            isMinimized = not isMinimized
            Scroll.Visible = not isMinimized
            MainFrame.Size = isMinimized and UDim2.new(0, 260, 0, 30) or UDim2.new(0, 260, 0, 780)
            MinimizeBtn.Text = isMinimized and "+" or "-"
        end
    end
end)
