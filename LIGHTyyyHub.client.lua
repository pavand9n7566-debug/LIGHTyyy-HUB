-- LIGHTyyy HUB V1.0
-- SHADOW EDITION

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "LIGHTyyyHUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local black = Color3.fromRGB(12, 12, 17)
local purple = Color3.fromRGB(100, 35, 170)
local green = Color3.fromRGB(40, 230, 145)
local white = Color3.fromRGB(245, 245, 245)

-- Main window
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 240)
main.Position = UDim2.new(0.5, -150, 0.5, -120)
main.BackgroundColor3 = black
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 14)

local border = Instance.new("UIStroke")
border.Color = purple
border.Thickness = 2
border.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = purple
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "LIGHTyyy HUB"
title.TextColor3 = white
title.Font = Enum.Font.GothamBold
title.TextSize = 23
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- Close button
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -43, 0, 10)
close.Text = "X"
close.TextColor3 = white
close.BackgroundColor3 = black
close.Font = Enum.Font.GothamBold
close.TextSize = 17
close.Parent = header

Instance.new("UICorner", close).CornerRadius =
    UDim.new(0, 8)

-- Subtitle
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 35)
subtitle.Position = UDim2.fromOffset(0, 65)
subtitle.BackgroundTransparency = 1
subtitle.Text = "THE EMINENCE IN SHADOW"
subtitle.TextColor3 = green
subtitle.Font = Enum.Font.GothamBold
subtitle.TextSize = 13
subtitle.Parent = main

-- Empty feature area
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 70)
status.Position = UDim2.fromOffset(15, 110)
status.BackgroundColor3 = Color3.fromRGB(25, 22, 32)
status.Text = "LIGHTyyy HUB\nVersion 1.0\nMore features coming soon..."
status.TextColor3 = white
status.Font = Enum.Font.Gotham
status.TextSize = 15
status.Parent = main

Instance.new("UICorner", status).CornerRadius =
    UDim.new(0, 10)

-- Footer
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 25)
footer.Position = UDim2.new(0, 0, 1, -27)
footer.BackgroundTransparency = 1
footer.Text = "SHADOW MODE ACTIVATED"
footer.TextColor3 = green
footer.Font = Enum.Font.GothamBold
footer.TextSize = 11
footer.Parent = main

-- Close animation
close.MouseButton1Click:Connect(function()
    local tween = TweenService:Create(
        main,
        TweenInfo.new(0.25),
        {Size = UDim2.fromOffset(0, 0)}
    )

    tween:Play()
    tween.Completed:Wait()
    gui:Destroy()
end)

print("LIGHTyyy HUB V1.0 LOADED")
