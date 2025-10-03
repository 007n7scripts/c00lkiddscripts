local player = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local screenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
screenGui.Name = "CoolkiddGuiV2"
screenGui.ResetOnSpawn = false

-- Open button (bottom-left)
local openButton = Instance.new("TextButton", screenGui)
openButton.Text = "Open CoolkiddGui"
openButton.Position = UDim2.new(0, 10, 1, -50)
openButton.Size = UDim2.new(0, 160, 0, 40)
openButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
openButton.TextColor3 = Color3.fromRGB(255, 255, 255)
openButton.BorderSizePixel = 0
openButton.ZIndex = 2

-- Main GUI Frame (draggable)
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 300, 0, 350)
mainFrame.Position = UDim2.new(0, 10, 1, -360)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.Draggable = true

-- Create pages 1 to 3
local pages = {}
for i = 1, 3 do
	local p = Instance.new("Frame", mainFrame)
	p.Size = UDim2.new(1, 0, 1, -40)
	p.Position = UDim2.new(0, 0, 0, 40)
	p.BackgroundTransparency = 1
	p.Visible = (i == 1)
	pages[i] = p
end

local currentPage = 1
local function showPage(n)
	for i, p in ipairs(pages) do
		p.Visible = (i == n)
	end
	currentPage = n
end

-- Top navigation buttons
local nextBtn = Instance.new("TextButton", mainFrame)
nextBtn.Text = "Next Page"
nextBtn.Position = UDim2.new(1, -100, 0, 0)
nextBtn.Size = UDim2.new(0, 100, 0, 40)
nextBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
nextBtn.TextColor3 = Color3.fromRGB(255, 0, 0)

local backBtn = nextBtn:Clone()
backBtn.Text = "Back"
backBtn.Position = UDim2.new(0, 0, 0, 0)
backBtn.Parent = mainFrame

-- Close button bottom center
local closeBtn = Instance.new("TextButton", mainFrame)
closeBtn.Text = "Close GUI"
closeBtn.Position = UDim2.new(0.5, -60, 1, -30)
closeBtn.Size = UDim2.new(0, 120, 0, 30)
closeBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
closeBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
closeBtn.BorderSizePixel = 0

-- Message label (top center)
local msgLabel = Instance.new("TextLabel", screenGui)
msgLabel.Size = UDim2.new(0, 200, 0, 40)
msgLabel.Position = UDim2.new(0.5, -100, 0, 20)
msgLabel.BackgroundTransparency = 0.5
msgLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
msgLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
msgLabel.TextScaled = true
msgLabel.Visible = false

local function showMsg(text)
	msgLabel.Text = text
	msgLabel.Visible = true
	task.delay(2, function() msgLabel.Visible = false end)
end

-- === PAGE 1 ===

-- Noclip toggle
local noclip = false
local noclipBtn = Instance.new("TextButton", pages[1])
noclipBtn.Size = UDim2.new(0, 120, 0, 30)
noclipBtn.Position = UDim2.new(0, 10, 0, 10)
noclipBtn.Text = "Noclip OFF"
noclipBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
noclipBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
noclipBtn.Parent = pages[1]

noclipBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
	noclipBtn.Text = noclip and "Noclip ON" or "Noclip OFF"
	showMsg("Noclip " .. (noclip and "Enabled" or "Disabled"))
end)

RunService.Stepped:Connect(function()
	if noclip and player.Character then
		for _, v in pairs(player.Character:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

-- SuperSpin 50k button
local superSpinBtn = Instance.new("TextButton", pages[1])
superSpinBtn.Size = UDim2.new(0, 120, 0, 30)
superSpinBtn.Position = UDim2.new(0, 150, 0, 10)
superSpinBtn.Text = "SuperSpin 50k"
superSpinBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
superSpinBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
superSpinBtn.Parent = pages[1]

local spinning = false
local spinConnection

superSpinBtn.MouseButton1Click:Connect(function()
	if spinning then
		spinning = false
		if spinConnection then spinConnection:Disconnect() end
		showMsg("SuperSpin Stopped")
	else
		spinning = true
		local char = player.Character
		if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then return end

		spinConnection = RunService.Heartbeat:Connect(function(dt)
			root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(50000 * dt), 0)
		end)
		showMsg("SuperSpin Started")
	end
end)

-- COOLKIDD BECOME button
local becomeBtn = Instance.new("TextButton", pages[1])
becomeBtn.Size = UDim2.new(0, 260, 0, 40)
becomeBtn.Position = UDim2.new(0, 10, 0, 60)
becomeBtn.Text = "COOLKIDD BECOME"
becomeBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
becomeBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
becomeBtn.Parent = pages[1]

local function applyCoolkidd()
	local char = player.Character
	if not char then return end

	local humanoid = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not humanoid or not root then return end

	-- Change body parts to bright red neon
	for _, part in pairs(char:GetChildren()) do
		if part:IsA("BasePart") then
			part.BrickColor = BrickColor.new("Bright red")
			part.Material = Enum.Material.Neon
		elseif part:IsA("Decal") then
			part.Transparency = 1 -- hide decals (like face)
		end
	end

	-- Remove accessories/hats
	for _, acc in pairs(char:GetChildren()) do
		if acc:IsA("Accessory") then
			acc:Destroy()
		end
	end

	-- Remove old clothing
	for _, item in pairs(char:GetChildren()) do
		if item:IsA("Shirt") or item:IsA("Pants") then
			item:Destroy()
		end
	end

	-- Coolkidd shirt/pants asset IDs (replace with yours if needed)
	local shirtId = 180420064
	local pantsId = 180420097

	-- Add new clothing
	local shirt = Instance.new("Shirt", char)
	shirt.ShirtTemplate = "rbxassetid://" .. tostring(shirtId)

	local pants = Instance.new("Pants", char)
	pants.PantsTemplate = "rbxassetid://" .. tostring(pantsId)

	-- Add red particle effect around HumanoidRootPart
	local particle = Instance.new("ParticleEmitter")
	particle.Color = ColorSequence.new(Color3.new(1, 0, 0))
	particle.LightEmission = 0.7
	particle.Rate = 30
	particle.Lifetime = NumberRange.new(1)
	particle.Speed = NumberRange.new(2, 4)
	particle.SpreadAngle = Vector2.new(360, 360)
	particle.Parent = root
	particle.Name = "CoolkiddParticle"

	showMsg("You are now Coolkidd!")
end

becomeBtn.MouseButton1Click:Connect(function()
	applyCoolkidd()
end)

-- ESP toggle
local espEnabled = false
local espBtn = Instance.new("TextButton", pages[1])
espBtn.Size = UDim2.new(0, 120, 0, 30)
espBtn.Position = UDim2.new(0, 10, 0, 100)
espBtn.Text = "ESP OFF"
espBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
espBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
espBtn.Parent = pages[1]

local espBoxes = {}

local function createESP(player)
	if player == game.Players.LocalPlayer then return end
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	local box = Instance.new("BoxHandleAdornment")
	box.Adornee = hrp
	box.Size = Vector3.new(4, 6, 2)
	box.Transparency = 0.6
	box.Color3 = Color3.new(1, 0, 0)
	box.AlwaysOnTop = true
	box.ZIndex = 10
	box.Parent = hrp
	espBoxes[player] = box
end

local function removeESP(player)
	if espBoxes[player] then
		espBoxes[player]:Destroy()
		espBoxes[player] = nil
	end
end

local function toggleESP(state)
	espEnabled = state
	espBtn.Text = espEnabled and "ESP ON" or "ESP OFF"

	if espEnabled then
		for _, plr in pairs(game.Players:GetPlayers()) do
			createESP(plr)
		end
	else
		for _, box in pairs(espBoxes) do
			box:Destroy()
		end
		espBoxes = {}
	end
end

espBtn.MouseButton1Click:Connect(function()
	toggleESP(not espEnabled)
end)

game.Players.PlayerAdded:Connect(function(plr)
	if espEnabled then
		plr.CharacterAdded:Connect(function()
			createESP(plr)
		end)
	end
end)

game.Players.PlayerRemoving:Connect(function(plr)
	removeESP(plr)
end)

-- Teleport input box
local tpBox = Instance.new("TextBox", pages[1])
tpBox.Size = UDim2.new(0, 150, 0, 30)
tpBox.Position = UDim2.new(0, 10, 0, 140)
tpBox.PlaceholderText = "Enter Username or DisplayName"
tpBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tpBox.TextColor3 = Color3.fromRGB(255, 0, 0)
tpBox.ClearTextOnFocus = false
tpBox.TextWrapped = true

-- Teleport button
local tpBtn = Instance.new("TextButton", pages[1])
tpBtn.Size = UDim2.new(0, 120, 0, 30)
tpBtn.Position = UDim2.new(0, 170, 0, 140)
tpBtn.Text = "TP"
tpBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tpBtn.TextColor3 = Color3.fromRGB(255, 0, 0)

tpBtn.MouseButton1Click:Connect(function()
	local inputName = tpBox.Text:lower()
	local targetPlayer = nil
	for _, plr in pairs(game.Players:GetPlayers()) do
		if plr.Name:lower() == inputName or (plr.DisplayName and plr.DisplayName:lower() == inputName) then
			targetPlayer = plr
			break
		end
	end

	if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0) -- teleport above target
			showMsg("Teleported to " .. targetPlayer.Name)
		end
	else
		showMsg("Player not found or not loaded")
	end
end)

-- === PAGE 2 ===

local coolkidBtn = Instance.new("TextButton", pages[2])
coolkidBtn.Size = UDim2.new(0, 240, 0, 40)
coolkidBtn.Position = UDim2.new(0.5, -120, 0.1, 0)
coolkidBtn.Text = "Coolkidding Script"
coolkidBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
coolkidBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
coolkidBtn.Parent = pages[2]

coolkidBtn.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/cfsmi2/c00lguiv1/refs/heads/main/Main.lua", true))()
	showMsg("Coolkidding Script Loaded")
end)

local flingBtn = coolkidBtn:Clone()
flingBtn.Position = UDim2.new(0.5, -120, 0.6, 0)
flingBtn.Text = "GUI FLING FE"
flingBtn.Parent = pages[2]

flingBtn.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-fling-gui-13313"))()
	showMsg("GUI Fling Script Loaded")
end)

-- === PAGE 3 ===

local wsBox = Instance.new("TextBox", pages[3])
wsBox.Size = UDim2.new(0, 120, 0, 30)
wsBox.Position = UDim2.new(0, 10, 0, 10)
wsBox.PlaceholderText = "WalkSpeed"
wsBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
wsBox.TextColor3 = Color3.fromRGB(255, 0, 0)
wsBox.Parent = pages[3]

local jpBox = wsBox:Clone()
jpBox.Position = UDim2.new(0, 150, 0, 10)
jpBox.PlaceholderText = "JumpPower"
jpBox.Parent = pages[3]

local applyBtn = Instance.new("TextButton", pages[3])
applyBtn.Size = UDim2.new(0, 240, 0, 30)
applyBtn.Position = UDim2.new(0.5, -120, 0, 50)
applyBtn.Text = "Apply Speed/Jump"
applyBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
applyBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
applyBtn.Parent = pages[3]

applyBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		local ws = tonumber(wsBox.Text)
		local jp = tonumber(jpBox.Text)
		if ws then char.Humanoid.WalkSpeed = ws end
		if jp then char.Humanoid.JumpPower = jp end
		showMsg("Applied Stats!")
	end
end)

-- Fly toggle button on page 3
local flyToggle = false
local flyBtn = Instance.new("TextButton", pages[3])
flyBtn.Size = UDim2.new(0, 120, 0, 30)
flyBtn.Position = UDim2.new(0, 10, 0, 90)
flyBtn.Text = "Fly OFF"
flyBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
flyBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
flyBtn.Parent = pages[3]

local bodyVelocity, bodyGyro
local flying = false
local speed = 50

local function startFly()
	if flying then return end
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	bodyVelocity = Instance.new("BodyVelocity", root)
	bodyVelocity.MaxForce = Vector3.new(9e4, 9e4, 9e4)
	bodyVelocity.Velocity = Vector3.new(0,0,0)

	bodyGyro = Instance.new("BodyGyro", root)
	bodyGyro.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
	bodyGyro.CFrame = root.CFrame

	flying = true
end

local function stopFly()
	flying = false
	if bodyVelocity then
		bodyVelocity:Destroy()
		bodyVelocity = nil
	end
	if bodyGyro then
		bodyGyro:Destroy()
		bodyGyro = nil
	end
end

flyBtn.MouseButton1Click:Connect(function()
	flyToggle = not flyToggle
	if flyToggle then
		startFly()
		flyBtn.Text = "Fly ON"
		showMsg("Fly Enabled")
	else
		stopFly()
		flyBtn.Text = "Fly OFF"
		showMsg("Fly Disabled")
	end
end)

RunService.Stepped:Connect(function()
	if flying and player.Character then
		local root = player.Character:FindFirstChild("HumanoidRootPart")
		if root and bodyVelocity and bodyGyro then
			local cam = workspace.CurrentCamera
			local direction = Vector3.new(0,0,0)

			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				direction = direction + cam.CFrame.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				direction = direction - cam.CFrame.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				direction = direction - cam.CFrame.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				direction = direction + cam.CFrame.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				direction = direction + Vector3.new(0,1,0)
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				direction = direction - Vector3.new(0,1,0)
			end

			bodyVelocity.Velocity = direction.Unit * speed
			bodyGyro.CFrame = cam.CFrame
		end
	end
end)

-- Button connections

openButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = true
	openButton.Visible = false
end)

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	openButton.Visible = true
	-- Turn off noclip when closing
	noclip = false
	noclipBtn.Text = "Noclip OFF"
end)

nextBtn.MouseButton1Click:Connect(function()
	if currentPage < #pages then
		showPage(currentPage + 1)
	end
end)

backBtn.MouseButton1Click:Connect(function()
	if currentPage > 1 then
		showPage(currentPage - 1)
-- Discord Button

local discordButton = Instance.new("TextButton")

discordButton.Size = UDim2.new(1, -10, 0, 20)

discordButton.Position = UDim2.new(0, 5, 0, 140)

discordButton.BackgroundColor3 = Color3.fromRGB(60, 60, 200)

discordButton.Text = "Join Discord"

discordButton.TextColor3 = Color3.fromRGB(255, 255, 255)

discordButton.TextSize = 10

discordButton.Parent = gui2Frame

discordButton.MouseButton1Click:Connect(function()

setclipboard("https://discord.gg/wvPhxMjR") -- Copies link to clipboard

end)
	end
end)
