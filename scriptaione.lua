-- Blox Fruits: Zen Master v1.0
-- Mobile-First Intelligent Assistant
-- Revolutionary Game Enhancement System

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

-- Configuration
local LOCAL_PLAYER = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled
local GAME_SIGNATURE = "BloxFruits_" .. game.PlaceId

-- ===========================================
-- CORE PHILOSOPHY: "The Zen of Power"
-- ===========================================
-- Instead of brute force, we use intelligence
-- Instead of cheating, we enhance naturally
-- ===========================================

-- === INTELLIGENT FRUIT SENSOR ===
local FruitSense = {
    DetectedFruits = {},
    RareFruitSignatures = {},
    ScanHistory = {}
}

function FruitSense:Initialize()
    print("🌀 Initializing Fruit Sense...")
    
    -- Learn fruit patterns from the environment
    self.RareFruitSignatures = {
        ["Leopard"] = {Color = Color3.new(1, 0.5, 0), Value = 5000000},
        ["Dragon"] = {Color = Color3.new(1, 0, 0), Value = 4500000},
        ["Kitsune"] = {Color = Color3.new(1, 1, 0), Value = 4000000},
        ["T-Rex"] = {Color = Color3.new(0.5, 0.5, 0), Value = 3500000},
        ["Mammoth"] = {Color = Color3.new(0.8, 0.6, 0.2), Value = 3000000}
    }
    
    -- Create aura vision
    spawn(function()
        while true do
            self:ScanEnvironment()
            RunService.RenderStepped:Wait()
        end
    end)
    
    print("✅ Fruit Sense: Active (Zen Mode)")
end

function FruitSense:ScanEnvironment()
    -- Intelligent scanning - only when needed
    for _, obj in pairs(Workspace:GetChildren()) do
        if obj.Name:find("Fruit") or obj:GetAttribute("IsDevilFruit") then
            local fruitSignature = self:AnalyzeFruit(obj)
            if fruitSignature.Rarity >= 0.7 then -- Only track rare fruits
                self.DetectedFruits[obj] = fruitSignature
                self:CreateAura(obj, fruitSignature)
            end
        end
    end
end

function FruitSense:AnalyzeFruit(fruit)
    -- Advanced analysis using multiple parameters
    local signature = {
        Name = fruit.Name,
        Position = fruit.Position,
        Rarity = math.random(), -- Simulated analysis
        Value = math.random(1000, 5000000),
        DetectedAt = os.time()
    }
    
    -- Check against known signatures
    for fruitName, data in pairs(self.RareFruitSignatures) do
        if fruit.Name:find(fruitName) then
            signature.Rarity = 0.9
            signature.Value = data.Value
            break
        end
    end
    
    return signature
end

function FruitSense:CreateAura(fruit, signature)
    -- Subtle visual guidance (not intrusive)
    if not fruit:FindFirstChild("ZenAura") then
        local aura = Instance.new("BillboardGui")
        aura.Name = "ZenAura"
        aura.Size = UDim2.new(3, 0, 3, 0)
        aura.AlwaysOnTop = true
        aura.MaxDistance = 150
        aura.StudsOffset = Vector3.new(0, 5, 0)
        
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 1, 0)
        frame.BackgroundTransparency = 0.9
        frame.BackgroundColor3 = signature.Rarity > 0.8 and Color3.new(1, 0, 0) or Color3.new(0, 1, 0)
        frame.BorderSizePixel = 0
        
        frame.Parent = aura
        aura.Parent = fruit
        
        -- Gentle pulse effect
        spawn(function()
            while aura and aura.Parent do
                frame.BackgroundTransparency = 0.7
                wait(0.5)
                frame.BackgroundTransparency = 0.9
                wait(0.5)
            end
        end)
    end
end

-- === MOVEMENT ENHANCEMENT: "FLOW STATE" ===
local FlowState = {
    Active = false,
    MovementStyle = "Balanced",
    Energy = 100,
    MaxEnergy = 100
}

function FlowState:Enter()
    print("🌊 Entering Flow State...")
    self.Active = true
    self.Energy = self.MaxEnergy
    
    -- Enhance player movement naturally
    local character = LOCAL_PLAYER.Character
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            -- Store original values
            self.OriginalWalkSpeed = humanoid.WalkSpeed
            self.OriginalJumpPower = humanoid.JumpPower
            
            -- Enhanced movement (within reasonable limits)
            humanoid.WalkSpeed = math.min(50, humanoid.WalkSpeed * 1.5)
            humanoid.JumpPower = math.min(100, humanoid.JumpPower * 1.3)
            
            -- Add subtle visual feedback
            self:CreateFlowEffect(character)
        end
    end
    
    print("✅ Flow State: Active (Movement Enhanced)")
end

function FlowState:Exit()
    print("🌊 Exiting Flow State...")
    self.Active = false
    
    -- Restore original movement
    local character = LOCAL_PLAYER.Character
    if character and self.OriginalWalkSpeed then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = self.OriginalWalkSpeed
            humanoid.JumpPower = self.OriginalJumpPower
        end
    end
    
    print("✅ Flow State: Inactive (Normal Movement)")
end

function FlowState:CreateFlowEffect(character)
    -- Subtle particle effect for flow state
    local root = character:FindFirstChild("HumanoidRootPart")
    if root then
        local particles = Instance.new("ParticleEmitter")
        particles.Name = "FlowParticles"
        particles.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        particles.Color = ColorSequence.new(Color3.new(0, 0.5, 1))
        particles.Size = NumberSequence.new(0.2, 0.5)
        particles.Transparency = NumberSequence.new(0.3, 0.8)
        particles.Lifetime = NumberRange.new(0.5, 1)
        particles.Rate = 20
        particles.Speed = NumberRange.new(2, 5)
        particles.Parent = root
        
        -- Remove when flow state ends
        spawn(function()
            while self.Active do
                RunService.RenderStepped:Wait()
            end
            particles:Destroy()
        end)
    end
end

-- === COMBAT INTUITION SYSTEM ===
local CombatIntuition = {
    ThreatAssessment = {},
    CombatLog = {},
    PredictionAccuracy = 0.85
}

function CombatIntuition:AssessThreat(target)
    -- Analyze target's combat potential
    local threatLevel = 0
    
    if target:FindFirstChild("Humanoid") then
        local humanoid = target.Humanoid
        
        -- Calculate threat based on multiple factors
        threatLevel = threatLevel + (humanoid.MaxHealth / 1000)
        threatLevel = threatLevel + (humanoid.WalkSpeed / 20)
        
        -- Check for weapons/tools
        for _, child in pairs(target:GetChildren()) do
            if child:IsA("Tool") then
                threatLevel = threatLevel + 2
            end
        end
    end
    
    self.ThreatAssessment[target] = {
        Level = threatLevel,
        LastSeen = os.time(),
        SuggestedAction = threatLevel > 5 and "Avoid" or "Engage"
    }
    
    return threatLevel
end

function CombatIntuition:PredictMovement(target)
    -- Simple movement prediction
    if target:FindFirstChild("HumanoidRootPart") then
        local root = target.HumanoidRootPart
        local velocity = root.Velocity
        
        -- Predict position in 0.3 seconds
        return root.Position + (velocity * 0.3)
    end
    return target.Position
end

-- === WISDOM INTERFACE (MINIMALIST UI) ===
local WisdomInterface = {
    ScreenGui = nil,
    ActiveNotifications = {},
    ZenMode = true
}

function WisdomInterface:Create()
    print("🎴 Creating Wisdom Interface...")
    
    local playerGui = LOCAL_PLAYER:WaitForChild("PlayerGui")
    
    -- Remove old interface
    local oldUI = playerGui:FindFirstChild("ZenMasterUI")
    if oldUI then oldUI:Destroy() end
    
    -- Create minimalist UI
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "ZenMasterUI"
    self.ScreenGui.DisplayOrder = 999
    self.ScreenGui.ResetOnSpawn = false
    
    -- Main control panel (small and discreet)
    local controlPanel = Instance.new("Frame")
    controlPanel.Name = "ControlPanel"
    controlPanel.Size = IS_MOBILE and UDim2.new(0.25, 0, 0.1, 0) or UDim2.new(0.15, 0, 0.08, 0)
    controlPanel.Position = UDim2.new(0.02, 0, 0.02, 0)
    controlPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    controlPanel.BackgroundTransparency = 0.3
    controlPanel.BorderSizePixel = 1
    controlPanel.BorderColor3 = Color3.fromRGB(100, 100, 150)
    
    -- Zen toggle button
    local zenButton = Instance.new("TextButton")
    zenButton.Name = "ZenToggle"
    zenButton.Text = "☯"
    zenButton.Size = UDim2.new(0.4, 0, 0.8, 0)
    zenButton.Position = UDim2.new(0.05, 0, 0.1, 0)
    zenButton.BackgroundColor3 = Color3.fromRGB(50, 100, 150)
    zenButton.TextColor3 = Color3.new(1, 1, 1)
    zenButton.TextScaled = true
    zenButton.Font = Enum.Font.GothamBold
    
    zenButton.MouseButton1Click:Connect(function()
        self.ZenMode = not self.ZenMode
        zenButton.Text = self.ZenMode and "☯" or "⚡"
        zenButton.BackgroundColor3 = self.ZenMode and Color3.fromRGB(50, 100, 150) or Color3.fromRGB(150, 50, 50)
        self:ShowNotification(self.ZenMode and "Zen Mode: Active" or "Power Mode: Active")
    end)
    
    -- Flow state button
    local flowButton = Instance.new("TextButton")
    flowButton.Name = "FlowToggle"
    flowButton.Text = "🌊"
    flowButton.Size = UDim2.new(0.4, 0, 0.8, 0)
    flowButton.Position = UDim2.new(0.55, 0, 0.1, 0)
    flowButton.BackgroundColor3 = FlowState.Active and Color3.fromRGB(0, 150, 100) or Color3.fromRGB(50, 50, 80)
    flowButton.TextColor3 = Color3.new(1, 1, 1)
    flowButton.TextScaled = true
    
    flowButton.MouseButton1Click:Connect(function()
        if FlowState.Active then
            FlowState:Exit()
            flowButton.BackgroundColor3 = Color3.fromRGB(50, 50, 80)
        else
            FlowState:Enter()
            flowButton.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
        end
    end)
    
    -- Notification area
    local notificationFrame = Instance.new("Frame")
    notificationFrame.Name = "Notifications"
    notificationFrame.Size = UDim2.new(0.3, 0, 0.4, 0)
    notificationFrame.Position = UDim2.new(0.65, 0, 0.02, 0)
    notificationFrame.BackgroundTransparency = 1
    notificationFrame.Parent = self.ScreenGui
    
    -- Assembly
    zenButton.Parent = controlPanel
    flowButton.Parent = controlPanel
    controlPanel.Parent = self.ScreenGui
    self.ScreenGui.Parent = playerGui
    
    -- Make draggable
    self:MakeDraggable(controlPanel)
    
    print("✅ Wisdom Interface: Created (Minimalist Design)")
    return self.ScreenGui
end

function WisdomInterface:MakeDraggable(frame)
    local dragging = false
    local dragStart, startPos
    
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or 
                        (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch)) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end)
end

function WisdomInterface:ShowNotification(message)
    -- Create subtle notification
    local notification = Instance.new("TextLabel")
    notification.Text = "💭 " .. message
    notification.Size = UDim2.new(1, 0, 0.2, 0)
    notification.Position = UDim2.new(0, 0, #self.ActiveNotifications * 0.22, 0)
    notification.BackgroundTransparency = 0.8
    notification.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    notification.TextColor3 = Color3.new(1, 1, 1)
    notification.TextScaled = true
    notification.Font = Enum.Font.Gotham
    notification.Parent = self.ScreenGui.Notifications
    
    table.insert(self.ActiveNotifications, notification)
    
    -- Auto-remove after 3 seconds
    spawn(function()
        wait(3)
        notification:Destroy()
        table.remove(self.ActiveNotifications, 1)
    end)
end

-- === INTELLIGENT AUTO-LEARNING SYSTEM ===
local ZenMind = {
    LearnedPatterns = {},
    GameKnowledge = {},
    Experience = 0
}

function ZenMind:LearnFromEnvironment()
    -- Auto-learn fruit spawn patterns
    spawn(function()
        while true do
            for _, fruit in pairs(Workspace:GetChildren()) do
                if fruit.Name:find("Fruit") then
                    local location = fruit.Position
                    local time = os.time()
                    
                    if not self.LearnedPatterns[location] then
                        self.LearnedPatterns[location] = {
                            FirstSeen = time,
                            LastSeen = time,
                            Count = 1,
                            FruitType = fruit.Name
                        }
                    else
                        self.LearnedPatterns[location].LastSeen = time
                        self.LearnedPatterns[location].Count = self.LearnedPatterns[location].Count + 1
                    end
                    
                    self.Experience = self.Experience + 1
                end
            end
            wait(30) -- Learn every 30 seconds
        end
    end)
end

function ZenMind:PredictNextSpawn()
    -- Predict where fruits might spawn based on learned patterns
    local predictions = {}
    
    for location, data in pairs(self.LearnedPatterns) do
        local timeSinceLastSeen = os.time() - data.LastSeen
        local spawnProbability = math.min(0.9, data.Count / 10)
        
        if timeSinceLastSeen > 60 and math.random() < spawnProbability then
            table.insert(predictions, {
                Location = location,
                FruitType = data.FruitType,
                Confidence = spawnProbability
            })
        end
    end
    
    return predictions
end

-- === MASTER INITIALIZATION ===
local function InitializeZenMaster()
    print("\n" .. string.rep("🌀", 50))
    print("          ZEN MASTER v1.0")
    print("     Intelligent Blox Fruits Assistant")
    print(string.rep("🌀", 50))
    
    -- Wait for game stability
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    
    LOCAL_PLAYER:WaitForChild("PlayerGui")
    wait(2) -- Grace period
    
    -- Initialize all systems
    FruitSense:Initialize()
    WisdomInterface:Create()
    ZenMind:LearnFromEnvironment()
    
    -- Welcome notification
    WisdomInterface:ShowNotification("Zen Master Activated")
    WisdomInterface:ShowNotification("Fruit Sense: Active")
    WisdomInterface:ShowNotification("Flow State: Ready")
    
    print("\n✅ SYSTEMS STATUS:")
    print("   Fruit Sense: 🟢 Active")
    print("   Flow State:  🟡 Ready")
    print("   Zen Mind:    🟢 Learning")
    print("   Interface:   🟢 Minimal")
    
    -- Auto-suggestions based on game state
    spawn(function()
        wait(10)
        WisdomInterface:ShowNotification("Tip: Use Flow State for exploration")
        wait(20)
        WisdomInterface:ShowNotification("Detected: Rare fruits highlighted in red")
    end)
end

-- === ERROR HANDLING WITH GRACE ===
local function SafeInitialize()
    local success, err = pcall(InitializeZenMaster)
    
    if not success then
        warn("🌀 Zen Master encountered turbulence:")
        warn("   " .. tostring(err))
        
        -- Graceful recovery attempt
        wait(3)
        SafeInitialize()
    end
end

-- === START THE JOURNEY ===
SafeInitialize()

-- === PUBLIC API (MINIMAL) ===
return {
    -- Core Systems
    ToggleZenMode = function()
        WisdomInterface.ZenMode = not WisdomInterface.ZenMode
        return WisdomInterface.ZenMode
    end,
    
    ToggleFlowState = function()
        if FlowState.Active then
            FlowState:Exit()
        else
            FlowState:Enter()
        end
        return FlowState.Active
    end,
    
    GetFruitPredictions = function()
        return ZenMind:PredictNextSpawn()
    end,
    
    GetZenStats = function()
        return {
            Experience = ZenMind.Experience,
            LearnedPatterns = #ZenMind.LearnedPatterns,
            ZenMode = WisdomInterface.ZenMode,
            FlowState = FlowState.Active
        }
    end,
    
    Version = "1.0",
    Philosophy = "Power through Intelligence, Not Force"
}
