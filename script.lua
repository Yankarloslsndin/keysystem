-- ⚠️ IMPORTANT: Put this code at the VERY TOP of your Main Script (before obfuscating) ⚠️

local ProtectionConfig = {
    -- 🔴 CRITICAL: This MUST exactly match the 'Secret' value in your Key System's Config!
    -- If your Key System has: Secret = "Test"
    -- Then this must also be: SecretKey = "Test"
    SecretKey = "Zeal",
    
    -- The name of your Hub (shown in the kick message if they try to bypass)
    HubName = "VELIX"
}

-- Anti-Bypass Logic: Checks if the Key System successfully set the global variable
if not _G[ProtectionConfig.SecretKey] then
    local player = game:GetService("Players").LocalPlayer
    if player then
        player:Kick("\n🛡️ Unauthorized Execution 🛡️\n\nPlease use the official Key System to run " .. ProtectionConfig.HubName)
    end
    return -- Stops the rest of the script from loading!
end

-------------------------------------------------------------------------------
-- 👇 YOUR MAIN SCRIPT CODE STARTS HERE 👇
-------------------------------------------------------------------------------

print(ProtectionConfig.HubName .. " Loaded Successfully!")


local VelixGray_1 = Instance.new("ScreenGui")
local Open_1 = Instance.new("ImageButton")
local UICorner_1 = Instance.new("UICorner")
local Main_1 = Instance.new("Frame")
local Header_1 = Instance.new("Frame")
local Close_1 = Instance.new("ImageButton")
local Title_1 = Instance.new("TextLabel")
local Background_1 = Instance.new("Frame")
local ScrollingFrame_1 = Instance.new("ScrollingFrame")

-- Estructuras de las secciones
local FlyFrame_1 = Instance.new("Frame")
local NoclipFrame_1 = Instance.new("Frame")
local HitboxFrame_1 = Instance.new("Frame")
local ChatBubbleFrame_1 = Instance.new("Frame")

-- Propiedades de la GUI Principal
VelixGray_1.Name = "VelixGray"
VelixGray_1.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
VelixGray_1.ResetOnSpawn = false

Open_1.Name = "Open"
Open_1.Parent = VelixGray_1
Open_1.Position = UDim2.new(0.474948525, 0, 0.015457788, 0)
Open_1.Size = UDim2.new(0, 100, 0, 100)
Open_1.Image = "rbxassetid://73545136834585"

UICorner_1.CornerRadius = UDim.new(0, 20)
UICorner_1.Parent = Open_1

Main_1.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
Main_1.Name = "Main"
Main_1.Parent = VelixGray_1
Main_1.Position = UDim2.new(0.251887441, 0, 0.146254465, 0)
Main_1.Size = UDim2.new(0, 767, 0, 655)
Main_1.Visible = false

Header_1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Header_1.Name = "Header"
Header_1.Parent = Main_1
Header_1.Size = UDim2.new(0, 767, 0, 99)

Close_1.Name = "Close"
Close_1.Parent = Header_1
Close_1.Position = UDim2.new(0.89308995, 0, 0.18571426, 0)
Close_1.Size = UDim2.new(0, 68, 0, 62)
Close_1.Image = "rbxassetid://96497028815799"

Title_1.BackgroundTransparency = 1
Title_1.Parent = Header_1
Title_1.Position = UDim2.new(0.048239894, 0, 0, 0)
Title_1.Size = UDim2.new(0, 642, 0, 100)
Title_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Title_1.Text = "Velix"
Title_1.TextColor3 = Color3.fromRGB(127, 127, 127)
Title_1.TextScaled = true

Background_1.BackgroundColor3 = Color3.fromRGB(108, 108, 108)
Background_1.Parent = Main_1
Background_1.Position = UDim2.new(0.01303781, 0, 0.163358778, 0)
Background_1.Size = UDim2.new(0, 743, 0, 528)

ScrollingFrame_1.BackgroundTransparency = 1
ScrollingFrame_1.Parent = Background_1
ScrollingFrame_1.Size = UDim2.new(0, 743, 0, 528)
ScrollingFrame_1.CanvasSize = UDim2.new(0, 0, 2.5, 0)

----------------------------------------------------------------
-- SECCIÓN FLY
----------------------------------------------------------------
FlyFrame_1.BackgroundColor3 = Color3.fromRGB(158, 158, 158)
FlyFrame_1.Parent = ScrollingFrame_1
FlyFrame_1.Position = UDim2.new(0.01345895, 0, 0.011363636, 0)
FlyFrame_1.Size = UDim2.new(0, 710, 0, 184)

local Title_Fly = Instance.new("TextLabel", FlyFrame_1)
Title_Fly.BackgroundTransparency = 1
Title_Fly.Position = UDim2.new(0.047887325, 0, -0.167709678, 0)
Title_Fly.Size = UDim2.new(0, 642, 0, 100)
Title_Fly.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Title_Fly.Text = "Fly"
Title_Fly.TextColor3 = Color3.fromRGB(95, 95, 95)
Title_Fly.TextScaled = true

local PlayerUsarname_1 = Instance.new("TextBox", FlyFrame_1)
PlayerUsarname_1.Position = UDim2.new(0.047887325, 0, 0.532608688, 0)
PlayerUsarname_1.Size = UDim2.new(0, 200, 0, 50)
PlayerUsarname_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
PlayerUsarname_1.PlaceholderText = "Username"
PlayerUsarname_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
PlayerUsarname_1.TextScaled = true

local Speed_1 = Instance.new("TextBox", FlyFrame_1)
Speed_1.Position = UDim2.new(0.646478891, 0, 0.532608688, 0)
Speed_1.Size = UDim2.new(0, 200, 0, 50)
Speed_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
Speed_1.PlaceholderText = "Speed"
Speed_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Speed_1.TextScaled = true

local FlyButton_1 = Instance.new("TextButton", FlyFrame_1)
FlyButton_1.Position = UDim2.new(0.349295765, 0, 0.375, 0)
FlyButton_1.Size = UDim2.new(0, 200, 0, 50)
FlyButton_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
FlyButton_1.Text = "Fly"
FlyButton_1.TextColor3 = Color3.fromRGB(127, 127, 127)
FlyButton_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
FlyButton_1.TextScaled = true

----------------------------------------------------------------
-- SECCIÓN NOCLIP
----------------------------------------------------------------
NoclipFrame_1.BackgroundColor3 = Color3.fromRGB(158, 158, 158)
NoclipFrame_1.Parent = ScrollingFrame_1
NoclipFrame_1.Position = UDim2.new(0.016150741, 0, 0.200757578, 0)
NoclipFrame_1.Size = UDim2.new(0, 710, 0, 184)

local Title_Noclip = Instance.new("TextLabel", NoclipFrame_1)
Title_Noclip.BackgroundTransparency = 1
Title_Noclip.Position = UDim2.new(0.045070421, 0, -0.178579241, 0)
Title_Noclip.Size = UDim2.new(0, 642, 0, 100)
Title_Noclip.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Title_Noclip.Text = "Noclip"
Title_Noclip.TextColor3 = Color3.fromRGB(95, 95, 95)
Title_Noclip.TextScaled = true

local PlayerUsarname_2 = Instance.new("TextBox", NoclipFrame_1)
PlayerUsarname_2.Position = UDim2.new(0.0943662, 0, 0.494565219, 0)
PlayerUsarname_2.Size = UDim2.new(0, 200, 0, 50)
PlayerUsarname_2.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
PlayerUsarname_2.PlaceholderText = "Username"
PlayerUsarname_2.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
PlayerUsarname_2.TextScaled = true

local NoclipButton_1 = Instance.new("TextButton", NoclipFrame_1)
NoclipButton_1.Position = UDim2.new(0.567605615, 0, 0.494565219, 0)
NoclipButton_1.Size = UDim2.new(0, 200, 0, 50)
NoclipButton_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
NoclipButton_1.Text = "Toggle"
NoclipButton_1.TextColor3 = Color3.fromRGB(127, 127, 127)
NoclipButton_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
NoclipButton_1.TextScaled = true

----------------------------------------------------------------
-- SECCIÓN HITBOX
----------------------------------------------------------------
HitboxFrame_1.BackgroundColor3 = Color3.fromRGB(158, 158, 158)
HitboxFrame_1.Parent = ScrollingFrame_1
HitboxFrame_1.Position = UDim2.new(0.016150741, 0, 0.392045468, 0)
HitboxFrame_1.Size = UDim2.new(0, 710, 0, 184)

local Title_Hitbox = Instance.new("TextLabel", HitboxFrame_1)
Title_Hitbox.BackgroundTransparency = 1
Title_Hitbox.Position = UDim2.new(0.045070421, 0, -0.178579241, 0)
Title_Hitbox.Size = UDim2.new(0, 642, 0, 100)
Title_Hitbox.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Title_Hitbox.Text = "HitboxExpand"
Title_Hitbox.TextColor3 = Color3.fromRGB(95, 95, 95)
Title_Hitbox.TextScaled = true

local HowMany_1 = Instance.new("TextBox", HitboxFrame_1)
HowMany_1.Position = UDim2.new(0.364788741, 0, 0.679347813, 0)
HowMany_1.Size = UDim2.new(0, 200, 0, 50)
HowMany_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
HowMany_1.PlaceholderText = "Studs"
HowMany_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
HowMany_1.TextScaled = true

local ExpandHitboxButton_1 = Instance.new("TextButton", HitboxFrame_1)
ExpandHitboxButton_1.Position = UDim2.new(0.367605627, 0, 0.277173907, 0)
ExpandHitboxButton_1.Size = UDim2.new(0, 200, 0, 50)
ExpandHitboxButton_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
ExpandHitboxButton_1.Text = "Expand"
ExpandHitboxButton_1.TextColor3 = Color3.fromRGB(127, 127, 127)
ExpandHitboxButton_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
ExpandHitboxButton_1.TextScaled = true

----------------------------------------------------------------
-- SECCIÓN BUBBLE CHAT
----------------------------------------------------------------
ChatBubbleFrame_1.BackgroundColor3 = Color3.fromRGB(158, 158, 158)
ChatBubbleFrame_1.Parent = ScrollingFrame_1
ChatBubbleFrame_1.Position = UDim2.new(0.016, 0, 0.587, 0)
ChatBubbleFrame_1.Size = UDim2.new(0, 709, 0, 182)

local Title_Bubble = Instance.new("TextLabel", ChatBubbleFrame_1)
Title_Bubble.BackgroundTransparency = 1
Title_Bubble.Position = UDim2.new(0.050704226, 0, -0.297000289, 0)
Title_Bubble.Size = UDim2.new(0, 642, 0, 100)
Title_Bubble.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Title_Bubble.Text = "BubbleChat"
Title_Bubble.TextColor3 = Color3.fromRGB(95, 95, 95)
Title_Bubble.TextScaled = true

local Usarname_1 = Instance.new("TextBox", ChatBubbleFrame_1)
Usarname_1.Position = UDim2.new(0.031925518, 0, 0.602424681, 0)
Usarname_1.Size = UDim2.new(0, 200, 0, 50)
Usarname_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
Usarname_1.PlaceholderText = "PlayerName"
Usarname_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Usarname_1.TextScaled = true

local SendBubbleButton_1 = Instance.new("TextButton", ChatBubbleFrame_1)
SendBubbleButton_1.Position = UDim2.new(0.367605627, 0, 0.277173907, 0)
SendBubbleButton_1.Size = UDim2.new(0, 200, 0, 50)
SendBubbleButton_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
SendBubbleButton_1.Text = "Send"
SendBubbleButton_1.TextColor3 = Color3.fromRGB(127, 127, 127)
SendBubbleButton_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
SendBubbleButton_1.TextScaled = true

local Text_1 = Instance.new("TextBox", ChatBubbleFrame_1)
Text_1.Position = UDim2.new(0.692010164, 0, 0.602424681, 0)
Text_1.Size = UDim2.new(0, 200, 0, 50)
Text_1.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
Text_1.PlaceholderText = "TEXT"
Text_1.FontFace = Font.new("rbxasset://fonts/families/Fondamento.json")
Text_1.TextScaled = true

----------------------------------------------------------------
-- LÓGICA DE FUNCIONAMIENTO (SISTEMA INTEGRADO)
----------------------------------------------------------------
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ChatService = game:GetService("Chat")

local function getPlayer(name)
	name = name:lower()
	for _, p in pairs(game.Players:GetPlayers()) do
		if p.Name:lower() == name or p.DisplayName:lower() == name then return p end
	end
	return nil
end

-- 1. Arrastre Botón Open
local dragging, dragInput, dragStart, startPos
Open_1.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true dragStart = input.Position startPos = Open_1.Position
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
	end
end)
Open_1.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end)
UIS.InputChanged:Connect(function(input) if input == dragInput and dragging then
	local delta = input.Position - dragStart
	Open_1.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end end)

-- 2. Mostrar/Ocultar
Open_1.MouseButton1Click:Connect(function() Main_1.Visible = true end)
Close_1.MouseButton1Click:Connect(function() Main_1.Visible = false end)

-- 3. Lógica Fly
local flying, bv, bg = false, nil, nil
FlyButton_1.MouseButton1Click:Connect(function()
	local target = getPlayer(PlayerUsarname_1.Text)
	if not target or not target.Character then FlyButton_1.Text = "Not Found" task.wait(1) FlyButton_1.Text = "Fly" return end
	flying = not flying
	if flying then
		FlyButton_1.Text = "Unfly" FlyButton_1.TextColor3 = Color3.new(1, 0, 0)
		target.Character.Humanoid.PlatformStand = true
		bv = Instance.new("BodyVelocity", target.Character.HumanoidRootPart)
		bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bg = Instance.new("BodyGyro", target.Character.HumanoidRootPart)
		bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
		task.spawn(function()
			while flying and target.Character do
				local cam = workspace.CurrentCamera.CFrame
				local dir = Vector3.zero
				if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.RightVector end
				if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.RightVector end
				if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
				if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir -= Vector3.new(0, 1, 0) end
				bv.Velocity = dir * (tonumber(Speed_1.Text) or 50)
				bg.CFrame = cam
				RunService.RenderStepped:Wait()
			end
		end)
	else
		FlyButton_1.Text = "Fly" FlyButton_1.TextColor3 = Color3.fromRGB(127, 127, 127)
		if target.Character then target.Character.Humanoid.PlatformStand = false end
		if bv then bv:Destroy() end if bg then bg:Destroy() end
	end
end)

-- 4. Lógica Noclip
local noclipActive, noclipConn = false, nil
NoclipButton_1.MouseButton1Click:Connect(function()
	local target = getPlayer(PlayerUsarname_2.Text)
	if not target or not target.Character then return end
	noclipActive = not noclipActive
	NoclipButton_1.Text = noclipActive and "ON" or "Toggle"
	if noclipActive then
		noclipConn = RunService.Stepped:Connect(function()
			if target.Character then
				for _, v in pairs(target.Character:GetDescendants()) do
					if v:IsA("BasePart") then v.CanCollide = false end
				end
			end
		end)
	else if noclipConn then noclipConn:Disconnect() end end
end)

-- 5. Lógica Hitbox Permanente (Auto-Apply)
local hitboxSize = 0
local hitboxEnabled = false

local function applyHitbox(player)
	if player ~= game.Players.LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		local hrp = player.Character.HumanoidRootPart
		hrp.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
		hrp.Transparency = 0.5
		hrp.Color = Color3.fromRGB(0, 170, 255)
		hrp.Material = Enum.Material.Neon
		hrp.CanCollide = false
	end
end

ExpandHitboxButton_1.MouseButton1Click:Connect(function()
	hitboxSize = tonumber(HowMany_1.Text) or 10
	hitboxEnabled = true
	for _, p in pairs(game.Players:GetPlayers()) do applyHitbox(p) end
end)

-- Bucle de persistencia de Hitbox
task.spawn(function()
	while true do
		if hitboxEnabled then
			for _, p in pairs(game.Players:GetPlayers()) do applyHitbox(p) end
		end
		task.wait(1)
	end
end)

-- 6. Lógica Bubble Chat (Server Side visual)
SendBubbleButton_1.MouseButton1Click:Connect(function()
	local target = getPlayer(Usarname_1.Text)
	if target and target.Character and target.Character:FindFirstChild("Head") then
		ChatService:Chat(target.Character.Head, Text_1.Text, Enum.ChatColor.White)
	end
end)
