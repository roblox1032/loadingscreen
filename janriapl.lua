--==================================================
-- ANIME PIXEL LEGENDS
-- ADVANCED ANIMATED LOADING SCREEN
-- 60 SECOND LOADING
-- ROBLOX LOCAL SCRIPT
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- SETTINGS
local DURATION = 60
local running = true

-- GAME AUDIO MUTE SYSTEM
local originalGroups = {}

local muteGroup = Instance.new("SoundGroup")
muteGroup.Name = "LoadingMuteGroup"
muteGroup.Volume = 0
muteGroup.Parent = SoundService

local musicGroup = Instance.new("SoundGroup")
musicGroup.Name = "LoadingMusicGroup"
musicGroup.Volume = 1
musicGroup.Parent = SoundService

local function muteSound(sound)
    if sound:IsA("Sound")
    and sound.Name ~= "ChillLoadingMusic"
    and sound.Name ~= "MockingLaugh" then

        if originalGroups[sound] == nil then
            originalGroups[sound] = sound.SoundGroup
        end

        sound.SoundGroup = muteGroup
    end
end

for _, sound in ipairs(game:GetDescendants()) do
    muteSound(sound)
end

local soundConnection = game.DescendantAdded:Connect(muteSound)

-- CHILL MUSIC
local chillMusic = Instance.new("Sound")
chillMusic.Name = "ChillLoadingMusic"
chillMusic.SoundId = "rbxassetid://9043887091"
chillMusic.Volume = 0.25
chillMusic.SoundGroup = musicGroup
chillMusic.Looped = true
chillMusic.Parent = SoundService
chillMusic:Play()

-- COLORS
local GOLD = Color3.fromRGB(255, 205, 55)
local PURPLE = Color3.fromRGB(105, 55, 220)
local DARK = Color3.fromRGB(13, 9, 32)
local WHITE = Color3.fromRGB(255, 255, 255)
local LIGHT_PURPLE = Color3.fromRGB(180, 130, 255)

-- CLEAN OLD GUI
local old = playerGui:FindFirstChild("PixelLegendsLoading")
if old then old:Destroy() end

-- MAIN GUI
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

local bgGradient = Instance.new("UIGradient")
bgGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, DARK),
ColorSequenceKeypoint.new(0.5, PURPLE),
ColorSequenceKeypoint.new(1, DARK)
})
bgGradient.Rotation = 45
bgGradient.Parent = background

-- BACKGROUND ANIMATION
task.spawn(function()
while running do
TweenService:Create(
bgGradient,
TweenInfo.new(5, Enum.EasingStyle.Sine),
{Rotation = bgGradient.Rotation + 180}
):Play()
task.wait(5)
end
end)

-- PARTICLE CONTAINER
local particles = Instance.new("Frame")
particles.Size = UDim2.fromScale(1, 1)
particles.BackgroundTransparency = 1
particles.ClipsDescendants = true
particles.Parent = background

-- PIXEL PARTICLES
task.spawn(function()
while running do
local particle = Instance.new("Frame")
local size = math.random(3, 8)

particle.Size = UDim2.fromOffset(size, size)
particle.Position = UDim2.fromScale(
math.random(),
1.1
)
particle.BackgroundColor3 =
math.random(1, 2) == 1 and GOLD or LIGHT_PURPLE
particle.BorderSizePixel = 0
particle.BackgroundTransparency = 0.2
particle.Parent = particles

TweenService:Create(
particle,
TweenInfo.new(
math.random(3, 6),
Enum.EasingStyle.Linear
),
{
Position = UDim2.fromScale(
particle.Position.X.Scale,
-0.1
),
BackgroundTransparency = 1
}
):Play()

Debris:AddItem(particle, 7)
task.wait(0.2)

end

end)

-- MAIN PANEL
local panel = Instance.new("Frame")
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Size = UDim2.fromScale(0.82, 0.52)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.BackgroundColor3 = DARK
panel.BackgroundTransparency = 0.08
panel.BorderSizePixel = 0
panel.Parent = background

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(290, 260)
sizeLimit.MaxSize = Vector2.new(750, 450)
sizeLimit.Parent = panel

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = panel

-- NEON BORDER
local border = Instance.new("UIStroke")
border.Color = GOLD
border.Thickness = 3
border.Parent = panel

task.spawn(function()
while running do
TweenService:Create(
border,
TweenInfo.new(1, Enum.EasingStyle.Sine),
{Color = LIGHT_PURPLE}
):Play()
task.wait(1)

TweenService:Create(
border,
TweenInfo.new(1, Enum.EasingStyle.Sine),
{Color = GOLD}
):Play()
task.wait(1)
end

end)

-- TOP DECORATION
local topLine = Instance.new("Frame")
topLine.Size = UDim2.fromScale(0.7, 0.008)
topLine.Position = UDim2.fromScale(0.15, 0.06)
topLine.BackgroundColor3 = GOLD
topLine.BorderSizePixel = 0
topLine.Parent = panel

-- LOGO
local logo = Instance.new("TextLabel")
logo.Size = UDim2.fromScale(0.2, 0.19)
logo.Position = UDim2.fromScale(0.4, 0.08)
logo.BackgroundTransparency = 1
logo.Text = "✦"
logo.TextColor3 = GOLD
logo.TextScaled = true
logo.Font = Enum.Font.Arcade
logo.Parent = panel

task.spawn(function()
while running do
TweenService:Create(
logo,
TweenInfo.new(1.5, Enum.EasingStyle.Sine),
{Rotation = 180}
):Play()
task.wait(1.5)

TweenService:Create(
logo,
TweenInfo.new(1.5, Enum.EasingStyle.Sine),
{Rotation = 360}
):Play()
task.wait(1.5)
logo.Rotation = 0
end

end)

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.fromScale(0.9, 0.13)
title.Position = UDim2.fromScale(0.05, 0.28)
title.BackgroundTransparency = 1
title.Text = "PIXEL LEGENDS"
title.TextColor3 = GOLD
title.TextScaled = true
title.Font = Enum.Font.Arcade
title.Parent = panel

-- SUBTITLE
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.fromScale(0.9, 0.07)
subtitle.Position = UDim2.fromScale(0.05, 0.42)
subtitle.BackgroundTransparency = 1
subtitle.Text = "LOADING SCRIPT, PLEASE WAIT..."
subtitle.TextColor3 = WHITE
subtitle.TextScaled = true
subtitle.Font = Enum.Font.GothamBold
subtitle.Parent = panel

-- BAR BACKGROUND
local barBackground = Instance.new("Frame")
barBackground.Size = UDim2.fromScale(0.85, 0.075)
barBackground.Position = UDim2.fromScale(0.075, 0.56)
barBackground.BackgroundColor3 = Color3.fromRGB(30, 22, 55)
barBackground.BorderSizePixel = 0
barBackground.ClipsDescendants = true
barBackground.Parent = panel

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 8)
barCorner.Parent = barBackground

-- PROGRESS BAR
local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = GOLD
bar.BorderSizePixel = 0
bar.Parent = barBackground

local barGradient = Instance.new("UIGradient")
barGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, PURPLE),
ColorSequenceKeypoint.new(0.5, GOLD),
ColorSequenceKeypoint.new(1, WHITE)
})
barGradient.Parent = bar

local barCorner2 = Instance.new("UICorner")
barCorner2.CornerRadius = UDim.new(0, 8)
barCorner2.Parent = bar

-- PERCENTAGE
local percentage = Instance.new("TextLabel")
percentage.Size = UDim2.fromScale(0.9, 0.1)
percentage.Position = UDim2.fromScale(0.05, 0.66)
percentage.BackgroundTransparency = 1
percentage.Text = "0%"
percentage.TextColor3 = GOLD
percentage.TextScaled = true
percentage.Font = Enum.Font.Arcade
percentage.Parent = panel

-- STATUS
local status = Instance.new("TextLabel")
status.Size = UDim2.fromScale(0.9, 0.07)
status.Position = UDim2.fromScale(0.05, 0.77)
status.BackgroundTransparency = 1
status.Text = "INITIALIZING SYSTEM..."
status.TextColor3 = WHITE
status.TextScaled = true
status.Font = Enum.Font.GothamBold
status.Parent = panel

-- LOADING TIPS
local tips = {
"TIP: EXPLORE THE WORLD!",
"TIP: DISCOVER NEW ADVENTURES!",
"TIP: UPGRADE YOUR CHARACTERS!",
"TIP: HAVE FUN PLAYING!",
"TIP: GOOD LUCK, PLAYER!"
}

local tip = Instance.new("TextLabel")
tip.Size = UDim2.fromScale(0.9, 0.06)
tip.Position = UDim2.fromScale(0.05, 0.88)
tip.BackgroundTransparency = 1
tip.Text = tips[1]
tip.TextColor3 = LIGHT_PURPLE
tip.TextScaled = true
tip.Font = Enum.Font.Gotham
tip.Parent = panel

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
TweenInfo.new(0.8, Enum.EasingStyle.Back),
{Size = UDim2.fromScale(0.82, 0.52)}
):Play()

task.wait(1)

-- LOADING SYSTEM
local startTime = os.clock()
local lastMessage = 0
local lastTip = 0

while true do
local elapsed = os.clock() - startTime
local progress = math.clamp(elapsed / DURATION, 0, 1)

local percent = math.floor(progress * 100)

percentage.Text = percent .. "%"

bar.Size = UDim2.fromScale(progress, 1)

local messageIndex = math.min(
math.floor(progress * #messages) + 1,
#messages
)

if messageIndex ~= lastMessage then
lastMessage = messageIndex
status.Text = messages[messageIndex]
end

local tipIndex = math.floor(elapsed / 5) % #tips + 1

if tipIndex ~= lastTip then
lastTip = tipIndex
tip.Text = tips[tipIndex]
end

if progress >= 1 then
break
end

task.wait(0.05)

end

-- COMPLETED

-- STOP CHILL MUSIC
chillMusic:Stop()
chillMusic:Destroy()

-- MOCKING LAUGH
local laughSound = Instance.new("Sound")
laughSound.Name = "MockingLaugh"
laughSound.SoundId = "rbxassetid://82170014932378"
laughSound.Volume = 1
laughSound.Looped = false
laughSound.SoundGroup = musicGroup
laughSound.Parent = SoundService
laughSound:Play()

percentage.Text = "100%"
bar.Size = UDim2.fromScale(1, 1)
status.Text = "LOADING COMPLETE!"
subtitle.Text = "SCRIPT LOADING COMPLETE!"

-- HIDE STATUS TO MAKE ROOM
status.Visible = false

-- LAUGHING CAT
local cat = Instance.new("TextLabel")
cat.Name = "LaughingCat"
cat.Size = UDim2.fromScale(0.22, 0.16)
cat.Position = UDim2.fromScale(0.39, 0.70)
cat.BackgroundTransparency = 1
cat.Text = "😹"
cat.TextScaled = true
cat.Parent = panel

-- SCAM MESSAGE
tip.Text = "YOU HAVE BEEN SCAMMED 😂!"
tip.Size = UDim2.fromScale(0.90, 0.12)
tip.Position = UDim2.fromScale(0.05, 0.86)
tip.TextScaled = true
tip.TextWrapped = true
tip.Font = Enum.Font.Arcade
tip.TextColor3 = GOLD

-- CAT ANIMATION
task.spawn(function()
    while running do
        local up = TweenService:Create(
            cat,
            TweenInfo.new(0.35, Enum.EasingStyle.Sine),
            {
                Position = UDim2.fromScale(0.39, 0.67),
                Rotation = 12
            }
        )

        up:Play()
        up.Completed:Wait()

        if not running then break end

        local down = TweenService:Create(
            cat,
            TweenInfo.new(0.35, Enum.EasingStyle.Sine),
            {
                Position = UDim2.fromScale(0.39, 0.70),
                Rotation = -12
            }
        )

        down:Play()
        down.Completed:Wait()
    end
end)

-- KEEP FINAL SCREEN FOR 15 SECONDS
task.wait(15)

-- FADE OUT
running = false

-- STOP CHILL MUSIC
chillMusic:Stop()
chillMusic:Destroy()

-- RESTORE GAME AUDIO
running = false

if laughSound then
    laughSound:Stop()
    laughSound:Destroy()
end
soundConnection:Disconnect()

for sound, oldGroup in pairs(originalGroups) do
    if sound and sound.Parent then
        sound.SoundGroup = oldGroup
    end
end

muteGroup:Destroy()
musicGroup:Destroy()

for _, object in ipairs(gui:GetDescendants()) do
if object:IsA("Frame") then
TweenService:Create(
object,
TweenInfo.new(0.8),
{
BackgroundTransparency = 1
}
):Play()

elseif object:IsA("TextLabel") then
TweenService:Create(
object,
TweenInfo.new(0.8),
{
TextTransparency = 1
}
):Play()

elseif object:IsA("UIStroke") then
TweenService:Create(
object,
TweenInfo.new(0.8),
{
Transparency = 1
}
):Play()
end

end

task.wait(1)

gui:Destroy()

print("PIXEL LEGENDS LOADING COMPLETE!")
