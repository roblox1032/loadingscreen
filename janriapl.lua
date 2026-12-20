
--================================================
-- ANIME PIXEL LEGENDS - LUCK BOOSTER GUI
-- Automatic appearance after loading screen
--================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- SETTINGS
local luckLevels = {1, 2, 5, 10, 25, 50}
local luckIndex = 1
local busy = false

local luck = luckLevels[luckIndex]

-- COLORS
local GOLD = Color3.fromRGB(255, 205, 55)
local PURPLE = Color3.fromRGB(48, 35, 105)
local DARK = Color3.fromRGB(25, 18, 60)
local RED = Color3.fromRGB(200, 45, 75)
local BLUE = Color3.fromRGB(55, 145, 220)
local WHITE = Color3.fromRGB(255, 255, 255)

-- GUI
local luckGui = Instance.new("ScreenGui")
luckGui.Name = "AnimePixelLuckBooster"
luckGui.IgnoreGuiInset = true
luckGui.ResetOnSpawn = false
luckGui.DisplayOrder = 1001
luckGui.Parent = playerGui

-- MAIN PANEL
local panel = Instance.new("Frame")
panel.Name = "LuckPanel"
panel.Size = UDim2.fromScale(0.78, 0.72)
panel.Position = UDim2.fromScale(0.11, 0.14)
panel.BackgroundColor3 = PURPLE
panel.BorderSizePixel = 0
panel.Parent = luckGui

local border = Instance.new("UIStroke")
border.Color = GOLD
border.Thickness = 5
border.Parent = panel

local padding = Instance.new("UIPadding")
padding.PaddingLeft = UDim.new(0, 12)
padding.PaddingRight = UDim.new(0, 12)
padding.Parent = panel

-- PIXEL STYLE HELPER
local function createText(parent, text, size, position, color)
    local object = Instance.new("TextLabel")
    object.Size = size
    object.Position = position
    object.BackgroundTransparency = 1
    object.Text = text
    object.TextColor3 = color or WHITE
    object.TextScaled = true
    object.Font = Enum.Font.Arcade
    object.Parent = parent

    return object
end

local function createButton(parent, text, size, position, color)
    local object = Instance.new("TextButton")
    object.Size = size
    object.Position = position
    object.BackgroundColor3 = color
    object.BorderSizePixel = 3
    object.BorderColor3 = Color3.fromRGB(10, 8, 25)
    object.Text = text
    object.TextColor3 = WHITE
    object.TextScaled = true
    object.Font = Enum.Font.Arcade
    object.Parent = parent

    return object
end

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.fromScale(0.65, 0.13)
header.Position = UDim2.fromScale(0.175, -0.04)
header.BackgroundColor3 = GOLD
header.BorderSizePixel = 4
header.BorderColor3 = Color3.fromRGB(20, 15, 35)
header.Parent = panel

createText(
    header,
    "LUCK BOOSTER",
    UDim2.fromScale(0.95, 0.9),
    UDim2.fromScale(0.025, 0.05),
    DARK
)

-- CLOSE
local close = createButton(
    panel,
    "X",
    UDim2.fromScale(0.09, 0.12),
    UDim2.fromScale(0.92, -0.045),
    RED
)

close.MouseButton1Click:Connect(function()
    luckGui:Destroy()
end)

-- DESCRIPTION
createText(
    panel,
    "INCREASE YOUR SUMMON LUCK!",
    UDim2.fromScale(0.9, 0.07),
    UDim2.fromScale(0.05, 0.15),
    GOLD
)

-- LUCK DISPLAY
local luckBox = Instance.new("Frame")
luckBox.Size = UDim2.fromScale(0.9, 0.24)
luckBox.Position = UDim2.fromScale(0.05, 0.25)
luckBox.BackgroundColor3 = DARK
luckBox.BorderSizePixel = 3
luckBox.BorderColor3 = GOLD
luckBox.Parent = panel

createText(
    luckBox,
    "CURRENT LUCK",
    UDim2.fromScale(0.9, 0.25),
    UDim2.fromScale(0.05, 0.05),
    WHITE
)

local luckDisplay = createText(
    luckBox,
    "1X LUCK",
    UDim2.fromScale(0.9, 0.5),
    UDim2.fromScale(0.05, 0.32),
    GOLD
)

-- LUCK DESCRIPTION
local luckStatus = createText(
    luckBox,
    "NORMAL",
    UDim2.fromScale(0.9, 0.15),
    UDim2.fromScale(0.05, 0.82),
    BLUE
)

-- UPDATE LUCK
local function updateLuck()
    luck = luckLevels[luckIndex]
    luckDisplay.Text = luck .. "X LUCK"

    if luck == 1 then
        luckStatus.Text = "NORMAL LUCK"
    else
        luckStatus.Text = "BOOSTED LUCK"
    end
end

-- MINUS
local minus = createButton(
    panel,
    "-",
    UDim2.fromScale(0.17, 0.09),
    UDim2.fromScale(0.25, 0.54),
    BLUE
)

-- PLUS
local plus = createButton(
    panel,
    "+",
    UDim2.fromScale(0.17, 0.09),
    UDim2.fromScale(0.58, 0.54),
    BLUE
)

minus.MouseButton1Click:Connect(function()
    if busy then return end

    luckIndex = math.max(1, luckIndex - 1)
    updateLuck()
end)

plus.MouseButton1Click:Connect(function()
    if busy then return end

    luckIndex = math.min(#luckLevels, luckIndex + 1)
    updateLuck()
end)

-- ACTIVATION
local activate = createButton(
    panel,
    "ACTIVATE LUCK BOOSTER",
    UDim2.fromScale(0.9, 0.11),
    UDim2.fromScale(0.05, 0.68),
    Color3.fromRGB(180, 55, 90)
)

-- REVEAL WINDOW
local reveal = Instance.new("Frame")
reveal.Size = UDim2.fromScale(0.75, 0.55)
reveal.Position = UDim2.fromScale(0.125, 0.225)
reveal.BackgroundColor3 = DARK
reveal.BorderSizePixel = 5
reveal.BorderColor3 = GOLD
reveal.Visible = false
reveal.ZIndex = 10
reveal.Parent = luckGui

local revealTitle = createText(
    reveal,
    "SUMMONING...",
    UDim2.fromScale(0.9, 0.18),
    UDim2.fromScale(0.05, 0.06),
    GOLD
)
revealTitle.ZIndex = 11

local character = createText(
    reveal,
    "★",
    UDim2.fromScale(0.8, 0.4),
    UDim2.fromScale(0.1, 0.25),
    WHITE
)
character.ZIndex = 11

local rarity = createText(
    reveal,
    "PREPARING SUMMON...",
    UDim2.fromScale(0.9, 0.18),
    UDim2.fromScale(0.05, 0.72),
    WHITE
)
rarity.ZIndex = 11

local rewardClose = createButton(
    reveal,
    "CONTINUE",
    UDim2.fromScale(0.5, 0.12),
    UDim2.fromScale(0.25, 0.87),
    BLUE
)
rewardClose.ZIndex = 11
rewardClose.Visible = false

rewardClose.MouseButton1Click:Connect(function()
    reveal.Visible = false
end)

-- DEMONSTRATION REWARD ROLL
local function rollReward()

    local secretChance = math.min(2 * luck, 50)
    local divineChance = math.min(0.2 * luck, 20)

    local roll = math.random() * 100

    if roll <= divineChance then
        return "SOUL KING", "DIVINE",
            Color3.fromRGB(255, 205, 55)

    elseif roll <= divineChance + secretChance then
        return "FINAL MOON FANG", "SECRET",
            Color3.fromRGB(210, 100, 255)

    elseif roll <= 35 then
        return "CRIMSON LIONESS", "MYTHIC",
            Color3.fromRGB(255, 75, 95)

    else
        return "ANIME FIGHTER", "RARE",
            Color3.fromRGB(80, 175, 255)
    end
end

-- SUMMON ANIMATION
local function activateLuck()

    if busy then return end

    busy = true
    activate.Text = "SUMMONING..."

    reveal.Visible = true
    rewardClose.Visible = false

    revealTitle.Text = "SUMMONING FIGHTER..."

    for i = 1, 18 do

        character.Text = i % 2 == 0 and "★" or "✦"

        character.TextColor3 =
            i % 2 == 0 and GOLD or
            Color3.fromRGB(200, 100, 255)

        revealTitle.Text = "SUMMONING" ..
            string.rep(".", (i % 3) + 1)

        task.wait(0.15)
    end

    local fighter, tier, color = rollReward()

    character.Text = "★"
    character.TextColor3 = color

    revealTitle.Text = fighter
    rarity.Text = tier .. "!"

    rarity.TextColor3 = color

    -- RARITY FLASH
    local flash = TweenService:Create(
        reveal,
        TweenInfo.new(
            0.3,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.InOut,
            4,
            true
        ),
        {BackgroundColor3 = color}
    )

    flash:Play()
    flash.Completed:Wait()

    rewardClose.Visible = true
    activate.Text = "ACTIVATE LUCK BOOSTER"

    busy = false
end

activate.MouseButton1Click:Connect(activateLuck)

-- OPEN ANIMATION
panel.Size = UDim2.fromScale(0, 0)

TweenService:Create(
    panel,
    TweenInfo.new(0.7, Enum.EasingStyle.Back),
    {Size = UDim2.fromScale(0.78, 0.72)}
):Play()

print("ANIME PIXEL LEGENDS LUCK BOOSTER READY")
