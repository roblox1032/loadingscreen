
--// 30 SECOND LOADING SCREEN

local messages = {
    "INITIALIZING SYSTEM...",
    "LOADING GAME ASSETS...",
    "PREPARING ENVIRONMENT...",
    "LOADING SCRIPT MODULES...",
    "CONNECTING COMPONENTS...",
    "OPTIMIZING PERFORMANCE...",
    "FINALIZING..."
}

local totalDuration = 30
local startTime = os.clock()

while true do
    local elapsed = os.clock() - startTime
    local progress = math.min(elapsed / totalDuration, 1)

    local currentPercent = math.floor(progress * 100)

    percentage.Text = currentPercent .. "%"
    scriptText.Text = "LOADING SCRIPT, PLEASE WAIT..."

    local messageIndex = math.min(
        math.floor(progress * #messages) + 1,
        #messages
    )

    status.Text = messages[messageIndex]

    TweenService:Create(
        bar,
        TweenInfo.new(0.15),
        {Size = UDim2.fromScale(progress, 1)}
    ):Play()

    if progress >= 1 then
        break
    end

    task.wait(0.1)
end

percentage.Text = "100%"
status.Text = "SCRIPT LOADED SUCCESSFULLY!"
scriptText.Text = "WELCOME TO ANIME PIXEL LEGENDS"

task.wait(1.5)

-- Continue to your existing fade-out code.
