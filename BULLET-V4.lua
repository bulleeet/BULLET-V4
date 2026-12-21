
--==================================================
-- BULLET V4 | BLACK EDITION
-- Visual interface prototype
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "BULLET_V4"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local black = Color3.fromRGB(12, 12, 15)
local panel = Color3.fromRGB(23, 23, 27)
local white = Color3.fromRGB(240, 240, 240)
local gray = Color3.fromRGB(150, 150, 155)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(650, 410)
main.Position = UDim2.new(0.5, -325, 0.5, -205)
main.BackgroundColor3 = black
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(85, 85, 90)
stroke.Thickness = 1.3
stroke.Parent = main

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 175, 1, 0)
sidebar.BackgroundColor3 = panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 12)
sideCorner.Parent = sidebar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 65)
title.BackgroundTransparency = 1
title.Text = "BULLET"
title.TextColor3 = white
title.TextSize = 30
title.Font = Enum.Font.GothamBlack
title.Parent = sidebar

local subtitle = Instance.new("TextLabel")
subtitle.Position = UDim2.fromOffset(0, 48)
subtitle.Size = UDim2.new(1, 0, 0, 22)
subtitle.BackgroundTransparency = 1
subtitle.Text = "V4  •  BLACK EDITION"
subtitle.TextColor3 = gray
subtitle.TextSize = 10
subtitle.Font = Enum.Font.GothamBold
subtitle.Parent = sidebar

local owner = Instance.new("TextLabel")
owner.Position = UDim2.fromOffset(0, 88)
owner.Size = UDim2.new(1, 0, 0, 45)
owner.BackgroundTransparency = 1
owner.Text = "EREN  |  LOADSTRING"
owner.TextColor3 = white
owner.TextSize = 12
owner.Font = Enum.Font.GothamBold
owner.Parent = sidebar

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(190, 15)
content.Size = UDim2.new(1, -205, 1, -30)
content.BackgroundTransparency = 1
content.Parent = main

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, 0, 0, 45)
heading.BackgroundTransparency = 1
heading.Text = "HOME"
heading.TextColor3 = white
heading.TextSize = 25
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Font = Enum.Font.GothamBlack
heading.Parent = content

local description = Instance.new("TextLabel")
description.Position = UDim2.fromOffset(0, 48)
description.Size = UDim2.new(1, 0, 0, 30)
description.BackgroundTransparency = 1
description.Text = "Welcome to BULLET V4"
description.TextColor3 = gray
description.TextSize = 14
description.TextXAlignment = Enum.TextXAlignment.Left
description.Font = Enum.Font.Gotham
description.Parent = content

local function makeButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Position = UDim2.fromOffset(0, y)
    button.Size = UDim2.new(1, -10, 0, 43)
    button.BackgroundColor3 = panel
    button.BorderSizePixel = 0
    button.Text = "   " .. name
    button.TextColor3 = white
    button.TextSize = 14
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.Font = Enum.Font.GothamBold
    button.Parent = content

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

makeButton("HOME", 145, function()
    heading.Text = "HOME"
    description.Text = "Welcome to BULLET V4"
end)

makeButton("COMBAT", 198, function()
    heading.Text = "COMBAT"
    description.Text = "Combat features will be designed here."
end)

makeButton("BLADE", 251, function()
    heading.Text = "BLADE"
    description.Text = "Blade section"
end)

makeButton("SETTINGS", 304, function()
    heading.Text = "SETTINGS"
    description.Text = "Interface settings"
end)

local close = Instance.new("TextButton")
close.Position = UDim2.new(1, -42, 0, 10)
close.Size = UDim2.fromOffset(30, 30)
close.BackgroundColor3 = panel
close.Text = "X"
close.TextColor3 = white
close.TextSize = 14
close.Font = Enum.Font.GothamBold
close.Parent = main

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 7)
closeCorner.Parent = close

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("BULLET V4 loaded")
