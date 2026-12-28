local Players = game:GetService("Players")
local player = Players.LocalPlayer

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NoScriptPopup"
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 160)
frame.Position = UDim2.new(0.5, -175, 0.5, -80)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = frame

local messageLabel = Instance.new("TextLabel")
messageLabel.Size = UDim2.new(1, -30, 0, 75)
messageLabel.Position = UDim2.new(0, 15, 0, 20)
messageLabel.BackgroundTransparency = 1
messageLabel.Text = "hi deer no script for u buddy"
messageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
messageLabel.Font = Enum.Font.GothamBold
messageLabel.TextSize = 20
messageLabel.TextWrapped = true
messageLabel.Parent = frame

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 120, 0, 36)
closeButton.Position = UDim2.new(0.5, -130, 1, -50)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 65, 65)
closeButton.Text = "Close"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Font = Enum.Font.GothamSemibold
closeButton.TextSize = 15
closeButton.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

local dontClickButton = Instance.new("TextButton")
dontClickButton.Size = UDim2.new(0, 140, 0, 36)
dontClickButton.Position = UDim2.new(0.5, 10, 1, -50)
dontClickButton.BackgroundColor3 = Color3.fromRGB(70, 110, 220)
dontClickButton.Text = "dont click ts"
dontClickButton.TextColor3 = Color3.fromRGB(255, 255, 255)
dontClickButton.Font = Enum.Font.GothamSemibold
dontClickButton.TextSize = 15
dontClickButton.Parent = frame

local dontClickCorner = Instance.new("UICorner")
dontClickCorner.CornerRadius = UDim.new(0, 8)
dontClickCorner.Parent = dontClickButton

closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

dontClickButton.MouseButton1Click:Connect(function()
	messageLabel.Text = "I love my wawa"
	dontClickButton.Visible = false
	closeButton.Position = UDim2.new(0.5, -60, 1, -50)
end)

screenGui.Parent = player:WaitForChild("PlayerGui")

test
