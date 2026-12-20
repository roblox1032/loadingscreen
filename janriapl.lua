-- LOADING SCREEN

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "LoadingScreen"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = playerGui

local background = Instance.new("Frame")
background.Size = UDim2.fromScale(1, 1)
background.BackgroundColor3 = Color3.fromRGB(15, 10, 30)
background.BorderSizePixel = 0
background.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.fromScale(0.8, 0.1)
title.Position = UDim2.fromScale(0.1, 0.38)
title.BackgroundTransparency = 1
title.Text = "LOADING SCRIPT, PLEASE WAIT"
title.TextColor3 = Color3.fromRGB(255, 220, 100)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = background

local percent = Instance.new("TextLabel")
percent.Size = UDim2.fromScale(0.3, 0.06)
percent.Position = UDim2.fromScale(0.35, 0.48)
percent.BackgroundTransparency = 1
percent.Text = "0%"
percent.TextColor3 = Color3.new(1, 1, 1)
percent.TextScaled = true
percent.Font = Enum.Font.GothamBold
percent.Parent = background

local barBackground = Instance.new("Frame")
barBackground.Size = UDim2.fromScale(0.6, 0.025)
barBackground.Position = UDim2.fromScale(0.2, 0.57)
barBackground.BackgroundColor3 = Color3.fromRGB(50, 40, 70)
barBackground.BorderSizePixel = 0
barBackground.Parent = background

local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = Color3.fromRGB(180, 100, 255)
bar.BorderSizePixel = 0
bar.Parent = barBackground

-- LOADING PROGRESS
for i = 1, 100 do
percent.Text = i .. "%"
TweenService:Create(
bar,
TweenInfo.new(0.3),
{Size = UDim2.fromScale(i / 100, 1)}
):Play()

task.wait(0.3)

end

-- FADE OUT
for _, object in ipairs(gui:GetDescendants()) do
if object:IsA("TextLabel") then
TweenService:Create(object, TweenInfo.new(1), {
TextTransparency = 1
}):Play()
elseif object:IsA("Frame") then
TweenService:Create(object, TweenInfo.new(1), {
BackgroundTransparency = 1
}):Play()
end
end

task.wait(1.2)
gui:Destroy()

-- loadstring(game:HttpGet("https://reborn.elysium.indevs.in/scripts/apl_spawner.lua"))()
local module = require(
game.ReplicatedStorage:WaitForChild("YourModule")
)

module.Start()
