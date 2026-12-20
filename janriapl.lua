
--==================================================
-- ANIME PIXEL LEGENDS - LUCK BOOSTER
-- Pixel RPG Inspired Interface
-- Roblox LocalScript
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local luck = 1
local busy = false

local purple = Color3.fromRGB(48, 35, 105)
local darkPurple = Color3.fromRGB(25, 19, 65)
local gold = Color3.fromRGB(255, 205, 55)
local red = Color3.fromRGB(205, 45, 75)
local blue = Color3.fromRGB(55, 145, 220)
local white = Color3.fromRGB(245, 240, 255)

local gui = Instance.new("ScreenGui")
gui.Name = "PixelLegendsLuck"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 1000
gui.Parent = playerGui

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Size = UDim2.fromScale(0.78, 0.72)
main.Position = UDim2.fromScale(0.11, 0.14)
main.BackgroundColor3 = purple
main.BorderSizePixel = 0
main.Parent = gui

local border = Instance.new("UIStroke")
border.Color = gold
border.Thickness = 5
border.Parent = main

-- Inner border
local inner = Instance.new("UIStroke")
inner.Color = Color3.fromRGB(125, 90, 190)
inner.Thickness = 2

local innerFrame = Instance.new("Frame")
innerFrame.Size = UDim2.new(1, -16, 1, -16)
innerFrame.Position = UDim2.fromOffset(8, 8)
innerFrame.BackgroundTransparency = 1
innerFrame.Parent = main
inner.Parent = innerFrame

-- Pixel text helper
local function label(parent, text, size, pos, color, fontSize)
    local obj = Instance.new("TextLabel")
    obj.Size = size
    obj.Position = pos
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = color or white
    obj.TextScaled = true
    obj.Font = Enum.Font.Arcade
    obj.Parent = parent

    local constraint = Instance.new("UITextSizeConstraint")
    constraint.MaxTextSize = fontSize or 24
    constraint.MinTextSize = 9
    constraint.Parent = obj

    return obj
end

-- Button helper
local function button(parent, text, size, pos, color)
    local obj = Instance.new("TextButton")
    obj.Size = size
    obj.Position = pos
    obj.BackgroundColor3 = color
    obj.BorderSizePixel = 3
    obj.BorderColor3 = Color3.fromRGB(10, 8, 25)
    obj.Text = text
    obj.TextColor3 = white
    obj.TextScaled = true
    obj.Font = Enum.Font.Arcade
    obj.AutoButtonColor = true
    obj.Parent = parent

    return obj
end

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(0.65, 0, 0.12, 0)
header.Position = UDim2.new(0.175, 0, -0.045, 0)
header.BackgroundColor3 = gold
header.BorderSizePixel = 4
header.BorderColor3 = Color3.fromRGB(20, 15, 35)
header.Parent = main

label(
    header,
    "LUCK BOOSTER",
    UDim2.fromScale(0.9, 0.85),
    UDim2.fromScale(0.05, 0.08),
    Color3.fromRGB(55, 35, 80),
    28
)

-- CLOSE BUTTON
local close = button(
    main,
    "X",
    UDim2.fromScale(0.09, 0.12),
    UDim2.fromScale(0.92, -0.055),
    red
)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- CATEGORY TABS
local tabs = {
    {"LUCK", 0.02},
    {"BOOSTERS", 0.345},
    {"SUMMON", 0.67}
}

for _, data in ipairs(tabs) do
    local tab = button(
        main,
        data[1],
        UDim2.fromScale(0.31, 0.075),
        UDim2.fromScale(data[2], 0.12),
        Color3.fromRGB(85, 75, 120)
    )

    if data[1] == "LUCK" then
        tab.BackgroundColor3 = gold
        tab.TextColor3 = Color3.fromRGB(45, 30, 60)
    end
end

-- DESCRIPTION
label(
    main,
    "INCREASE YOUR SUMMON LUCK!",
    UDim2.fromScale(0.9, 0.07),
    UDim2.fromScale(0.05, 0.22),
    gold,
    22
)

-- LUCK DISPLAY PANEL
local luckPanel = Instance.new("Frame")
luckPanel.Size = UDim2.fromScale(0.9, 0.22)
luckPanel.Position = UDim2.fromScale(0.05, 0.32)
luckPanel.BackgroundColor3 = darkPurple
luckPanel.BorderSizePixel = 3
luckPanel.BorderColor3 = gold
luckPanel.Parent = main

label(
    luckPanel,
    "CURRENT LUCK",
    UDim2.fromScale(0.9, 0.22),
    UDim2.fromScale(0.05, 0.04),
    white,
    18
)

local luckText = label(
    luckPanel,
    "1X LUCK",
    UDim2.fromScale(0.9, 0.38),
    UDim2.fromScale(0.05, 0.27),
    gold,
    35
)

local luckDescription = label(
    luckPanel,
    "NORMAL LUCK",
    UDim2.fromScale(0.9, 0.2),
    UDim2.fromScale(0.05, 0.72),
    Color3.fromRGB(150, 190, 255),
    16
)

-- LUCK ADJUSTMENT
local minus = button(
    main,
    "-",
    UDim2.fromScale(0.16, 0.09),
    UDim2.fromScale(0.25, 0.58),
    blue
)

local plus = button(
    main,
    "+",
    UDim2.fromScale(0.16, 0.09),
    UDim2.fromScale(0.59, 0.58),
    blue
)

local luckLevels = {1, 2, 5, 10, 25, 50}
local currentIndex = 1

local function updateLuck()
    luck = luckLevels[currentIndex]
    luckText.Text = luck .. "X LUCK"

    if luck == 1 then
        luckDescription.Text = "NORMAL LUCK"
    else
        luckDescription.Text = "BOOSTED LUCK!"
    end
end

minus.MouseButton1Click:Connect(function()
    if not busy then
        currentIndex = math.max(1, currentIndex - 1)
        updateLuck()
    end
end)

plus.MouseButton1Click:Connect(function()
    if not busy then
        currentIndex = math.min(#luckLevels, currentIndex + 1)
        updateLuck()
    end
end)

-- SHOW ODDS
local odds = button(
    main,
    "SHOW ODDS",
    UDim2.fromScale(0.4, 0.07),
    UDim2.fromScale(0.3, 0.7),
    Color3.fromRGB(85, 65, 145)
)

local oddsPanel = Instance.new("Frame")
oddsPanel.Size = UDim2.fromScale(0.65, 0.3)
oddsPanel.Position = UDim2.fromScale(0.175, 0.35)
oddsPanel.BackgroundColor3 = darkPurple
oddsPanel.BorderSizePixel = 4
oddsPanel.BorderColor3 = gold
oddsPanel.Visible = false
oddsPanel.ZIndex = 5
oddsPanel.Parent = main

local oddsTitle = label(
    oddsPanel,
    "SUMMON ODDS",
    UDim2.fromScale(0.9, 0.2),
    UDim2.fromScale(0.05, 0.05),
    gold,
    22
)
oddsTitle.ZIndex = 6

local oddsInfo = label(
    oddsPanel,
    "COMMON\nRARE\nSECRET\nDIVINE",
    UDim2.fromScale(0.9, 0.55),
    UDim2.fromScale(0.05, 0.3),
    white,
    18
)
oddsInfo.ZIndex = 6

local oddsClose = button(
    oddsPanel,
    "CLOSE",
    UDim2.fromScale(0.5, 0.2),
    UDim2.fromScale(0.25, 0.75),
    red
)
oddsClose.ZIndex = 6

odds.MouseButton1Click:Connect(function()
    oddsPanel.Visible = true
end)

oddsClose.MouseButton1Click:Connect(function()
    oddsPanel.Visible = false
end)

-- ACTIVATE BUTTON
local activate = button(
    main,
    "ACTIVATE LUCK BOOSTER",
    UDim2.fromScale(0.9, 0.11),
    UDim2.fromScale(0.05, 0.82),
    Color3.fromRGB(175, 55, 90)
)

-- REVEAL PANEL
local reveal = Instance.new("Frame")
reveal.Size = UDim2.fromScale(0.75, 0.55)
reveal.Position = UDim2.fromScale(0.125, 0.23)
reveal.BackgroundColor3 = darkPurple
reveal.BorderSizePixel = 5
reveal.BorderColor3 = gold
reveal.Visible = false
reveal.ZIndex = 10
reveal.Parent = gui

local revealTitle = label(
    reveal,
    "SUMMONING...",
    UDim2.fromScale(0.9, 0.2),
    UDim2.fromScale(0.05, 0.08),
    gold,
    28
)
revealTitle.ZIndex = 11

local characterDisplay = label(
    reveal,
    "✦",
    UDim2.fromScale(0.8, 0.4),
    UDim2.fromScale(0.1, 0.27),
    white,
    60
)
characterDisplay.ZIndex = 11

local rarityText = label(
    reveal,
    "PREPARING...",
    UDim2.fromScale(0.9, 0.18),
    UDim2.fromScale(0.05, 0.72),
    white,
    25
)
rarityText.ZIndex = 11

-- REWARD DEMO
local function rollReward()
    -- Demonstration probabilities only.
    -- Not connected to Anime Pixel Legends' actual summon system.

    local secretChance = math.min(2 * luck, 50)
    local divineChance = math.min(0.2 * luck, 20)

    local roll = math.random() * 100

    if roll <= divineChance then
        return "DIVINE", "SOUL KING",
            Color3.fromRGB(255, 205, 55)
    elseif roll <= divineChance + secretChance then
        return "SECRET", "FINAL MOON FANG",
            Color3.fromRGB(210, 100, 255)
    elseif roll <= 35 then
        return "MYTHIC", "CRIMSON LIONESS",
            Color3.fromRGB(255, 75, 95)
    else
        return "RARE", "ANIME FIGHTER",
            Color3.fromRGB(80, 175, 255)
    end
end

-- SUMMON ANIMATION
activate.MouseButton1Click:Connect(function()
    if busy then return end

    busy = true
    activate.Text = "BOOSTER ACTIVE..."

    reveal.Visible = true
    revealTitle.Text = "SUMMONING FIGHTER..."

    for i = 1, 15 do
        characterDisplay.Text = i % 2 == 0 and "✦" or "★"
        characterDisplay.TextColor3 =
            i % 2 == 0 and gold or Color3.fromRGB(190, 90, 255)

        revealTitle.Text = "SUMMONING" ..
            string.rep(".", (i % 3) + 1)

        task.wait(0.15)
    end

    local rarity, fighter, color = rollReward()

    characterDisplay.Text = "★"
    characterDisplay.TextColor3 = color

    rarityText.Text = rarity .. "!"
    rarityText.TextColor3 = color

    revealTitle.Text = fighter

    local flash = TweenService:Create(
        reveal,
        TweenInfo.new(0.25, Enum.EasingStyle.Sine,
            Enum.EasingDirection.InOut, 3, true),
        {BackgroundColor3 = color}
    )

    flash:Play()
    flash.Completed:Wait()

    task.wait(2)

    reveal.Visible = false
    activate.Text = "ACTIVATE LUCK BOOSTER"
    busy = false
end)

-- OPEN ANIMATION
main.Size = UDim2.fromScale(0, 0)

TweenService:Create(
    main,
    TweenInfo.new(0.7, Enum.EasingStyle.Back),
    {Size = UDim2.fromScale(0.78, 0.72)}
):Play()

print("PIXEL LEGENDS LUCK BOOSTER READY")
