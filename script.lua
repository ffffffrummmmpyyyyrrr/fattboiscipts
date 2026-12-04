-- LocalScript | Roblox | Client-side | FATBOI v2 (complete)

local Players             = game:GetService("Players")
local UserInputService    = game:GetService("UserInputService")
local RunService          = game:GetService("RunService")
local TweenService        = game:GetService("TweenService")
local Lighting            = game:GetService("Lighting")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ===================== THEME =====================
local WHITE = Color3.fromRGB(255,255,255)
local GREY  = Color3.fromRGB(150,150,150)
local DGREY = Color3.fromRGB(90,90,90)
local DARK  = Color3.fromRGB(8,8,8)
local PANEL = Color3.fromRGB(16,16,16)
local BTN   = Color3.fromRGB(26,26,26)
local BTN_H = Color3.fromRGB(36,36,36)
local TRACK = Color3.fromRGB(45,45,45)
local FILL  = Color3.fromRGB(240,240,240)
local RED   = Color3.fromRGB(220,60,60)

-- ===================== STATE =====================
local State = {
    flyEnabled = false, speedEnabled = false,
    flySpeed = 80, walkSpeed = 50,
    jumpEnabled = false, jumpPower = 100,
    noclip = false, fullbright = false,
    autoClick = false, hitbox = false,
}

-- ===================== HELPERS =====================
local function getChar()
    local char = player.Character
    if not char then return nil end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hrp and hum then return char, hrp, hum end
    return nil
end

-- ===================== ROOT =====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "fatboi"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

-- ===================== REOPEN BUTTON =====================
local reopenBtn = Instance.new("TextButton")
reopenBtn.Name = "FATBOI_Open"
reopenBtn.Size = UDim2.new(0, 110, 0, 34)
reopenBtn.Position = UDim2.new(0.5, -55, 0, 8)
reopenBtn.BackgroundColor3 = PANEL
reopenBtn.Text = "⚡ FATBOI"
reopenBtn.Font = Enum.Font.GothamBold
reopenBtn.TextSize = 13
reopenBtn.TextColor3 = WHITE
reopenBtn.AutoButtonColor = false
reopenBtn.Visible = false
reopenBtn.ZIndex = 999
reopenBtn.Parent = screenGui
Instance.new("UICorner", reopenBtn).CornerRadius = UDim.new(1, 0)

local reopenStroke = Instance.new("UIStroke")
reopenStroke.Color = WHITE
reopenStroke.Thickness = 1.2
reopenStroke.Transparency = 0.3
reopenStroke.Parent = reopenBtn

task.spawn(function()
    while reopenBtn.Parent do
        TweenService:Create(reopenStroke, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Transparency = 0.8}):Play()
        task.wait(1.4)
        TweenService:Create(reopenStroke, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Transparency = 0.15}):Play()
        task.wait(1.4)
    end
end)

reopenBtn.MouseEnter:Connect(function()
    TweenService:Create(reopenBtn, TweenInfo.new(0.2), {BackgroundColor3 = BTN_H}):Play()
end)
reopenBtn.MouseLeave:Connect(function()
    TweenService:Create(reopenBtn, TweenInfo.new(0.2), {BackgroundColor3 = PANEL}):Play()
end)

-- ===================== MAIN WINDOW =====================
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 360, 0, 440)
main.Position = UDim2.new(0.5, -180, 0.5, -220)
main.BackgroundColor3 = PANEL
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
main.Visible = true
main.Parent = screenGui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = WHITE
mainStroke.Thickness = 1.2
mainStroke.Transparency = 0.35
mainStroke.Parent = main

task.spawn(function()
    while main.Parent do
        TweenService:Create(mainStroke, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Transparency = 0.75}):Play()
        task.wait(1.6)
        TweenService:Create(mainStroke, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Transparency = 0.2}):Play()
        task.wait(1.6)
    end
end)

local mainGrad = Instance.new("UIGradient")
mainGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22,22,22)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10,10,10)),
}
mainGrad.Rotation = 135
mainGrad.Parent = main

-- ===================== HEADER =====================
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 54)
header.BackgroundTransparency = 1
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 32)
title.Position = UDim2.new(0, 20, 0, 10)
title.BackgroundTransparency = 1
title.Text = "FATBOI"
title.Font = Enum.Font.GothamBlack
title.TextSize = 24
title.TextColor3 = WHITE
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local titleGrad = Instance.new("UIGradient")
titleGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, WHITE),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(130,130,130)),
    ColorSequenceKeypoint.new(1, WHITE),
}
titleGrad.Rotation = 90
titleGrad.Parent = title

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -80, 0, 14)
subtitle.Position = UDim2.new(0, 20, 0, 38)
subtitle.BackgroundTransparency = 1
subtitle.Text = "fly · speed · extras"
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.TextColor3 = DGREY
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local accent = Instance.new("Frame")
accent.Size = UDim2.new(1, -40, 0, 2)
accent.Position = UDim2.new(0, 20, 0, 54)
accent.BackgroundColor3 = WHITE
accent.BorderSizePixel = 0
accent.Parent = main
local accentGrad = Instance.new("UIGradient")
accentGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, WHITE),
    ColorSequenceKeypoint.new(0.5, DGREY),
    ColorSequenceKeypoint.new(1, WHITE),
}
accentGrad.Parent = accent

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -40, 0, 12)
closeBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
closeBtn.Text = "✕"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.TextColor3 = RED
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 5
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
local closeStroke = Instance.new("UIStroke")
closeStroke.Color = Color3.fromRGB(80,40,40)
closeStroke.Thickness = 1
closeStroke.Parent = closeBtn
closeBtn.MouseEnter:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = RED}):Play()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {TextColor3 = WHITE}):Play()
end)
closeBtn.MouseLeave:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(40,40,40)}):Play()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {TextColor3 = RED}):Play()
end)

-- drag
local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                                  startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ===================== TABS / CONTENT / FOOTER =====================
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -30, 0, 38)
tabBar.Position = UDim2.new(0, 15, 0, 64)
tabBar.BackgroundColor3 = Color3.fromRGB(22,22,22)
tabBar.BorderSizePixel = 0
tabBar.Parent = main
Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 9)
local tabBarStroke = Instance.new("UIStroke")
tabBarStroke.Color = Color3.fromRGB(50,50,50)
tabBarStroke.Thickness = 1
tabBarStroke.Parent = tabBar

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -30, 1, -150)
content.Position = UDim2.new(0, 15, 0, 112)
content.BackgroundTransparency = 1
content.ClipsDescendants = true
content.Parent = main

local footer = Instance.new("Frame")
footer.Size = UDim2.new(1, -30, 0, 30)
footer.Position = UDim2.new(0, 15, 1, -40)
footer.BackgroundColor3 = Color3.fromRGB(12,12,12)
footer.BorderSizePixel = 0
footer.Parent = main
Instance.new("UICorner", footer).CornerRadius = UDim.new(0, 8)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 1, 0)
status.Position = UDim2.new(0, 10, 0, 0)
status.BackgroundTransparency = 1
status.Text = "READY"
status.Font = Enum.Font.GothamBold
status.TextSize = 10
status.TextColor3 = WHITE
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = footer

local statusDot = Instance.new("Frame")
statusDot.Size = UDim2.new(0, 7, 0, 7)
statusDot.Position = UDim2.new(1, -18, 0.5, -3.5)
statusDot.BackgroundColor3 = WHITE
statusDot.BorderSizePixel = 0
statusDot.Parent = footer
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)
task.spawn(function()
    while statusDot.Parent do
        TweenService:Create(statusDot, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {BackgroundTransparency = 0.7}):Play()
        task.wait(0.9)
        TweenService:Create(statusDot, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {BackgroundTransparency = 0}):Play()
        task.wait(0.9)
    end
end)

-- ===================== WIDGETS =====================
local function makeToggle(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 44)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = BTN
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(60,60,60)
    s.Thickness = 1
    s.Parent = btn

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Position = UDim2.new(0, 14, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 14
    label.TextColor3 = Color3.fromRGB(220,220,220)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = btn

    local track = Instance.new("Frame")
    track.Size = UDim2.new(0, 36, 0, 18)
    track.Position = UDim2.new(1, -48, 0.5, -9)
    track.BackgroundColor3 = TRACK
    track.BorderSizePixel = 0
    track.Parent = btn
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 13, 0, 13)
    knob.Position = UDim2.new(0, 3, 0.5, -6.5)
    knob.BackgroundColor3 = Color3.fromRGB(150,150,150)
    knob.BorderSizePixel = 0
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local on = false
    local function setVisual()
        TweenService:Create(btn, TweenInfo.new(0.16), {BackgroundColor3 = on and BTN_H or BTN}):Play()
        TweenService:Create(s, TweenInfo.new(0.16), {Color = on and WHITE or Color3.fromRGB(60,60,60)}):Play()
        TweenService:Create(track, TweenInfo.new(0.16), {BackgroundColor3 = on and WHITE or TRACK}):Play()
        TweenService:Create(knob, TweenInfo.new(0.16), {
            Position = on and UDim2.new(1, -16, 0.5, -6.5) or UDim2.new(0, 3, 0.5, -6.5),
            BackgroundColor3 = on and DARK or Color3.fromRGB(150,150,150),
        }):Play()
    end
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = BTN_H}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = on and BTN_H or BTN}):Play()
    end)
    btn.MouseButton1Click:Connect(function()
        on = not on
        setVisual()
        if callback then callback(on) end
    end)
    setVisual()
    return btn
end

local function makeSlider(parent, titleText, yPos, minV, maxV, defaultV, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 58)
    container.Position = UDim2.new(0, 0, 0, yPos)
    container.BackgroundColor3 = BTN
    container.BorderSizePixel = 0
    container.Parent = parent
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 9)
    local cs = Instance.new("UIStroke")
    cs.Color = Color3.fromRGB(60,60,60)
    cs.Thickness = 1
    cs.Parent = container

    local tLabel = Instance.new("TextLabel")
    tLabel.Size = UDim2.new(0.6, 0, 0, 20)
    tLabel.Position = UDim2.new(0, 12, 0, 5)
    tLabel.BackgroundTransparency = 1
    tLabel.Text = titleText
    tLabel.Font = Enum.Font.GothamMedium
    tLabel.TextSize = 12
    tLabel.TextColor3 = Color3.fromRGB(210,210,210)
    tLabel.TextXAlignment = Enum.TextXAlignment.Left
    tLabel.Parent = container

    local vLabel = Instance.new("TextLabel")
    vLabel.Size = UDim2.new(0.4, -12, 0, 20)
    vLabel.Position = UDim2.new(0.6, 0, 0, 5)
    vLabel.BackgroundTransparency = 1
    vLabel.Text = tostring(defaultV)
    vLabel.Font = Enum.Font.GothamBold
    vLabel.TextSize = 12
    vLabel.TextColor3 = WHITE
    vLabel.TextXAlignment = Enum.TextXAlignment.Right
    vLabel.Parent = container

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -24, 0, 7)
    track.Position = UDim2.new(0, 12, 0, 34)
    track.BackgroundColor3 = TRACK
    track.BorderSizePixel = 0
    track.ClipsDescendants = false
    track.Parent = container
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = FILL
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, -8, 0.5, -8)
    knob.BackgroundColor3 = WHITE
    knob.BorderSizePixel = 0
    knob.ZIndex = 2
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local kStroke = Instance.new("UIStroke")
    kStroke.Color = Color3.fromRGB(0,0,0)
    kStroke.Thickness = 1.5
    kStroke.Parent = knob

    local hit = Instance.new("TextButton")
    hit.Size = UDim2.new(1, 24, 0, 26)
    hit.Position = UDim2.new(0, -12, 0.5, -13)
    hit.BackgroundTransparency = 1
    hit.Text = ""
    hit.ZIndex = 3
    hit.Parent = track

    local value = defaultV
    local function setVisual()
        local alpha = (value - minV) / (maxV - minV)
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, -8, 0.5, -8)
        vLabel.Text = tostring(math.floor(value))
    end
    setVisual()

    local draggingSlider = false
    local function updateFromInput(input)
        local relX = math.clamp(input.Position.X - track.AbsolutePosition.X, 0, track.AbsoluteSize.X)
        local alpha = relX / math.max(track.AbsoluteSize.X, 1)
        value = math.floor(minV + alpha * (maxV - minV))
        setVisual()
        if callback then callback(value) end
    end
    hit.MouseButton1Down:Connect(function() draggingSlider = true end)
    UserInputService.InputChanged:Connect(function(input)
        if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromInput(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = false
        end
    end)

    return container
end

-- ===================== FEATURES: MAIN =====================
local flyBV, flyBG, flyConn
local flyKeys = {}
local flyInputA, flyInputB

local function stopFly()
    if flyConn then flyConn:Disconnect(); flyConn = nil end
    if flyBV then flyBV:Destroy(); flyBV = nil end
    if flyBG then flyBG:Destroy(); flyBG = nil end
    if flyInputA then flyInputA:Disconnect(); flyInputA = nil end
    if flyInputB then flyInputB:Disconnect(); flyInputB = nil end
    table.clear(flyKeys)
end

local function startFly(hrp)
    stopFly()
    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(1e5,1e5,1e5)
    flyBV.Velocity = Vector3.zero
    flyBV.Parent = hrp
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e5,1e5,1e5)
    flyBG.P = 1000
    flyBG.D = 50
    flyBG.CFrame = hrp.CFrame
    flyBG.Parent = hrp

    flyConn = RunService.RenderStepped:Connect(function()
        local cam = workspace.CurrentCamera
        if not cam or not flyBV or not flyBV.Parent then return end
        local move = Vector3.zero
        if flyKeys[Enum.KeyCode.W] then move += cam.CFrame.LookVector end
        if flyKeys[Enum.KeyCode.S] then move -= cam.CFrame.LookVector end
        if flyKeys[Enum.KeyCode.A] then move -= cam.CFrame.RightVector end
        if flyKeys[Enum.KeyCode.D] then move += cam.CFrame.RightVector end
        if flyKeys[Enum.KeyCode.Space] then move += Vector3.yAxis end
        if flyKeys[Enum.KeyCode.LeftControl] then move -= Vector3.yAxis end
        if move.Magnitude > 0 then move = move.Unit * State.flySpeed end
        flyBV.Velocity = move
        flyBG.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
    end)

    flyInputA = UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        flyKeys[input.KeyCode] = true
    end)
    flyInputB = UserInputService.InputEnded:Connect(function(input)
        flyKeys[input.KeyCode] = nil
    end)
end

local function setFly(on)
    State.flyEnabled = on
    if on then
        local _, hrp = getChar()
        if hrp then startFly(hrp) end
        status.Text = "FLY ON"
    else
        stopFly()
        status.Text = "FLY OFF"
    end
end

local function applyWalk()
    local _, _, hum = getChar()
    if hum then hum.WalkSpeed = State.walkSpeed end
end

local function setSpeed(on)
    State.speedEnabled = on
    if on then
        applyWalk()
        status.Text = "SPEED ON (" .. math.floor(State.walkSpeed) .. ")"
    else
        local _, _, hum = getChar()
        if hum then hum.WalkSpeed = 16 end
        status.Text = "SPEED OFF"
    end
end

-- ===================== FEATURES: COMBAT =====================
local function setAutoClick(on)
    State.autoClick = on
    if on then
        task.spawn(function()
            while State.autoClick do
                pcall(function()
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                end)
                task.wait(0.1)
            end
        end)
    end
    status.Text = on and "AUTOCLICK ON" or "AUTOCLICK OFF"
end

local function setHitbox(on)
    State.hitbox = on
    if on then
        task.spawn(function()
            while State.hitbox do
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= player and p.Character then
                        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then hrp.Size = Vector3.new(20,20,20) end
                    end
                end
                task.wait(0.2)
            end
        end)
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then hrp.Size = Vector3.new(2,2,1) end
            end
        end
    end
    status.Text = on and "HITBOX ON" or "HITBOX OFF"
end

-- ===================== FEATURES: RAGE =====================
local function applyJump()
    local _, _, hum = getChar()
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = State.jumpEnabled and State.jumpPower or 50
    end
end

local function setJump(on)
    State.jumpEnabled = on
    applyJump()
    status.Text = on and ("JUMP ON (" .. math.floor(State.jumpPower) .. ")") or "JUMP OFF"
end

local noclipConn
local function setNoclip(on)
    State.noclip = on
    if on then
        noclipConn = RunService.Stepped:Connect(function()
            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
    end
    status.Text = on and "NOCLIP ON" or "NOCLIP OFF"
end

-- ===================== FEATURES: MISC =====================
local origLighting = {}
local function setFullbright(on)
    State.fullbright = on
    if on then
        origLighting = {
            Brightness = Lighting.Brightness,
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            FogEnd = Lighting.FogEnd,
            ClockTime = Lighting.ClockTime,
        }
        Lighting.Brightness = 2
        Lighting.Ambient = Color3.fromRGB(180,180,180)
        Lighting.OutdoorAmbient = Color3.fromRGB(180,180,180)
        Lighting.FogEnd = 1e6
        Lighting.ClockTime = 12
    else
        for k, v in pairs(origLighting) do Lighting[k] = v end
    end
    status.Text = on and "FULLBRIGHT ON" or "FULLBRIGHT OFF"
end

-- ===================== TAB BUILD =====================
local categories = {"Main", "Combat", "Rage", "Misc"}
local tabButtons = {}
local pages = {}
local currentTab = "Main"

for i, name in ipairs(categories) do
    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.Position = UDim2.new(0, 0, 0, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = WHITE
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = content
    pages[name] = page

    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(1/#categories, -4, 1, -8)
    tab.Position = UDim2.new((i-1)/#categories, 2, 0, 4)
    tab.BackgroundColor3 = Color3.fromRGB(30,30,30)
    tab.Text = name
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 12
    tab.TextColor3 = Color3.fromRGB(180,180,180)
    tab.AutoButtonColor = false
    tab.Parent = tabBar
    Instance.new("UICorner", tab).CornerRadius = UDim.new(0, 6)
    table.insert(tabButtons, {btn = tab, name = name})

    tab.MouseButton1Click:Connect(function()
        currentTab = name
        for _, t in ipairs(tabButtons) do
            local active = t.name == name
            TweenService:Create(t.btn, TweenInfo.new(0.15), {
                BackgroundColor3 = active and WHITE or Color3.fromRGB(30,30,30),
                TextColor3 = active and DARK or Color3.fromRGB(180,180,180),
            }):Play()
            pages[t.name].Visible = active
        end
    end)
end

for _, t in ipairs(tabButtons) do
    local active = t.name == currentTab
    t.btn.BackgroundColor3 = active and WHITE or Color3.fromRGB(30,30,30)
    t.btn.TextColor3 = active and DARK or Color3.fromRGB(180,180,180)
    pages[t.name].Visible = active
end

-- ===================== POPULATE: MAIN =====================
do
    local y = 6
    makeToggle(pages.Main, "✈   Fly", y, setFly); y = y + 50
    makeSlider(pages.Main, "Fly Speed", y, 10, 300, State.flySpeed, function(v) State.flySpeed = v end); y = y + 64
    makeToggle(pages.Main, "💨   Walkspeed", y, setSpeed); y = y + 50
    makeSlider(pages.Main, "Walkspeed", y, 16, 300, State.walkSpeed, function(v)
        State.walkSpeed = v
        if State.speedEnabled then applyWalk() end
    end); y = y + 64
    pages.Main.CanvasSize = UDim2.new(0, 0, 0, y + 10)
end

-- ===================== POPULATE: COMBAT =====================
do
    local y = 6
    makeToggle(pages.Combat, "🖱   Auto-Clicker", y, setAutoClick); y = y + 50
    makeToggle(pages.Combat, "📦   Hitbox Expander", y, setHitbox); y = y + 50
    pages.Combat.CanvasSize = UDim2.new(0, 0, 0, y + 10)
end

-- ===================== POPULATE: RAGE =====================
do
    local y = 6
    makeToggle(pages.Rage, "🚀   Jump Power", y, setJump); y = y + 50
    makeSlider(pages.Rage, "Jump Power", y, 50, 500, State.jumpPower, function(v)
        State.jumpPower = v
        if State.jumpEnabled then applyJump() end
    end); y = y + 64
    makeToggle(pages.Rage, "👻   Noclip", y, setNoclip); y = y + 50
    pages.Rage.CanvasSize = UDim2.new(0, 0, 0, y + 10)
end

-- ===================== POPULATE: MISC =====================
do
    local y = 6
    makeToggle(pages.Misc, "☀   Fullbright", y, setFullbright); y = y + 50
    pages.Misc.CanvasSize = UDim2.new(0, 0, 0, y + 10)
end

-- ===================== RESPAWN =====================
player.CharacterAdded:Connect(function(char)
    char:WaitForChild("Humanoid")
    task.wait(0.2)
    if State.flyEnabled then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then startFly(hrp) end
    end
    if State.speedEnabled then applyWalk() end
    if State.jumpEnabled then applyJump() end
end)

-- ===================== CLOSE / REOPEN =====================
-- ===================== CLOSE / REOPEN =====================
closeBtn.MouseButton1Click:Connect(function()
    if State.flyEnabled then setFly(false) end
    if State.speedEnabled then setSpeed(false) end
    if State.jumpEnabled then setJump(false) end
    if State.noclip then setNoclip(false) end
    if State.fullbright then setFullbright(false) end
    State.autoClick = false
    State.hitbox = false
    main.Visible = false
    reopenBtn.Visible = true
end)

reopenBtn.MouseButton1Click:Connect(function()
    main.Visible = true
    reopenBtn.Visible = false
end)

main.Visible = true
reopenBtn.Visible = false
    -- turn off active features so nothing keeps running while
