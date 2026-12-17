local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local CafeMenuData = require(Shared:WaitForChild("CafeMenuData"))

local remotes = ReplicatedStorage:WaitForChild("CafeRemotes")
local openMenuRemote = remotes:WaitForChild("OpenCafeMenu")
local orderItemRemote = remotes:WaitForChild("OrderCafeItem")
local setBadgeRemote = remotes:WaitForChild("SetSocialBadge")

-- Remove old UI if reloaded
local oldGui = playerGui:FindFirstChild("PastelCafeHUD")
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PastelCafeHUD"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- =========================================================
-- TOP-RIGHT CUTE FLOATING BAR: MENU & SOCIAL VIBE BUTTONS
-- =========================================================
local topBar = Instance.new("Frame")
topBar.Name = "TopPastelBar"
topBar.AnchorPoint = Vector2.new(1, 0)
topBar.Position = UDim2.new(1, -16, 0, 16)
topBar.Size = UDim2.fromOffset(310, 44)
topBar.BackgroundTransparency = 1
topBar.Parent = screenGui

local topLayout = Instance.new("UIListLayout")
topLayout.FillDirection = Enum.FillDirection.Horizontal
topLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
topLayout.Padding = UDim.new(0, 10)
topLayout.Parent = topBar

local function makePillButton(parent, text, bgColor, width)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, width, 1, 0)
	btn.BackgroundColor3 = bgColor
	btn.Font = Enum.Font.FredokaOne
	btn.TextColor3 = Color3.fromRGB(116, 66, 80)
	btn.TextSize = 15
	btn.Text = text
	btn.AutoButtonColor = true
	btn.Parent = parent

	local cr = Instance.new("UICorner")
	cr.CornerRadius = UDim.new(1, 0)
	cr.Parent = btn

	local st = Instance.new("UIStroke")
	st.Color = Color3.fromRGB(255, 255, 255)
	st.Thickness = 2
	st.Parent = btn
	return btn
end

local vibeToggleBtn = makePillButton(topBar, "🌸 Mi Vibra Social", Color3.fromRGB(252, 220, 230), 156)
local menuToggleBtn = makePillButton(topBar, "🧁 Menú Café", Color3.fromRGB(208, 238, 214), 136)

-- =========================================================
-- MODAL 1: CUTE PASTEL CAFE ORDER MENU
-- =========================================================
local menuFrame = Instance.new("Frame")
menuFrame.Name = "CafeOrderModal"
menuFrame.AnchorPoint = Vector2.new(0.5, 0.5)
menuFrame.Position = UDim2.fromScale(0.5, 0.5)
menuFrame.Size = UDim2.fromOffset(480, 390)
menuFrame.BackgroundColor3 = Color3.fromRGB(255, 248, 250)
menuFrame.Visible = false
menuFrame.Parent = screenGui

Instance.new("UICorner", menuFrame).CornerRadius = UDim.new(0, 22)
local mStroke = Instance.new("UIStroke", menuFrame)
mStroke.Color = Color3.fromRGB(244, 182, 198)
mStroke.Thickness = 3

local mHeader = Instance.new("TextLabel")
mHeader.Size = UDim2.new(1, -60, 0, 44)
mHeader.Position = UDim2.fromOffset(20, 12)
mHeader.BackgroundTransparency = 1
mHeader.Font = Enum.Font.FredokaOne
mHeader.TextColor3 = Color3.fromRGB(158, 84, 104)
mHeader.TextSize = 22
mHeader.TextXAlignment = Enum.TextXAlignment.Left
mHeader.Text = "🌸 Sweet Paw & Matcha — Menú"
mHeader.Parent = menuFrame

local closeMenuBtn = makePillButton(menuFrame, "✕", Color3.fromRGB(249, 206, 218), 36)
closeMenuBtn.Size = UDim2.fromOffset(36, 36)
closeMenuBtn.Position = UDim2.new(1, -48, 0, 14)

local gridContainer = Instance.new("ScrollingFrame")
gridContainer.Position = UDim2.fromOffset(18, 66)
gridContainer.Size = UDim2.new(1, -36, 1, -82)
gridContainer.BackgroundTransparency = 1
gridContainer.BorderSizePixel = 0
gridContainer.ScrollBarThickness = 5
gridContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
gridContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
gridContainer.Parent = menuFrame

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.fromOffset(212, 92)
grid.CellPadding = UDim2.fromOffset(12, 12)
grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
grid.Parent = gridContainer

for _, item in ipairs(CafeMenuData.Items) do
	local card = Instance.new("TextButton")
	card.BackgroundColor3 = Color3.fromRGB(255, 238, 243)
	card.Text = ""
	card.AutoButtonColor = true
	card.Parent = gridContainer
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
	local cs = Instance.new("UIStroke", card)
	cs.Color = Color3.fromRGB(246, 198, 212)
	cs.Thickness = 1.5

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -18, 0, 28)
	title.Position = UDim2.fromOffset(10, 8)
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.FredokaOne
	title.TextColor3 = Color3.fromRGB(128, 68, 84)
	title.TextSize = 17
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = item.emoji .. " " .. item.name
	title.Parent = card

	local desc = Instance.new("TextLabel")
	desc.Size = UDim2.new(1, -18, 0, 44)
	desc.Position = UDim2.fromOffset(10, 36)
	desc.BackgroundTransparency = 1
	desc.Font = Enum.Font.GothamMedium
	desc.TextColor3 = Color3.fromRGB(142, 108, 118)
	desc.TextSize = 12
	desc.TextWrapped = true
	desc.TextXAlignment = Enum.TextXAlignment.Left
	desc.TextYAlignment = Enum.TextYAlignment.Top
	desc.Text = item.desc
	desc.Parent = card

	card.Activated:Connect(function()
		orderItemRemote:FireServer(item.id)
		menuFrame.Visible = false
	end)
end

-- =========================================================
-- MODAL 2: PLAYER PERSONAL SOCIAL VIBE PICKER
-- =========================================================
local badgeFrame = Instance.new("Frame")
badgeFrame.Name = "SocialVibeModal"
badgeFrame.AnchorPoint = Vector2.new(1, 0)
badgeFrame.Position = UDim2.new(1, -16, 0, 68)
badgeFrame.Size = UDim2.fromOffset(250, 300)
badgeFrame.BackgroundColor3 = Color3.fromRGB(255, 248, 250)
badgeFrame.Visible = false
badgeFrame.Parent = screenGui
Instance.new("UICorner", badgeFrame).CornerRadius = UDim.new(0, 18)
local bStroke = Instance.new("UIStroke", badgeFrame)
bStroke.Color = Color3.fromRGB(244, 182, 198)
bStroke.Thickness = 2.5

local bList = Instance.new("UIListLayout")
bList.Padding = UDim.new(0, 6)
bList.HorizontalAlignment = Enum.HorizontalAlignment.Center
bList.Parent = badgeFrame

local bPad = Instance.new("UIPadding")
bPad.PaddingTop = UDim.new(0, 12)
bPad.PaddingBottom = UDim.new(0, 12)
bPad.Parent = badgeFrame

for _, b in ipairs(CafeMenuData.PlayerBadges) do
	local opt = Instance.new("TextButton")
	opt.Size = UDim2.fromOffset(222, 34)
	opt.BackgroundColor3 = (b.id == "none") and Color3.fromRGB(242, 236, 238) or Color3.fromRGB(254, 230, 238)
	opt.Font = Enum.Font.FredokaOne
	opt.TextColor3 = Color3.fromRGB(122, 68, 82)
	opt.TextSize = 14
	opt.Text = b.label
	opt.Parent = badgeFrame
	Instance.new("UICorner", opt).CornerRadius = UDim.new(1, 0)

	opt.Activated:Connect(function()
		setBadgeRemote:FireServer(b.id)
		badgeFrame.Visible = false
	end)
end

-- Responsive layout adjustment via UserInputService.PreferredInput (Roblox modern best practice)
local function applyPreferredInputSizing()
	local pref = UserInputService.PreferredInput
	if pref == Enum.PreferredInput.Touch then
		menuFrame.Size = UDim2.fromOffset(440, 330)
		topBar.Size = UDim2.fromOffset(320, 48)
	elseif pref == Enum.PreferredInput.Gamepad then
		menuFrame.Size = UDim2.fromOffset(500, 400)
		topBar.Size = UDim2.fromOffset(310, 46)
	else
		menuFrame.Size = UDim2.fromOffset(480, 390)
		topBar.Size = UDim2.fromOffset(310, 44)
	end
end

applyPreferredInputSizing()
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(applyPreferredInputSizing)

menuToggleBtn.Activated:Connect(function()
	badgeFrame.Visible = false
	menuFrame.Visible = not menuFrame.Visible
end)

closeMenuBtn.Activated:Connect(function()
	menuFrame.Visible = false
end)

vibeToggleBtn.Activated:Connect(function()
	menuFrame.Visible = false
	badgeFrame.Visible = not badgeFrame.Visible
end)

openMenuRemote.OnClientEvent:Connect(function()
	badgeFrame.Visible = false
	menuFrame.Visible = true
end)
