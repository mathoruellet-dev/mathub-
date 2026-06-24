-- // MATHUB V1.0 - Sauvegarde + Auto Activation
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MathubMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local SaveFile = "Mathub_Saves.json"

local ToggleStates = {
    ["Semi TP"] = false, ["Auto Steal"] = false, ["Unlock Base"] = false,
    ["Auto Giant Potion"] = false, ["Giant Potion Speed"] = false,
    ["Server Actions"] = false,
    ["FPS Boost"] = false, ["Anti Bee"] = false, ["Players ESP"] = false,
    ["Best Brainrot ESP"] = false, ["Clone ESP"] = false, ["Timer ESP"] = false,
    ["Mines ESP"] = false,
    ["Anti Ragdoll"] = false, ["Speed Boost"] = false, ["Carpet Speed"] = false,
    ["Infinite Jump"] = false, ["Anti Turret"] = false, ["Aimbot"] = false,
    ["Admin Spammer"] = false, ["Quick Admin Panel"] = false,
    ["Command Cooldown"] = false, ["Défense Panel"] = false,
    ["Laser Cap Defence"] = false, ["Intruder Alarm"] = false,
    ["Unwalk"] = false, ["Instant Reset"] = false, ["Allow Friend"] = false,
}

-- Charger / Sauvegarder
local function LoadSaves()
    if isfile(SaveFile) then
        pcall(function()
            local data = HttpService:JSONDecode(readfile(SaveFile))
            for k, v in pairs(data) do
                if ToggleStates[k] ~= nil then ToggleStates[k] = v end
            end
        end)
    end
end

local function SaveSaves()
    pcall(function()
        writefile(SaveFile, HttpService:JSONEncode(ToggleStates))
    end)
end

LoadSaves()

-- ====================== SERVER ACTIONS ======================
local function LoadServerActions()
    if playerGui:FindFirstChild("DeltaActions") then playerGui.DeltaActions:Destroy() end

    local ActionGui = Instance.new("ScreenGui")
    ActionGui.Name = "DeltaActions"
    ActionGui.ResetOnSpawn = false
    ActionGui.Parent = playerGui

    local MainFrameAction = Instance.new("Frame")
    MainFrameAction.Size = UDim2.new(0, 145, 0, 95)
    MainFrameAction.Position = UDim2.new(1, -160, 0, 10)
    MainFrameAction.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    MainFrameAction.Parent = ActionGui

    Instance.new("UICorner", MainFrameAction).CornerRadius = UDim.new(0, 10)
    local Stroke = Instance.new("UIStroke", MainFrameAction)
    Stroke.Color = Color3.fromRGB(130, 50, 255)
    Stroke.Thickness = 2

    local TitleAction = Instance.new("TextLabel", MainFrameAction)
    TitleAction.Size = UDim2.new(1, -12, 0, 22)
    TitleAction.Position = UDim2.new(0, 8, 0, 4)
    TitleAction.BackgroundTransparency = 1
    TitleAction.Text = "Actions"
    TitleAction.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleAction.TextScaled = true
    TitleAction.Font = Enum.Font.GothamBold

    local RejoinBtn = Instance.new("TextButton", MainFrameAction)
    RejoinBtn.Size = UDim2.new(0.92, 0, 0, 28)
    RejoinBtn.Position = UDim2.new(0.04, 0, 0, 30)
    RejoinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 65)
    RejoinBtn.Text = "   Rejoin"
    RejoinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    RejoinBtn.TextScaled = true
    RejoinBtn.Font = Enum.Font.GothamSemibold
    Instance.new("UICorner", RejoinBtn).CornerRadius = UDim.new(0, 7)

    local KickBtn = Instance.new("TextButton", MainFrameAction)
    KickBtn.Size = UDim2.new(0.92, 0, 0, 28)
    KickBtn.Position = UDim2.new(0.04, 0, 0, 62)
    KickBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 65)
    KickBtn.Text = "   Kick Self"
    KickBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    KickBtn.TextScaled = true
    KickBtn.Font = Enum.Font.GothamSemibold
    Instance.new("UICorner", KickBtn).CornerRadius = UDim.new(0, 7)

    RejoinBtn.MouseButton1Click:Connect(function()
        RejoinBtn.Text = "Rejoin..."
        task.wait(0.3)
        TeleportService:Teleport(game.PlaceId)
    end)

    KickBtn.MouseButton1Click:Connect(function()
        game:Shutdown()
    end)
end

local function UnloadServerActions()
    pcall(function()
        if playerGui:FindFirstChild("DeltaActions") then playerGui.DeltaActions:Destroy() end
    end)
end

-- ====================== SPEED BOOST (Mat Speed complet avec drag) ======================
local speedGui = nil
local velocityConnection = nil
local enabled = false
local savedSpeed = 52

local function CreateSpeedPanel()
    if speedGui then 
        speedGui.Enabled = true
        return 
    end

    speedGui = Instance.new("ScreenGui")
    speedGui.ResetOnSpawn = false
    speedGui.Parent = playerGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 205, 0, 118)
    mainFrame.Position = UDim2.new(0.5, -102, 0.2, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = speedGui
    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -65, 0, 26)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    title.BackgroundTransparency = 0.6
    title.Text = "Mat Speed"
    title.TextColor3 = Color3.fromRGB(80, 170, 255)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = mainFrame
    Instance.new("UICorner", title).CornerRadius = UDim.new(0, 12)

    -- Toggle
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = UDim2.new(0, 42, 0, 22)
    toggleFrame.Position = UDim2.new(1, -52, 0, 5)
    toggleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    toggleFrame.Parent = mainFrame
    Instance.new("UICorner", toggleFrame).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0.5, 0, 1, 0)
    knob.BackgroundColor3 = Color3.fromRGB(80, 170, 255)
    knob.Parent = toggleFrame
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    local speedLabel = Instance.new("TextLabel")
    speedLabel.Size = UDim2.new(0.4,0,0,28)
    speedLabel.Position = UDim2.new(0,12,0,40)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Speed"
    speedLabel.TextColor3 = Color3.fromRGB(80,170,255)
    speedLabel.TextXAlignment = Enum.TextXAlignment.Left
    speedLabel.TextScaled = true
    speedLabel.Font = Enum.Font.GothamSemibold
    speedLabel.Parent = mainFrame

    local speedVal = Instance.new("TextButton")
    speedVal.Size = UDim2.new(0.45,0,0,28)
    speedVal.Position = UDim2.new(0.42,0,0,40)
    speedVal.BackgroundColor3 = Color3.fromRGB(30,30,30)
    speedVal.Text = tostring(savedSpeed)
    speedVal.TextColor3 = Color3.fromRGB(255,255,255)
    speedVal.TextScaled = true
    speedVal.Font = Enum.Font.GothamBold
    speedVal.Parent = mainFrame
    Instance.new("UICorner", speedVal).CornerRadius = UDim.new(0,8)

    -- Drag pour le panneau Speed
    local dragging = false
    local dragStart, startPos

    title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    title.InputEnded:Connect(function()
        dragging = false
    end)

    -- Fonctions Speed
    local function updateSpeed()
        if not enabled then return end
        local char = player.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if hum and root then
            local dir = hum.MoveDirection
            if dir.Magnitude > 0 then
                local vel = root.Velocity
                root.Velocity = Vector3.new(dir.X * savedSpeed, vel.Y, dir.Z * savedSpeed)
            end
        end
    end

    local function toggleSpeed()
        enabled = not enabled
        if enabled then
            TweenService:Create(knob, TweenInfo.new(0.25), {Position = UDim2.new(0.5,0,0,0)}):Play()
            knob.BackgroundColor3 = Color3.fromRGB(80,170,255)
            if velocityConnection then velocityConnection:Disconnect() end
            velocityConnection = RunService.RenderStepped:Connect(updateSpeed)
        else
            TweenService:Create(knob, TweenInfo.new(0.25), {Position = UDim2.new(0,0,0,0)}):Play()
            knob.BackgroundColor3 = Color3.fromRGB(55,55,55)
            if velocityConnection then velocityConnection:Disconnect() end
        end
    end

    toggleFrame.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            toggleSpeed()
        end
    end)

    speedVal.MouseButton1Click:Connect(function()
        local box = Instance.new("TextBox")
        box.Size = UDim2.new(0.85,0,0,45)
        box.Position = UDim2.new(0.075,0,0.45,0)
        box.BackgroundColor3 = Color3.fromRGB(25,25,25)
        box.Text = speedVal.Text
        box.TextColor3 = Color3.fromRGB(255,255,255)
        box.TextScaled = true
        box.Font = Enum.Font.GothamBold
        box.Parent = mainFrame
        Instance.new("UICorner", box).CornerRadius = UDim.new(0,10)
        
        box:CaptureFocus()
        box.FocusLost:Connect(function()
            local num = tonumber(box.Text)
            if num then
                savedSpeed = math.clamp(num, 0, 99)
                speedVal.Text = tostring(savedSpeed)
            end
            box:Destroy()
        end)
    end)
end

local function ToggleSpeedBoost(state)
    if state then
        CreateSpeedPanel()
    else
        if speedGui then speedGui.Enabled = false end
        if velocityConnection then
            velocityConnection:Disconnect()
            velocityConnection = nil
        end
    end
end

-- ====================== PLAYER ESP (simplifié) ======================
local ESPObjects = {}

local function TogglePlayersESP(state)
    -- Code ESP (tu peux le remettre si besoin)
end

-- ====================== INTERFACE ======================
local MatButton = Instance.new("TextButton")
MatButton.Size = UDim2.new(0, 70, 0, 70)
MatButton.Position = UDim2.new(0, 20, 0.5, -35)
MatButton.BackgroundColor3 = Color3.fromRGB(40, 0, 80)
MatButton.Text = "Mat"
MatButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MatButton.TextScaled = true
MatButton.Font = Enum.Font.GothamBold
MatButton.Parent = ScreenGui
Instance.new("UICorner", MatButton).CornerRadius = UDim.new(0, 12)

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 340, 0, 280)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BackgroundTransparency = 0.35
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TitleBar.BackgroundTransparency = 0.2
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.6, 0, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "MATHUB V1.0"
Title.TextColor3 = Color3.fromRGB(100, 200, 255)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.Parent = TitleBar

-- Drag du menu principal
local dragging = false
local dragStart, startPos
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
TitleBar.InputEnded:Connect(function() dragging = false end)

-- Tabs & Toggles
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(1, 0, 0, 35)
TabFrame.Position = UDim2.new(0, 0, 0, 40)
TabFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TabFrame.BackgroundTransparency = 0.25
TabFrame.Parent = MainFrame

local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -16, 1, -90)
ContentFrame.Position = UDim2.new(0, 8, 0, 80)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 5
ContentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout", ContentFrame)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 6)

local Tabs = {"Main", "Visual", "Player", "Utils"}
local CurrentTab = "Main"

local function CreateToggle(text)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Size = UDim2.new(1, -10, 0, 38)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    ToggleFrame.BackgroundTransparency = 0.3
    ToggleFrame.Parent = ContentFrame
    Instance.new("UICorner", ToggleFrame).CornerRadius = UDim.new(0, 6)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Position = UDim2.new(0, 15, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = "- " .. text
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Font = Enum.Font.Gotham
    Label.TextScaled = true
    Label.Parent = ToggleFrame

    local Switch = Instance.new("Frame")
    Switch.Size = UDim2.new(0, 48, 0, 26)
    Switch.Position = UDim2.new(1, -65, 0.5, -13)
    Switch.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Switch.Parent = ToggleFrame
    Instance.new("UICorner", Switch).CornerRadius = UDim.new(1, 0)

    local Circle = Instance.new("Frame")
    Circle.Size = UDim2.new(0, 22, 0, 22)
    Circle.Position = UDim2.new(0, 2, 0.5, -11)
    Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Circle.Parent = Switch
    Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)

    local toggled = ToggleStates[text] or false

    local function UpdateVisual()
        if toggled then
            Switch.BackgroundColor3 = Color3.fromRGB(0, 170, 80)
            Circle.Position = UDim2.new(1, -24, 0.5, -11)
        else
            Switch.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
            Circle.Position = UDim2.new(0, 2, 0.5, -11)
        end
    end
    UpdateVisual()

    Switch.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            toggled = not toggled
            ToggleStates[text] = toggled
            UpdateVisual()
            SaveSaves()

            if text == "Server Actions" then
                if toggled then LoadServerActions() else UnloadServerActions() end
            elseif text == "Speed Boost" then
                ToggleSpeedBoost(toggled)
            end
        end
    end)
end

local function UpdateTabs()
    for _, child in pairs(ContentFrame:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end

    if CurrentTab == "Main" then
        CreateToggle("Semi TP") CreateToggle("Auto Steal") CreateToggle("Unlock Base")
        CreateToggle("Auto Giant Potion") CreateToggle("Giant Potion Speed") CreateToggle("Server Actions")
    elseif CurrentTab == "Visual" then
        CreateToggle("FPS Boost") CreateToggle("Anti Bee") CreateToggle("Players ESP")
        CreateToggle("Best Brainrot ESP") CreateToggle("Clone ESP") CreateToggle("Timer ESP") CreateToggle("Mines ESP")
    elseif CurrentTab == "Player" then
        CreateToggle("Anti Ragdoll") CreateToggle("Speed Boost") CreateToggle("Carpet Speed")
        CreateToggle("Infinite Jump") CreateToggle("Anti Turret") CreateToggle("Aimbot")
    elseif CurrentTab == "Utils" then
        CreateToggle("Admin Spammer") CreateToggle("Quick Admin Panel") CreateToggle("Command Cooldown")
        CreateToggle("Défense Panel") CreateToggle("Laser Cap Defence") CreateToggle("Intruder Alarm")
        CreateToggle("Unwalk") CreateToggle("Instant Reset") CreateToggle("Allow Friend")
    end
end

for i, tabName in ipairs(Tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.25, 0, 1, 0)
    btn.Position = UDim2.new((i-1)*0.25, 0, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.BackgroundTransparency = 0.3
    btn.Text = tabName
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextScaled = true
    btn.Parent = TabFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    btn.MouseButton1Click:Connect(function()
        CurrentTab = tabName
        UpdateTabs()
    end)
end

UpdateTabs()

-- Auto Activation
if ToggleStates["Server Actions"] then LoadServerActions() end
if ToggleStates["Speed Boost"] then ToggleSpeedBoost(true) end

-- Ouvrir/Fermer menu principal
MatButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

print("✅ MATHUB V1.0 chargé - Speed Menu draggable")
