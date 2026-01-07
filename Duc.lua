
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "DuczBananaUI"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

-- Main
local main = Instance.new("Frame", gui)
main.Size = UDim2.fromScale(0, 0)
main.Position = UDim2.fromScale(0.5, 0.5)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)

-- Shadow
local shadow = Instance.new("ImageLabel", main)
shadow.Size = UDim2.new(1, 40, 1, 40)
shadow.Position = UDim2.new(0, -20, 0, -20)
shadow.Image = "rbxassetid://1316045217"
shadow.ImageTransparency = 0.6
shadow.BackgroundTransparency = 1
shadow.ZIndex = 0

-- Title
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, -20, 0, 45)
title.Position = UDim2.new(0, 10, 0, 5)
title.Text = "🍌 Ducz Lite Hub"
title.TextColor3 = Color3.fromRGB(255, 220, 100)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.BackgroundTransparency = 1

-- Container
local container = Instance.new("Frame", main)
container.Size = UDim2.new(1, -20, 1, -70)
container.Position = UDim2.new(0, 10, 0, 60)
container.BackgroundTransparency = 1

-- Button creator
local function CreateButton(text, callback)
	local btn = Instance.new("TextButton", container)
	btn.Size = UDim2.new(1, 0, 0, 45)
	btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	btn.Text = text
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 15
	btn.AutoButtonColor = false

	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(255, 215, 90)
		}):Play()
	end)

	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		}):Play()
	end)

	btn.MouseButton1Click:Connect(function()
		pcall(callback)
	end)

	return btn
end

-- UIList
local list = Instance.new("UIListLayout", container)
list.Padding = UDim.new(0, 10)

-- Buttons demo
CreateButton("Thông báo test", function()
	game.StarterGui:SetCore("SendNotification", {
		Title = "Ducz Hub",
		Text = "Button hoạt động!",
		Duration = 3
	})
end)

CreateButton("Copy Discord", function()
	setclipboard("https://discord.gg/yourlink")
end)

CreateButton("Đóng UI", function()
	gui:Destroy()
end)

-- Open animation
TweenService:Create(main, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {
	Size = UDim2.fromOffset(420, 320)
}):Play()

-- Toggle RightCtrl
UIS.InputBegan:Connect(function(i, g)
	if g then return end
	if i.KeyCode == Enum.KeyCode.RightControl then
		main.Visible = not main.Visible
	end
end)
