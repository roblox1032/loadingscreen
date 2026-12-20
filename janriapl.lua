
--// ANIME PIXEL LEGENDS
--// ADVANCED SCRIPT LOADING SCREEN
--// Roblox LocalScript

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "AnimePixelAdvancedLoader"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.Parent = playerGui

--// COLORS
local Purple = Color3.fromRGB(155, 70, 255)
local Blue = Color3.fromRGB(70, 150, 255)
local White = Color3.fromRGB(245, 240, 255)

--// BACKGROUND
local background = Instance.new("Frame")
background.Size = UDim2.fromScale(1, 1)
background.BackgroundColor3 = Color3.fromRGB(7, 5, 18)
background.BorderSizePixel = 0
background.Parent = gui

local bgGradient = Instance.new("UIGradient")
bgGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 10, 60)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(7, 5, 18)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 10, 45))
})
bgGradient.Rotation = 45
bgGradient.Parent = background

--// ANIMATED BACKGROUND GRADIENT
task.spawn(function()
    while gui.Parent do
        TweenService:Create(
            bgGradient,
            TweenInfo.new(6, Enum.EasingStyle.Sine),
            {Rotation = 225}
        ):Play()
        task.wait(6)

        TweenService:Create(
            bgGradient,
            TweenInfo.new(6, Enum.EasingStyle.Sine),
            {Rotation = 45}
        ):Play()
        task.wait(6)
    end
end)

--// DECORATIVE TOP LINE
local topLine = Instance.new("Frame")
topLine.Size = UDim2.fromScale(0.7, 0.003)
topLine.Position = UDim2.fromScale(0.15, 0.16)
topLine.BackgroundColor3 = Purple
topLine.BorderSizePixel = 0
topLine.Parent = background

--// TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.fromScale(0.9, 0.12)
title.Position = UDim2.fromScale(0.05, 0.25)
title.BackgroundTransparency = 1
title.Text = "ANIME PIXEL LEGENDS"
title.TextColor3 = White
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = background

local titleStroke = Instance.new("UIStroke")
titleStroke.Color = Purple
titleStroke.Thickness = 1.5
titleStroke.Parent = title

--// SUBTITLE
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.fromScale(0.8, 0.04)
subtitle.Position = UDim2.fromScale(0.1, 0.38)
subtitle.BackgroundTransparency = 1
subtitle.Text = "AWAKEN YOUR INNER LEGEND"
subtitle.TextColor3 = Blue
subtitle.TextScaled = true
subtitle.Font = Enum.Font.GothamMedium
subtitle.Parent = background

--// LOADING SCRIPT TEXT
local scriptText = Instance.new("TextLabel")
scriptText.Size = UDim2.fromScale(0.85, 0.045)
scriptText.Position = UDim2.fromScale(0.075, 0.49)
scriptText.BackgroundTransparency = 1
scriptText.Text = "LOADING SCRIPT, PLEASE WAIT"
scriptText.TextColor3 = White
scriptText.TextScaled = true
scriptText.Font = Enum.Font.GothamBold
scriptText.Parent = background

--// BLINKING ANIMATION
task.spawn(function()
    local dots = {"", ".", "..", "..."}
    local index = 1

    while gui.Parent do
        scriptText.Text = "LOADING SCRIPT, PLEASE WAIT" .. dots[index]
        index = index % #dots + 1
        task.wait(0.4)
    end
end)

--// LOADING BAR BACKGROUND
local barBG = Instance.new("Frame")
barBG.Size = UDim2.fromScale(0.65, 0.018)
barBG.Position = UDim2.fromScale(0.175, 0.59)
barBG.BackgroundColor3 = Color3.fromRGB(35, 25, 55)
barBG.BorderSizePixel = 0
barBG.Parent = background

Instance.new("UICorner", barBG).CornerRadius = UDim.new(1, 0)

--// LOADING BAR
local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = Purple
bar.BorderSizePixel = 0
bar.Parent = barBG

Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

local barGradient = Instance.new("UIGradient")
barGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Purple),
    ColorSequenceKeypoint.new(1, Blue)
})
barGradient.Parent = bar

--// GLOW
local glow = Instance.new("UIStroke")
glow.Color = Color3.fromRGB(190, 130, 255)
glow.Thickness = 2
glow.Parent = bar

--// PERCENTAGE
local percentage = Instance.new("TextLabel")
percentage.Size = UDim2.fromScale(0.4, 0.05)
percentage.Position = UDim2.fromScale(0.3, 0.63)
percentage.BackgroundTransparency = 1
percentage.Text = "0%"
percentage.TextColor3 = White
percentage.TextScaled = true
percentage.Font = Enum.Font.GothamBlack
percentage.Parent = background

--// STATUS
local status = Instance.new("TextLabel")
status.Size = UDim2.fromScale(0.8, 0.035)
status.Position = UDim2.fromScale(0.1, 0.71)
status.BackgroundTransparency = 1
status.Text = "INITIALIZING SYSTEM..."
status.TextColor3 = Color3.fromRGB(160, 140, 200)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = background

--// PIXEL PARTICLES
for i = 1, 45 do
    local pixel = Instance.new("Frame")
    local size = math.random(3, 7)

    pixel.Size = UDim2.fromOffset(size, size)
    pixel.Position = UDim2.fromScale(
        math.random(),
        math.random()
    )
    pixel.BackgroundColor3 = i % 2 == 0 and Purple or Blue
    pixel.BackgroundTransparency = 0.3
    pixel.BorderSizePixel = 0
    pixel.Parent = background

    task.spawn(function()
        while gui.Parent do
            local tween = TweenService:Create(
                pixel,
                TweenInfo.new(
                    math.random(3, 7),
                    Enum.EasingStyle.Sine,
                    Enum.EasingDirection.InOut
                ),
                {
                    Position = UDim2.fromScale(
                        math.random(),
                        math.random()
                    ),
                    BackgroundTransparency = 0.8
                }
            )

            tween:Play()
            tween.Completed:Wait()

            pixel.BackgroundTransparency = 0.3
        end
    end)
end

--// LOADING PROGRESS
local messages = {
    "INITIALIZING SYSTEM...",
    "LOADING GAME ASSETS...",
    "PREPARING ENVIRONMENT...",
    "LOADING SCRIPT MODULES...",
    "CONNECTING COMPONENTS...",
    "FINALIZING..."
}

for i = 1, 100 do

    percentage.Text = i .. "%"

    local messageIndex = math.min(
        math.floor((i - 1) / 17) + 1,
        #messages
    )

    status.Text = messages[messageIndex]

    TweenService:Create(
        bar,
        TweenInfo.new(0.08, Enum.EasingStyle.Quad),
        {
            Size = UDim2.fromScale(i / 100, 1)
        }
    ):Play()

    task.wait(0.04)
end

--// COMPLETE
percentage.Text = "100%"
status.Text = "SCRIPT LOADED SUCCESSFULLY!"

scriptText.Text = "WELCOME TO ANIME PIXEL LEGENDS"

task.wait(1.5)

--// FADE OUT
for _, object in ipairs(background:GetDescendants()) do
    if object:IsA("TextLabel") then
        TweenService:Create(
            object,
            TweenInfo.new(1),
            {TextTransparency = 1}
        ):Play()

    elseif object:IsA("Frame") then
        TweenService:Create(
            object,
            TweenInfo.new(1),
            {BackgroundTransparency = 1}
        ):Play()

    elseif object:IsA("UIStroke") then
        TweenService:Create(
            object,
            TweenInfo.new(1),
            {Transparency = 1}
        ):Play()
    end
end

TweenService:Create(
    background,
    TweenInfo.new(1),
    {BackgroundTransparency = 1}
):Play()

task.wait(1.2)
gui:Destroy()
