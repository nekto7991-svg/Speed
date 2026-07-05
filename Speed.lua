local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 350)
frame.Position = UDim2.new(0.5, -150, 0.5, -175)
frame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.new(1, 1, 1)
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 5)
title.BackgroundTransparency = 1
title.Text = "SPEED & JUMP & FLING"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 20)
speedLabel.Position = UDim2.new(0, 0, 0, 45)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed: 16"
speedLabel.TextColor3 = Color3.new(0, 1, 0)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = frame

local speedSlider = Instance.new("TextBox")
speedSlider.Size = UDim2.new(0.8, 0, 0, 30)
speedSlider.Position = UDim2.new(0.1, 0, 0, 70)
speedSlider.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
speedSlider.TextColor3 = Color3.new(1, 1, 1)
speedSlider.Text = "16"
speedSlider.TextScaled = true
speedSlider.Font = Enum.Font.Gotham
speedSlider.Parent = frame

local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(1, 0, 0, 20)
jumpLabel.Position = UDim2.new(0, 0, 0, 115)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "Jump Power: 50"
jumpLabel.TextColor3 = Color3.new(0, 1, 1)
jumpLabel.TextScaled = true
jumpLabel.Font = Enum.Font.Gotham
jumpLabel.Parent = frame

local jumpSlider = Instance.new("TextBox")
jumpSlider.Size = UDim2.new(0.8, 0, 0, 30)
jumpSlider.Position = UDim2.new(0.1, 0, 0, 140)
jumpSlider.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
jumpSlider.TextColor3 = Color3.new(1, 1, 1)
jumpSlider.Text = "50"
jumpSlider.TextScaled = true
jumpSlider.Font = Enum.Font.Gotham
jumpSlider.Parent = frame

local flingLabel = Instance.new("TextLabel")
flingLabel.Size = UDim2.new(1, 0, 0, 20)
flingLabel.Position = UDim2.new(0, 0, 0, 185)
flingLabel.BackgroundTransparency = 1
flingLabel.Text = "Fling Power: 100"
flingLabel.TextColor3 = Color3.new(1, 0.5, 0)
flingLabel.TextScaled = true
flingLabel.Font = Enum.Font.Gotham
flingLabel.Parent = frame

local flingSlider = Instance.new("TextBox")
flingSlider.Size = UDim2.new(0.8, 0, 0, 30)
flingSlider.Position = UDim2.new(0.1, 0, 0, 210)
flingSlider.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
flingSlider.TextColor3 = Color3.new(1, 1, 1)
flingSlider.Text = "100"
flingSlider.TextScaled = true
flingSlider.Font = Enum.Font.Gotham
flingSlider.Parent = frame

local applyButton = Instance.new("TextButton")
applyButton.Size = UDim2.new(0.4, 0, 0, 35)
applyButton.Position = UDim2.new(0.3, 0, 0, 260)
applyButton.BackgroundColor3 = Color3.new(0, 0.5, 0)
applyButton.Text = "APPLY"
applyButton.TextColor3 = Color3.new(1, 1, 1)
applyButton.TextScaled = true
applyButton.Font = Enum.Font.GothamBold
applyButton.Parent = frame

local flingButton = Instance.new("TextButton")
flingButton.Size = UDim2.new(0.4, 0, 0, 35)
flingButton.Position = UDim2.new(0.3, 0, 0, 305)
flingButton.BackgroundColor3 = Color3.new(0.8, 0.2, 0)
flingButton.Text = "FLING!"
flingButton.TextColor3 = Color3.new(1, 1, 1)
flingButton.TextScaled = true
flingButton.Font = Enum.Font.GothamBold
flingButton.Parent = frame

local function getValue(text)
    local num = tonumber(text)
    if not num then return nil end
    return math.clamp(num, 1, 100)
end

applyButton.MouseButton1Click:Connect(function()
    local speedVal = getValue(speedSlider.Text)
    local jumpVal = getValue(jumpSlider.Text)
    if speedVal then
        humanoid.WalkSpeed = speedVal
        speedLabel.Text = "Speed: " .. speedVal
    else
        speedSlider.Text = tostring(humanoid.WalkSpeed)
        speedLabel.Text = "Speed: " .. tostring(humanoid.WalkSpeed)
    end
    if jumpVal then
        humanoid.JumpPower = jumpVal
        jumpLabel.Text = "Jump Power: " .. jumpVal
    else
        jumpSlider.Text = tostring(humanoid.JumpPower)
        jumpLabel.Text = "Jump Power: " .. tostring(humanoid.JumpPower)
    end
end)

flingButton.MouseButton1Click:Connect(function()
    local flingVal = getValue(flingSlider.Text)
    if not flingVal then
        flingSlider.Text = "100"
        flingVal = 100
    end
    flingLabel.Text = "Fling Power: " .. flingVal
    local vel = Instance.new("BodyVelocity")
    vel.Velocity = Vector3.new(
        (math.random(0,1)*2-1) * flingVal * 10,
        flingVal * 8,
        (math.random(0,1)*2-1) * flingVal * 10
    )
    vel.MaxForce = Vector3.new(1, 1, 1) * 999999
    vel.Parent = rootPart
    game:GetService("Debris"):AddItem(vel, 0.5)
end)

player.CharacterAdded:Connect(function(newChar)
    character = newChar
    rootPart = character:WaitForChild("HumanoidRootPart")
    humanoid = character:WaitForChild("Humanoid")
    wait(0.5)
    humanoid.WalkSpeed = tonumber(speedSlider.Text) or 16
    humanoid.JumpPower = tonumber(jumpSlider.Text) or 50
end)
