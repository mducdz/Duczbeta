
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "RedzStyleUI"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

-- Main
local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(700, 420)
main.Position = UDim2.fromScale(0.5, 0.5)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

-- Shadow
local shadow = Instance.new("ImageLabel", main)
shadow.Size = UDim2.new(1, 40, 1, 40)
shadow.Position = UDim2.new(0, -20, 0, -20)
shadow.Image = "rbxassetid://1316045217"
shadow.ImageTransparency = 0.55
shadow.BackgroundTransparency = 1
shadow.ZIndex = 0

-- Top bar
local top = Instance.new("Frame", main)
top.Size = UDim2.new(1, 0, 0, 46)
top.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
top.BorderSizePixel = 0
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🔥 Redz Style Hub"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(255, 90, 90)
title.TextXAlignment = Left

local close = Instance.new("TextButton", top)
close.Size = UDim2.fromOffset(28, 28)
close.Position = UDim2.new(1, -36, 0.5, -14)
close.Text = "✕"
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
Instance.new("UICorner", close).CornerRadius = UDim.new(1, 0)
close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

-- Sidebar
local side = Instance.new("Frame", main)
side.Size = UDim2.new(0, 170, 1, -46)
side.Position = UDim2.new(0, 0, 0, 46)
side.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
side.BorderSizePixel = 0

local sideList = Instance.new("UIListLayout", side)
sideList.Padding = UDim.new(0, 6)

-- Content
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -170, 1, -46)
content.Position = UDim2.new(0, 170, 0, 46)
content.BackgroundTransparency = 1

-- Helpers
local tabs = {}
local pages = {}

local function createTab(name)
	local b = Instance.new("TextButton", side)
	b.Size = UDim2.new(1, -12, 0, 36)
	b.Position = UDim2.new(0, 6, 0, 0)
	b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	b.Text = "  "..name
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	b.TextColor3 = Color3.fromRGB(220,220,220)
	b.TextXAlignment = Left
	b.AutoButtonColor = false
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)

	b.MouseEnter:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(70, 40, 40)
		}):Play()
	end)
	b.MouseLeave:Connect(function()
		if tabs[name] ~= b then
			TweenService:Create(b, TweenInfo.new(0.15), {
				BackgroundColor3 = Color3.fromRGB(40, 40, 40)
			}):Play()
		end
	end)

	local page = Instance.new("Frame", content)
	page.Size = UDim2.new(1, -20, 1, -20)
	page.Position = UDim2.new(0, 10, 0, 10)
	page.Visible = false
	page.BackgroundTransparency = 1

	pages[name] = page

	b.MouseButton1Click:Connect(function()
		for k, v in pairs(pages) do v.Visible = false end
		for _, t in pairs(side:GetChildren()) do
			if t:IsA("TextButton") then
				TweenService:Create(t, TweenInfo.new(0.15), {
					BackgroundColor3 = Color3.fromRGB(40, 40, 40)
				}):Play()
			end
		end
		page.Visible = true
		TweenService:Create(b, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(140, 50, 50)
		}):Play()
	end)

	tabs[name] = b
	return page
end

-- Create 10 tabs
local tabNames = {
	"Home","Player","Combat","Auto Farm","Game",
	"Visual","Teleport","Misc","Settings","Other"
}

for _, n in ipairs(tabNames) do
	createTab(n)
end

-- Default open Home
pages["Home"].Visible = true
TweenService:Create(tabs["Home"], TweenInfo.new(0.1), {
	BackgroundColor3 = Color3.fromRGB(140, 50, 50)
}):Play()

-- Sample content (Home)
local homeLabel = Instance.new("TextLabel", pages["Home"])
homeLabel.Size = UDim2.new(1, 0, 0, 30)
homeLabel.Text = "Welcome to Redz-Style UI (UI Only)"
homeLabel.Font = Enum.Font.GothamBold
homeLabel.TextSize = 18
homeLabel.TextColor3 = Color3.new(1,1,1)
homeLabel.BackgroundTransparency = 1

-- Toggle sample
local function createToggle(parent, text, y)
	local frame = Instance.new("Frame", parent)
	frame.Size = UDim2.new(1, -20, 0, 42)
	frame.Position = UDim2.new(0, 10, 0, y)
	frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

	local lbl = Instance.new("TextLabel", frame)
	lbl.Size = UDim2.new(1, -80, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.Text = text
	lbl.Font = Enum.Font.Gotham
	lbl.TextSize = 14
	lbl.TextColor3 = Color3.new(1,1,1)
	lbl.BackgroundTransparency = 1
	lbl.TextXAlignment = Left

	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.fromOffset(50, 24)
	btn.Position = UDim2.new(1, -62, 0.5, -12)
	btn.Text = "OFF"
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.TextColor3 = Color3.new(1,1,1)
	btn.BackgroundColor3 = Color3.fromRGB(90,90,90)
	Instance.new("UICorner", btn).CornerRadius = UDim.new(1,0)

	local on = false
	btn.MouseButton1Click:Connect(function()
		on = not on
		btn.Text = on and "ON" or "OFF"
		btn.BackgroundColor3 = on and Color3.fromRGB(180,60,60) or Color3.fromRGB(90,90,90)
	end)
end

createToggle(pages["Home"], "Example Toggle", 50)

-- Toggle UI hotkey
UIS.InputBegan:Connect(function(i, g)
	if g then return end
	if i.KeyCode == Enum.KeyCode.RightControl then
		main.Visible = not main.Visible
	end
end)
