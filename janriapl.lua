
--==================================================
-- ANIME PIXEL LEGENDS LOADING SCREEN
-- 30 SECOND LOADING
-- Roblox LocalScript
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- SETTINGS
local DURATION = 30

-- COLORS
local GOLD = Color3.fromRGB(255, 205, 55)
local PURPLE = Color3.fromRGB(48, 35, 105)
local DARK = Color3.fromRGB(20, 15, 45)
local WHITE = Color3.fromRGB(255, 255, 255)

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "PixelLegendsLoading"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = playerGui

-- BACKGROUND
local background = Instance.new("Frame")
background.Size = UDim2.fromScale(1, 1)
background.BackgroundColor3 = DARK
background.BorderSizePixel = 0
background.Parent = gui

-- MAIN PANEL
local panel = Instance.new("Frame")
panel.Size = UDim2.fromScale(0.75, 0.42)
panel.Position = UDim2.fromScale(0.125, 0.29)
panel.BackgroundColor3 = PURPLE
panel.BorderSizePixel = 0
panel.Parent = background

local border = Instance.new("UIStroke")
border.Color = GOLD
border.Thickness = 5
border.Parent = panel

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.fromScale(0.7, 0.2)
header.Position = UDim2.fromScale(0.15, -0.08)
header.BackgroundColor3 = GOLD
header.BorderSizePixel = 4
header.BorderColor3 = DARK
header.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.fromScale(1, 1)
title.BackgroundTransparency = 1
title.Text = "PIXEL LEGENDS"
title.TextColor3 = DARK
title.TextScaled = true
title.Font = Enum.Font.Arcade
title.Parent = header

-- TITLE
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.fromScale(0.9, 0.13)
subtitle.Position = UDim2.fromScale(0.05, 0.2)
subtitle.BackgroundTransparency = 1
subtitle.Text = "LOADING SCRIPT, PLEASE WAIT"
subtitle.TextColor3 = WHITE
subtitle.TextScaled = true
subtitle.Font = Enum.Font.Arcade
subtitle.Parent = panel

-- PROGRESS BACKGROUND
local barBackground = Instance.new("Frame")
barBackground.Size = UDim2.fromScale(0.88, 0.13)
barBackground.Position = UDim2.fromScale(0.06, 0.48)
barBackground.BackgroundColor3 = DARK
barBackground.BorderSizePixel = 3
barBackground.BorderColor3 = GOLD
barBackground.ClipsDescendants = true
barBackground.Parent = panel

-- PROGRESS BAR
local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = GOLD
bar.BorderSizePixel = 0
bar.Parent = barBackground

-- PERCENTAGE
local percentage = Instance.new("TextLabel")
percentage.Size = UDim2.fromScale(0.9, 0.12)
percentage.Position = UDim2.fromScale(0.05, 0.65)
percentage.BackgroundTransparency = 1
percentage.Text = "0%"
percentage.TextColor3 = GOLD
percentage.TextScaled = true
percentage.Font = Enum.Font.Arcade
percentage.Parent = panel

-- STATUS
local status = Instance.new("TextLabel")
status.Size = UDim2.fromScale(0.9, 0.1)
status.Position = UDim2.fromScale(0.05, 0.82)
status.BackgroundTransparency = 1
status.Text = "INITIALIZING..."
status.TextColor3 = WHITE
status.TextScaled = true
status.Font = Enum.Font.Arcade
status.Parent = panel

-- LOADING MESSAGES
local messages = {
    "INITIALIZING SYSTEM...",
    "LOADING GAME ASSETS...",
    "PREPARING ENVIRONMENT...",
    "LOADING SCRIPT MODULES...",
    "CONNECTING COMPONENTS...",
    "OPTIMIZING PERFORMANCE...",
    "FINALIZING..."
}

-- FADE IN
panel.Size = UDim2.fromScale(0, 0)

TweenService:Create(
    panel,
    TweenInfo.new(0.7, Enum.EasingStyle.Back),
    {Size = UDim2.fromScale(0.75, 0.42)}
):Play()

task.wait(0.8)

-- 30 SECOND LOADING
local startTime = os.clock()

while true do

    local elapsed = os.clock() - startTime
    local progress = math.clamp(elapsed / DURATION, 0, 1)

    local percent = math.floor(progress * 100)

    percentage.Text = percent .. "%"

    local messageIndex = math.min(
        math.floor(progress * #messages) + 1,
        #messages
    )

    status.Text = messages[messageIndex]

    TweenService:Create(
        bar,
        TweenInfo.new(0.12),
        {Size = UDim2.fromScale(progress, 1)}
    ):Play()

    if progress >= 1 then
        break
    end

    task.wait(0.1)
end

-- COMPLETED
percentage.Text = "100%"
status.Text = "LOADING COMPLETE!"
subtitle.Text = "WELCOME TO PIXEL LEGENDS"

task.wait(1.5)

-- FADE OUT
for _, object in ipairs(gui:GetDescendants()) do

    if object:IsA("Frame") then

        TweenService:Create(
            object,
            TweenInfo.new(0.7),
            {BackgroundTransparency = 1}
        ):Play()

    elseif object:IsA("TextLabel") then

        TweenService:Create(
            object,
            TweenInfo.new(0.7),
            {TextTransparency = 1}
        ):Play()

    elseif object:IsA("UIStroke") then

        TweenService:Create(
            object,
            TweenInfo.new(0.7),
            {Transparency = 1}
        ):Play()
    end
end

task.wait(0.8)
gui:Destroy()

print("LOADING SCREEN FINISHED")
