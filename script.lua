local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local event = ReplicatedStorage:WaitForChild("HalfTPRequest")
local player = Players.LocalPlayer

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "keek"
screenGui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 200, 0, 50)
button.Position = UDim2.new(0.5, -100, 0.85, 0)
button.BackgroundColor3 = Color3.fromRGB(0,0,0) -- black
button.TextColor3 = Color3.fromRGB(255,255,255)
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.Text = "Half TP to Base"
button.Parent = screenGui

-- Cooldown & auto-fire
local debounce = false
local auto = false -- toggle for auto-fire

button.MouseButton1Click:Connect(function()
    auto = not auto
    if auto then
        button.Text = "Auto TP ON"
    else
        button.Text = "Half TP to Base"
    end
end)

-- Loop to fire the event very fast (simulate 120 FPS / 20 actions per second)
task.spawn(function()
    while true do
        task.wait(0.05) -- 20 times per second (1/20 = 0.05)
        if auto and not debounce then
            debounce = true
            event:FireServer()
            debounce = false
        end
    end
end)
