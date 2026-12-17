local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local CafeMenuData = require(Shared:WaitForChild("CafeMenuData"))

-- Create RemoteEvents folder
local remotes = ReplicatedStorage:FindFirstChild("CafeRemotes")
if not remotes then
	remotes = Instance.new("Folder")
	remotes.Name = "CafeRemotes"
	remotes.Parent = ReplicatedStorage
end

local function getOrCreateRemote(name)
	local r = remotes:FindFirstChild(name)
	if not r then
		r = Instance.new("RemoteEvent")
		r.Name = name
		r.Parent = remotes
	end
	return r
end

local openMenuRemote = getOrCreateRemote("OpenCafeMenu")
local orderItemRemote = getOrCreateRemote("OrderCafeItem")
local setBadgeRemote = getOrCreateRemote("SetSocialBadge")

-- Lookup tables
local itemsById = {}
for _, item in ipairs(CafeMenuData.Items) do
	itemsById[item.id] = item
end

local validBadges = {}
for _, b in ipairs(CafeMenuData.PlayerBadges) do
	validBadges[b.id] = b.label
end

-- Build a cute 3D holdable Tool for ordered drinks and desserts
local function createTreatTool(item)
	local tool = Instance.new("Tool")
	tool.Name = item.emoji .. " " .. item.name
	tool.CanBeDropped = false
	tool.Grip = CFrame.new(0, -0.25, 0.1)

	local handle = Instance.new("Part")
	handle.Name = "Handle"
	handle.CanCollide = false
	handle.Massless = true
	handle.TopSurface = Enum.SurfaceType.Smooth
	handle.BottomSurface = Enum.SurfaceType.Smooth

	local function weldExtra(part, offsetCF)
		part.CanCollide = false
		part.Massless = true
		part.TopSurface = Enum.SurfaceType.Smooth
		part.BottomSurface = Enum.SurfaceType.Smooth
		part.CFrame = handle.CFrame * offsetCF
		part.Parent = tool
		local wc = Instance.new("WeldConstraint")
		wc.Part0 = handle
		wc.Part1 = part
		wc.Parent = part
	end

	if item.kind == "cup" or item.kind == "boba" then
		handle.Shape = Enum.PartType.Cylinder
		handle.Size = Vector3.new(1.15, 0.85, 0.85)
		handle.Color = item.mainColor
		handle.Material = Enum.Material.SmoothPlastic
		tool.Grip = CFrame.new(0, -0.15, 0) * CFrame.Angles(0, 0, math.rad(90))
		handle.Parent = tool

		-- Foam / Dome Lid
		local lid = Instance.new("Part")
		lid.Name = "FoamTop"
		lid.Shape = Enum.PartType.Ball
		lid.Size = Vector3.new(0.82, 0.72, 0.82)
		lid.Color = Color3.fromRGB(255, 250, 248)
		weldExtra(lid, CFrame.new(0.55, 0, 0))

		-- Cute Pastel Straw
		local straw = Instance.new("Part")
		straw.Name = "Straw"
		straw.Shape = Enum.PartType.Cylinder
		straw.Size = Vector3.new(0.85, 0.14, 0.14)
		straw.Color = Color3.fromRGB(246, 152, 172)
		weldExtra(straw, CFrame.new(0.82, 0.12, 0) * CFrame.Angles(0, 0, math.rad(14)))
	else
		-- Plate handle + cute pastry on top
		handle.Shape = Enum.PartType.Cylinder
		handle.Size = Vector3.new(0.14, 1.35, 1.35)
		handle.Color = Color3.fromRGB(252, 236, 240)
		handle.Material = Enum.Material.SmoothPlastic
		tool.Grip = CFrame.new(0.25, -0.1, 0) * CFrame.Angles(0, 0, math.rad(90))
		handle.Parent = tool

		local treat = Instance.new("Part")
		treat.Name = "PastryBody"
		treat.Shape = (item.kind == "cupcake") and Enum.PartType.Ball or Enum.PartType.Cylinder
		treat.Size = Vector3.new(0.65, 0.78, 0.78)
		treat.Color = item.mainColor
		weldExtra(treat, CFrame.new(0.36, 0, 0))

		local topping = Instance.new("Part")
		topping.Name = "Topping"
		topping.Shape = Enum.PartType.Ball
		topping.Size = Vector3.new(0.28, 0.28, 0.28)
		topping.Color = item.accentColor
		weldExtra(topping, CFrame.new(0.72, 0, 0))
	end

	-- Cozy heart/star sparkle emitter when sipped/eaten
	local emitter = Instance.new("ParticleEmitter")
	emitter.Color = ColorSequence.new(Color3.fromRGB(255, 192, 212), Color3.fromRGB(255, 244, 204))
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.25),
		NumberSequenceKeypoint.new(1, 0),
	})
	emitter.Lifetime = NumberRange.new(0.6, 1.0)
	emitter.Rate = 0
	emitter.Speed = NumberRange.new(1.5, 3.0)
	emitter.SpreadAngle = Vector2.new(35, 35)
	emitter.LightEmission = 0.6
	emitter.Parent = handle

	local busy = false
	tool.Activated:Connect(function()
		if busy then return end
		busy = true
		emitter:Emit(10)
		local origGrip = tool.Grip
		tool.Grip = origGrip * CFrame.new(0.25, 0.35, -0.25)
		task.wait(0.45)
		if tool.Parent then
			tool.Grip = origGrip
		end
		task.wait(0.25)
		busy = false
	end)

	return tool
end

orderItemRemote.OnServerEvent:Connect(function(player, itemId)
	if typeof(itemId) ~= "string" then return end
	local item = itemsById[itemId]
	if not item then return end

	local backpack = player:FindFirstChildOfClass("Backpack")
	local char = player.Character
	if not backpack then return end

	-- Prevent duplicate spam by removing existing copy of same item
	local fullName = item.emoji .. " " .. item.name
	for _, container in ipairs({backpack, char}) do
		if container then
			local old = container:FindFirstChild(fullName)
			if old and old:IsA("Tool") then
				old:Destroy()
			end
		end
	end

	local tool = createTreatTool(item)
	tool.Parent = backpack
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:EquipTool(tool)
		end
	end
end)

-- Player Personal Social Vibe Overhead Tag
local function updateCharacterBadge(player, badgeId)
	local labelText = validBadges[badgeId]
	if not labelText then return end
	player:SetAttribute("SocialBadgeId", badgeId)

	local char = player.Character
	if not char then return end
	local head = char:FindFirstChild("Head")
	if not head then return end

	local existing = head:FindFirstChild("PastelSocialBadge")
	if badgeId == "none" then
		if existing then existing:Destroy() end
		return
	end

	if not existing then
		existing = Instance.new("BillboardGui")
		existing.Name = "PastelSocialBadge"
		existing.Size = UDim2.fromOffset(190, 40)
		existing.StudsOffset = Vector3.new(0, 2.7, 0)
		existing.MaxDistance = 48
		existing.AlwaysOnTop = false

		local pill = Instance.new("Frame")
		pill.Name = "Pill"
		pill.Size = UDim2.fromScale(1, 1)
		pill.BackgroundColor3 = Color3.fromRGB(255, 245, 248)
		pill.BackgroundTransparency = 0.08
		pill.Parent = existing

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = pill

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(244, 174, 192)
		stroke.Thickness = 2
		stroke.Parent = pill

		local txt = Instance.new("TextLabel")
		txt.Name = "Label"
		txt.Size = UDim2.new(0.9, 0, 0.8, 0)
		txt.Position = UDim2.fromScale(0.05, 0.1)
		txt.BackgroundTransparency = 1
		txt.Font = Enum.Font.FredokaOne
		txt.TextColor3 = Color3.fromRGB(132, 74, 90)
		txt.TextScaled = true
		txt.Parent = pill

		existing.Parent = head
	end

	local pill = existing:FindFirstChild("Pill")
	if pill and pill:FindFirstChild("Label") then
		pill.Label.Text = labelText
	end
end

setBadgeRemote.OnServerEvent:Connect(function(player, badgeId)
	if typeof(badgeId) ~= "string" then return end
	updateCharacterBadge(player, badgeId)
end)

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(0.5)
		local saved = player:GetAttribute("SocialBadgeId")
		if saved and saved ~= "none" then
			updateCharacterBadge(player, saved)
		end
	end)
end)

-- =========================================================
-- SETUP COUNTER ORDER PROMPTS & SOCIAL ENCOUNTER HUB TABLES
-- =========================================================
local cafe = workspace:WaitForChild("PastelCafe", 15)
if cafe then
	-- 1) Attach Order Menu Prompts to Bar Counter, Pastry Vitrine & Pink Fridge
	local bakery = cafe:FindFirstChild("CounterAndBakery")
	if bakery then
		local mainCounter = bakery:FindFirstChild("MainServiceAndPastryCounter")
		local fridge = bakery:FindFirstChild("PastelPinkDrinkFridge")

		local promptTargets = {}
		if mainCounter then
			local barTop = mainCounter:FindFirstChild("BarMarbleTop")
			local vitrine = mainCounter:FindFirstChild("VitrineSlopedGlass")
			if barTop then
				table.insert(promptTargets, {part = barTop, action = "Pedir Bebida o Café", obj = "Barra Dulce"})
			end
			if vitrine then
				table.insert(promptTargets, {part = vitrine, action = "Elegir Postre Tierno", obj = "Vitrina Pastelera"})
			end
		end
		if fridge and fridge:FindFirstChild("GlassFront") then
			table.insert(promptTargets, {part = fridge.GlassFront, action = "Tomar Bebida Fría", obj = "Refrigerador Rosa"})
		end

		for _, info in ipairs(promptTargets) do
			local old = info.part:FindFirstChild("CafeOrderPrompt")
			if old then old:Destroy() end
			local pp = Instance.new("ProximityPrompt")
			pp.Name = "CafeOrderPrompt"
			pp.ActionText = info.action
			pp.ObjectText = info.obj
			pp.HoldDuration = 0
			pp.MaxActivationDistance = 11
			pp.RequiresLineOfSight = false
			pp.Triggered:Connect(function(player)
				openMenuRemote:FireClient(player)
			end)
			pp.Parent = info.part
		end
	end

	-- 2) Setup Interactive Social Hub Signs & Icebreaker Prompts on all 7 Social Zones
	for _, desc in ipairs(cafe:GetDescendants()) do
		if desc:IsA("BasePart") and desc:GetAttribute("IsSocialHub") == true then
			-- Clean existing UI/prompts if re-run
			for _, c in ipairs(desc:GetChildren()) do
				if c.Name == "SocialHubBillboard" or c.Name == "VibePrompt" or c.Name == "IcebreakerPrompt" then
					c:Destroy()
				end
			end

			local zoneName = desc:GetAttribute("ZoneName") or "Mesa Social"
			local startVibe = desc:GetAttribute("CurrentVibe") or CafeMenuData.SocialTableVibes[1]
			local vibeIndex = 1
			for i, v in ipairs(CafeMenuData.SocialTableVibes) do
				if v == startVibe then
					vibeIndex = i
					break
				end
			end
			local iceIndex = math.random(1, #CafeMenuData.Icebreakers)

			local bb = Instance.new("BillboardGui")
			bb.Name = "SocialHubBillboard"
			bb.Size = UDim2.fromOffset(250, 96)
			bb.StudsOffset = Vector3.new(0, 3.2, 0)
			bb.MaxDistance = 34
			bb.AlwaysOnTop = false

			local card = Instance.new("Frame")
			card.Size = UDim2.fromScale(1, 1)
			card.BackgroundColor3 = Color3.fromRGB(255, 248, 250)
			card.BackgroundTransparency = 0.08
			card.Parent = bb

			local cr = Instance.new("UICorner")
			cr.CornerRadius = UDim.new(0, 16)
			cr.Parent = card

			local st = Instance.new("UIStroke")
			st.Color = Color3.fromRGB(242, 176, 194)
			st.Thickness = 2.2
			st.Parent = card

			local titleLbl = Instance.new("TextLabel")
			titleLbl.Size = UDim2.new(0.92, 0, 0.26, 0)
			titleLbl.Position = UDim2.fromScale(0.04, 0.06)
			titleLbl.BackgroundTransparency = 1
			titleLbl.Font = Enum.Font.FredokaOne
			titleLbl.TextColor3 = Color3.fromRGB(186, 102, 124)
			titleLbl.TextScaled = true
			titleLbl.Text = "✨ " .. zoneName .. " ✨"
			titleLbl.Parent = card

			local vibeLbl = Instance.new("TextLabel")
			vibeLbl.Size = UDim2.new(0.92, 0, 0.30, 0)
			vibeLbl.Position = UDim2.fromScale(0.04, 0.33)
			vibeLbl.BackgroundTransparency = 1
			vibeLbl.Font = Enum.Font.FredokaOne
			vibeLbl.TextColor3 = Color3.fromRGB(112, 68, 80)
			vibeLbl.TextScaled = true
			vibeLbl.Text = startVibe
			vibeLbl.Parent = card

			local iceLbl = Instance.new("TextLabel")
			iceLbl.Size = UDim2.new(0.92, 0, 0.32, 0)
			iceLbl.Position = UDim2.fromScale(0.04, 0.64)
			iceLbl.BackgroundTransparency = 1
			iceLbl.Font = Enum.Font.GothamMedium
			iceLbl.TextColor3 = Color3.fromRGB(128, 104, 112)
			iceLbl.TextScaled = true
			iceLbl.Text = CafeMenuData.Icebreakers[iceIndex]
			iceLbl.Parent = card

			bb.Parent = desc

			local pVibe = Instance.new("ProximityPrompt")
			pVibe.Name = "VibePrompt"
			pVibe.ActionText = "Cambiar estado de encuentro"
			pVibe.ObjectText = zoneName
			pVibe.KeyboardKeyCode = Enum.KeyCode.E
			pVibe.UIOffset = Vector2.new(0, -36)
			pVibe.HoldDuration = 0
			pVibe.MaxActivationDistance = 9
			pVibe.RequiresLineOfSight = false
			pVibe.Triggered:Connect(function()
				vibeIndex = (vibeIndex % #CafeMenuData.SocialTableVibes) + 1
				local newVibe = CafeMenuData.SocialTableVibes[vibeIndex]
				desc:SetAttribute("CurrentVibe", newVibe)
				vibeLbl.Text = newVibe
			end)
			pVibe.Parent = desc

			local pIce = Instance.new("ProximityPrompt")
			pIce.Name = "IcebreakerPrompt"
			pIce.ActionText = "Nueva pregunta para charlar"
			pIce.ObjectText = "Rompehielos"
			pIce.KeyboardKeyCode = Enum.KeyCode.R
			pIce.GamepadKeyCode = Enum.KeyCode.ButtonY
			pIce.UIOffset = Vector2.new(0, 36)
			pIce.HoldDuration = 0
			pIce.MaxActivationDistance = 9
			pIce.RequiresLineOfSight = false
			pIce.Triggered:Connect(function()
				iceIndex = (iceIndex % #CafeMenuData.Icebreakers) + 1
				iceLbl.Text = CafeMenuData.Icebreakers[iceIndex]
			end)
			pIce.Parent = desc
		end
	end
end
