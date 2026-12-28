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

-- Close Button (shifted left)
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 130, 0, 36)
closeButton.Position = UDim2.new(0.5, -140, 1, -50)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 65, 65)
closeButton.Text = "Close"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Font = Enum.Font.GothamSemibold
closeButton.TextSize = 15
closeButton.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

-- Yeet Button (placed on the right)
local yeetButton = Instance.new("TextButton")
yeetButton.Size = UDim2.new(0, 130, 0, 36)
yeetButton.Position = UDim2.new(0.5, 10, 1, -50)
yeetButton.BackgroundColor3 = Color3.fromRGB(255, 140, 40)
yeetButton.Text = "dont click this or gay"
yeetButton.TextColor3 = Color3.fromRGB(255, 255, 255)
yeetButton.Font = Enum.Font.GothamSemibold
yeetButton.TextSize = 15
yeetButton.Parent = frame

local yeetCorner = Instance.new("UICorner")
yeetCorner.CornerRadius = UDim.new(0, 8)
yeetCorner.Parent = yeetButton

closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

yeetButton.MouseButton1Click:Connect(function()
	local character = player.Character
	if not character then return end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rootPart = character:FindFirstChild("HumanoidRootPart")

	if rootPart and humanoid then
		-- Ragdoll/freefall state prevents the character from fighting the launch
		humanoid:ChangeState(Enum.HumanoidStateType.Physics)

		-- Apply strong velocity in a random horizontal direction + high up
		local angle = math.random() * math.pi * 2
		local launchPower = 180
		local upPower = 200
		rootPart.AssemblyLinearVelocity = Vector3.new(
			math.cos(angle) * launchPower,
			upPower,
			math.sin(angle) * launchPower
		)
		rootPart.AssemblyAngularVelocity = Vector3.new(
			math.random(-25, 25),
			math.random(-25, 25),
			math.random(-25, 25)
		)

		-- Wait briefly so you get to watch the yeet before dying
		task.wait(0.8)
		humanoid.Health = 0
	end

	screenGui:Destroy()
end)

screenGui.Parent = player:WaitForChild("PlayerGui")
