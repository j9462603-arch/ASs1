local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local auto = false
local delayTime = 0.25

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0,200,0,60)
btn.Position = UDim2.new(0.5,-100,0.85,0)
btn.Text = "AUTO HIT : OFF"
btn.TextScaled = true
btn.BackgroundColor3 = Color3.fromRGB(200,200,200)
btn.TextColor3 = Color3.new(0,0,0)

btn.MouseButton1Click:Connect(function()
	auto = not auto
	btn.Text = auto and "AUTO HIT : ON" or "AUTO HIT : OFF"
end)

task.spawn(function()
	while true do
		task.wait(delayTime)
		if auto then
			local tool = character:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
		end
	end
end)
