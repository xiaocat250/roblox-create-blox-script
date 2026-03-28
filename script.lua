-- 放在 StarterGui 下的 LocalScript
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer

-- 砖块配置
local BRICK_SIZE = Vector3.new(2, 2, 2)
local SPAWN_DISTANCE = 4
local BRICK_TAG = "_ClientBrick"

-- 生成砖块
local function spawnBrick()
	local character = player.Character
	if not character then return end
	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end
	
	local spawnPos = rootPart.CFrame * CFrame.new(0, 0, -SPAWN_DISTANCE)
	spawnPos = spawnPos + Vector3.new(0, BRICK_SIZE.Y / 2, 0)
	
	local brick = Instance.new("Part")
	brick.Size = BRICK_SIZE
	brick.Material = Enum.Material.Rock
	brick.BrickColor = BrickColor.new("Medium stone grey")
	brick.Anchored = false
	brick.CanCollide = true
	brick.CFrame = CFrame.new(spawnPos.Position)
	brick:SetAttribute(BRICK_TAG, true)
	brick.Parent = Workspace
end

-- 清除所有本地砖块
local function clearAllBricks()
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute(BRICK_TAG) == true then
			obj:Destroy()
		end
	end
end

-- 创建主UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LocalBrickGenerator"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- 主窗口框架
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 220, 0, 140)
mainFrame.Position = UDim2.new(0.5, -110, 0.5, -70)  -- 初始居中
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainFrame

-- 标题栏（用于拖动）
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
titleBar.BackgroundTransparency = 0.2
titleBar.BorderSizePixel = 0
titleBar.Draggable = true  -- 可拖动，不影响视角
titleBar.Active = true
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 8)
titleCorner.Parent = titleBar

-- 标题文字
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -40, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "砖块生成器"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 14
titleLabel.Parent = titleBar

-- 关闭按钮
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 1, -2)
closeButton.Position = UDim2.new(1, -30, 0, 1)
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
closeButton.BorderSizePixel = 0
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 18
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeButton

-- 按钮容器（放置生成/清除按钮）
local buttonContainer = Instance.new("Frame")
buttonContainer.Size = UDim2.new(1, -20, 1, -40)
buttonContainer.Position = UDim2.new(0, 10, 0, 40)
buttonContainer.BackgroundTransparency = 1
buttonContainer.Parent = mainFrame

-- 生成按钮
local spawnButton = Instance.new("TextButton")
spawnButton.Size = UDim2.new(0, 180, 0, 40)
spawnButton.Position = UDim2.new(0.5, -90, 0, 10)
spawnButton.Text = "生成砖块"
spawnButton.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
spawnButton.TextColor3 = Color3.fromRGB(255, 255, 255)
spawnButton.Font = Enum.Font.GothamBold
spawnButton.TextSize = 18
spawnButton.BorderSizePixel = 0
spawnButton.Parent = buttonContainer

local btnCorner1 = Instance.new("UICorner")
btnCorner1.CornerRadius = UDim.new(0, 4)
btnCorner1.Parent = spawnButton

-- 清除按钮
local clearButton = Instance.new("TextButton")
clearButton.Size = UDim2.new(0, 180, 0, 40)
clearButton.Position = UDim2.new(0.5, -90, 0, 60)
clearButton.Text = "清除所有砖块"
clearButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
clearButton.TextColor3 = Color3.fromRGB(255, 255, 255)
clearButton.Font = Enum.Font.GothamBold
clearButton.TextSize = 18
clearButton.BorderSizePixel = 0
clearButton.Parent = buttonContainer

local btnCorner2 = Instance.new("UICorner")
btnCorner2.CornerRadius = UDim.new(0, 4)
btnCorner2.Parent = clearButton

-- 重新打开菜单的按钮（初始隐藏）
local menuButton = Instance.new("TextButton")
menuButton.Name = "ShowMenuButton"
menuButton.Size = UDim2.new(0, 50, 0, 50)
menuButton.Position = UDim2.new(0, 10, 1, -60)
menuButton.Text = "🍔"
menuButton.TextSize = 24
menuButton.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
menuButton.TextColor3 = Color3.fromRGB(255, 255, 255)
menuButton.BorderSizePixel = 0
menuButton.Visible = false   -- 初始隐藏，主菜单显示时不显示
menuButton.Parent = screenGui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(1, 0)  -- 圆形按钮
menuCorner.Parent = menuButton

-- 按钮功能
spawnButton.MouseButton1Click:Connect(spawnBrick)
clearButton.MouseButton1Click:Connect(clearAllBricks)

-- 关闭功能：隐藏主窗口，显示菜单按钮
closeButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	menuButton.Visible = true
end)

-- 重新打开功能：显示主窗口，隐藏菜单按钮
menuButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = true
	menuButton.Visible = false
end)
