
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local ScreenGUI = Instance.new("ScreenGui")
ScreenGUI.Name = "PremiumBananaUI"
ScreenGUI.Parent = game.CoreGui

-- Main Frame
local Main = Instance.new("Frame",ScreenGUI)
Main.Size = UDim2.new(0, 450, 0, 300)
Main.Position = UDim2.new(0.5, -225, 0.5, -150)
Main.BackgroundColor3 = Color3.fromRGB(30,30,30)
Main.ClipsDescendants = true
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

-- Shadow
local Shadow = Instance.new("ImageLabel",Main)
Shadow.Size = UDim2.new(1,20,1,20)
Shadow.Position = UDim2.new(0,-10,0,-10)
Shadow.Image = "rbxassetid://1316045217"
Shadow.ImageTransparency = 0.6
Shadow.BackgroundTransparency = 1
Shadow.ZIndex = 0

-- Title
local Title = Instance.new("TextLabel",Main)
Title.Text = "🍌 Premium Hub UI"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.TextColor3 = Color3.fromRGB(255, 220, 100)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0,15,0,10)
Title.Size = UDim2.new(1,-30,0,30)

-- Tab Bar
local Tabs = Instance.new("Frame",Main)
Tabs.Size = UDim2.new(0,100,1,-50)
Tabs.Position = UDim2.new(0,10,0,50)
Tabs.BackgroundTransparency = 1

local TabList = Instance.new("UIListLayout",Tabs)
TabList.Padding = UDim.new(0,10)
TabList.SortOrder = Enum.SortOrder.LayoutOrder

-- Content Frame
local Content = Instance.new("Frame",Main)
Content.Size = UDim2.new(1,-130,1,-50)
Content.Position = UDim2.new(0,120,0,50)
Content.BackgroundTransparency = 1

-- Create Tab function
local function createTab(name)
    local btn = Instance.new("TextButton",Tabs)
    btn.Text = name
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 15
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.BackgroundColor3 = Color3.fromRGB(45,45,45)
    btn.Size = UDim2.new(1,0,0,35)
    Instance.new("UICorner",btn).CornerRadius = UDim.new(0,10)
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn,TweenInfo.new(0.2),{BackgroundColor3 = Color3.fromRGB(255,215,90)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn,TweenInfo.new(0.2),{BackgroundColor3 = Color3.fromRGB(45,45,45)}):Play()
    end)

    return btn
end

-- Tab Buttons
local homeTab = createTab("🏠 Home")
local playerTab = createTab("👤 Player")

-- Content for Home
local homeLabel = Instance.new("TextLabel",Content)
homeLabel.Text = "Welcome to Premium Hub UI!"
homeLabel.Font = Enum.Font.Gotham
homeLabel.TextSize = 18
homeLabel.TextColor3 = Color3.fromRGB(255,255,255)
homeLabel.BackgroundTransparency = 1
homeLabel.Position = UDim2.new(0,0,0,10)
homeLabel.Size = UDim2.new(1,0,0,30)

-- Player Tab UI
local playerFrame = Instance.new("Frame",Content)
playerFrame.Size = UDim2.new(1,0,1,0)
playerFrame.BackgroundTransparency = 1
playerFrame.Visible = false

local speedLabel = Instance.new("TextLabel",playerFrame)
speedLabel.Text = "WalkSpeed"
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = 14
speedLabel.TextColor3 = Color3.fromRGB(255,255,255)
speedLabel.BackgroundTransparency = 1
speedLabel.Position = UDim2.new(0,0,0,50)
speedLabel.Size = UDim2.new(0,120,0,25)

local speedSlider = Instance.new("TextButton",playerFrame)
speedSlider.Text = "Speed: 16"
speedSlider.Font = Enum.Font.Gotham
speedSlider.TextSize = 14
speedSlider.TextColor3 = Color3.new(1,1,1)
speedSlider.BackgroundColor3 = Color3.fromRGB(60,60,60)
speedSlider.Position = UDim2.new(0,130,0,50)
speedSlider.Size = UDim2.new(0,150,0,25)
Instance.new("UICorner",speedSlider).CornerRadius = UDim.new(0,10)

local walkSpeed = 16

speedSlider.MouseButton1Click:Connect(function()
    walkSpeed = walkSpeed + 5
    if walkSpeed > 300 then walkSpeed = 16 end
    speedSlider.Text = "Speed: " .. walkSpeed
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = walkSpeed
end)

-- Switch tabs
homeTab.MouseButton1Click:Connect(function()
    homeLabel.Visible = true
    playerFrame.Visible = false
end)

playerTab.MouseButton1Click:Connect(function()
    homeLabel.Visible = false
    playerFrame.Visible = true
end)
