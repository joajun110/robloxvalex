local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local Config = {
	MenuOpen = true,
	MenuKey = Enum.KeyCode.Insert,
	Aimbot = {
		Enabled = false,
		AlwaysLock = false,
		TargetHead = true,
		Prediction = true,
		WallCheck = true,
		TeamCheck = true,
		ShowFOV = true,
		FOV = 220,
		Strength = 85,
	},
	ESP = {
		Enabled = false,
		Boxes = true,
		Health = true,
		Tags = true,
		TeamCheck = true,
		MaxDist = 1200,
	},
	Misc = {
		Spinbot = false,
		SpinSpeed = 28,
		SpeedBoost = false,
		WalkSpeed = 24,
		JumpBoost = false,
		JumpPower = 62,
	},
}

local function getGuiRoot()
	local ok, h = pcall(function() return gethui and gethui() or CoreGui end)
	return (ok and h) or player:WaitForChild("PlayerGui")
end

pcall(function()
	local r = getGuiRoot()
	if r:FindFirstChild("RookieCompactUI") then r.RookieCompactUI:Destroy() end
	local pg = player:FindFirstChild("PlayerGui")
	if pg and pg:FindFirstChild("RookieCompactUI") then pg.RookieCompactUI:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "RookieCompactUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 1000
gui.Parent = getGuiRoot()

local C_BG = Color3.fromRGB(11, 12, 15)
local C_PANEL = Color3.fromRGB(16, 17, 22)
local C_ROW = Color3.fromRGB(24, 26, 33)
local C_BORDER = Color3.fromRGB(52, 56, 70)
local C_ACCENT = Color3.fromRGB(72, 126, 232)
local C_TEXT = Color3.fromRGB(245, 247, 252)
local C_MUTED = Color3.fromRGB(155, 162, 180)
local C_OFF = Color3.fromRGB(42, 45, 56)

local win = Instance.new("Frame")
win.Size = UDim2.fromOffset(460, 285)
win.Position = UDim2.fromOffset(80, 80)
win.BackgroundColor3 = C_BG
win.BorderSizePixel = 0
win.Visible = Config.MenuOpen
win.Parent = gui
local winStroke = Instance.new("UIStroke", win)
winStroke.Color = C_BORDER
winStroke.Thickness = 1.2

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 22)
topBar.BackgroundColor3 = C_PANEL
topBar.BorderSizePixel = 0
topBar.Parent = win

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -12, 1, 0)
titleLbl.Position = UDim2.fromOffset(6, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "ROOKIE // RIVALS  -  COMPACT"
titleLbl.TextColor3 = C_TEXT
titleLbl.Font = Enum.Font.Code
titleLbl.TextSize = 13
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Parent = topBar

do
	local drag, startInp, startPos = false, Vector3.zero, win.Position
	topBar.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			drag, startInp, startPos = true, i.Position, win.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
			local d = i.Position - startInp
			win.Position = UDim2.fromOffset(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
	end)
end

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, 0, 0, 22)
tabBar.Position = UDim2.fromOffset(0, 22)
tabBar.BackgroundColor3 = C_BG
tabBar.BorderSizePixel = 0
tabBar.Parent = win
local tabStroke = Instance.new("UIStroke", tabBar)
tabStroke.Color = C_BORDER
tabStroke.Thickness = 1

local tabLayout = Instance.new("UIListLayout", tabBar)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder

local body = Instance.new("Frame")
body.Size = UDim2.new(1, -8, 1, -50)
body.Position = UDim2.fromOffset(4, 46)
body.BackgroundTransparency = 1
body.Parent = win

local tabBtns, tabPages, refreshers = {}, {}, {}

local function selectTab(name)
	for k, p in pairs(tabPages) do p.Visible = (k == name) end
	for k, b in pairs(tabBtns) do
		b.BackgroundColor3 = (k == name) and C_ACCENT or C_PANEL
		b.TextColor3 = (k == name) and Color3.new(1, 1, 1) or C_MUTED
	end
end

local function makeTab(name, order)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.25, 0, 1, 0)
	b.LayoutOrder = order
	b.Text = name
	b.Font = Enum.Font.Code
	b.TextSize = 14
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.Parent = tabBar
	local s = Instance.new("UIStroke", b)
	s.Color = C_BORDER
	s.Thickness = 1
	b.MouseButton1Click:Connect(function() selectTab(name) end)
	tabBtns[name] = b

	local page = Instance.new("Frame")
	page.Size = UDim2.fromScale(1, 1)
	page.BackgroundTransparency = 1
	page.Visible = false
	page.Parent = body

	local function makeCol(xScale, xOff, header)
		local box = Instance.new("Frame")
		box.Size = UDim2.new(0.5, -3, 1, 0)
		box.Position = UDim2.new(xScale, xOff, 0, 0)
		box.BackgroundColor3 = C_PANEL
		box.BorderSizePixel = 0
		box.Parent = page
		local bs = Instance.new("UIStroke", box)
		bs.Color = C_BORDER
		bs.Thickness = 1

		local hBar = Instance.new("Frame")
		hBar.Size = UDim2.new(1, 0, 0, 18)
		hBar.BackgroundColor3 = C_ROW
		hBar.BorderSizePixel = 0
		hBar.Parent = box

		local hLine = Instance.new("Frame")
		hLine.Size = UDim2.new(1, 0, 0, 1)
		hLine.Position = UDim2.new(0, 0, 1, -1)
		hLine.BackgroundColor3 = C_ACCENT
		hLine.BorderSizePixel = 0
		hLine.Parent = hBar

		local hLbl = Instance.new("TextLabel")
		hLbl.Size = UDim2.new(1, -6, 1, 0)
		hLbl.Position = UDim2.fromOffset(4, 0)
		hLbl.BackgroundTransparency = 1
		hLbl.Text = header
		hLbl.TextColor3 = C_TEXT
		hLbl.Font = Enum.Font.Code
		hLbl.TextSize = 13
		hLbl.TextXAlignment = Enum.TextXAlignment.Center
		hLbl.Parent = hBar

		local sf = Instance.new("ScrollingFrame")
		sf.Size = UDim2.new(1, 0, 1, -18)
		sf.Position = UDim2.fromOffset(0, 18)
		sf.BackgroundTransparency = 1
		sf.ScrollBarThickness = 2
		sf.CanvasSize = UDim2.new()
		sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
		sf.Parent = box

		local l = Instance.new("UIListLayout", sf)
		l.Padding = UDim.new(0, 2)
		local p = Instance.new("UIPadding", sf)
		p.PaddingTop = UDim.new(0, 3)
		p.PaddingLeft = UDim.new(0, 3)
		p.PaddingRight = UDim.new(0, 3)
		p.PaddingBottom = UDim.new(0, 3)
		return sf
	end

	tabPages[name] = page
	return makeCol(0, 0, name .. " // CORE"), makeCol(0.5, 3, name .. " // TUNE")
end

local function addToggle(parent, label, getFn, setFn)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, 0, 0, 20)
	row.BackgroundColor3 = C_ROW
	row.Text = ""
	row.BorderSizePixel = 0
	row.AutoButtonColor = false
	row.Parent = parent
	local rs = Instance.new("UIStroke", row)
	rs.Color = C_BORDER
	rs.Thickness = 1

	local box = Instance.new("Frame")
	box.Size = UDim2.fromOffset(12, 12)
	box.Position = UDim2.new(0, 4, 0.5, -6)
	box.BorderSizePixel = 0
	box.Parent = row

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -22, 1, 0)
	lbl.Position = UDim2.fromOffset(20, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = C_TEXT
	lbl.Font = Enum.Font.Code
	lbl.TextSize = 13
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = row

	local function sync()
		box.BackgroundColor3 = getFn() and C_ACCENT or C_OFF
	end
	row.MouseButton1Click:Connect(function() setFn(not getFn()); sync() end)
	table.insert(refreshers, sync)
	sync()
end

local function addSlider(parent, label, minV, maxV, getFn, setFn)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 26)
	holder.BackgroundColor3 = C_ROW
	holder.BorderSizePixel = 0
	holder.Parent = parent
	local hs = Instance.new("UIStroke", holder)
	hs.Color = C_BORDER
	hs.Thickness = 1

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -8, 0, 14)
	lbl.Position = UDim2.fromOffset(4, 0)
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = C_TEXT
	lbl.Font = Enum.Font.Code
	lbl.TextSize = 13
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = holder

	local track = Instance.new("TextButton")
	track.Size = UDim2.new(1, -8, 0, 8)
	track.Position = UDim2.fromOffset(4, 15)
	track.BackgroundColor3 = C_OFF
	track.Text = ""
	track.BorderSizePixel = 0
	track.AutoButtonColor = false
	track.Parent = holder

	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = C_ACCENT
	fill.BorderSizePixel = 0
	fill.Parent = track

	local function apply(v)
		local r = math.clamp(math.floor(v + 0.5), minV, maxV)
		setFn(r)
		local a = math.clamp((r - minV) / math.max(maxV - minV, 1), 0, 1)
		fill.Size = UDim2.fromScale(a, 1)
		lbl.Text = string.format("%s: %d", label, r)
	end

	local holding = false
	local function setX(x)
		local a = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		apply(minV + (maxV - minV) * a)
	end
	track.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then holding = true; setX(i.Position.X) end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if holding and i.UserInputType == Enum.UserInputType.MouseMovement then setX(i.Position.X) end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then holding = false end
	end)
	table.insert(refreshers, function() apply(getFn()) end)
	apply(getFn())
end

local function addBtn(parent, text, fn)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 22)
	b.BackgroundColor3 = C_ROW
	b.Text = text
	b.TextColor3 = C_TEXT
	b.Font = Enum.Font.Code
	b.TextSize = 13
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.Parent = parent
	local bs = Instance.new("UIStroke", b)
	bs.Color = C_BORDER
	bs.Thickness = 1
	b.MouseButton1Click:Connect(fn)
end

local aimL, aimR = makeTab("AIM", 1)
local espL, espR = makeTab("ESP", 2)
local miscL, miscR = makeTab("MISC", 3)
local cfgL, cfgR = makeTab("CFG", 4)

addToggle(aimL, "Enabled", function() return Config.Aimbot.Enabled end, function(v) Config.Aimbot.Enabled = v end)
addToggle(aimL, "Always Lock", function() return Config.Aimbot.AlwaysLock end, function(v) Config.Aimbot.AlwaysLock = v end)
addToggle(aimL, "Head Priority", function() return Config.Aimbot.TargetHead end, function(v) Config.Aimbot.TargetHead = v end)
addToggle(aimL, "Predict Move", function() return Config.Aimbot.Prediction end, function(v) Config.Aimbot.Prediction = v end)
addToggle(aimL, "Wall Check", function() return Config.Aimbot.WallCheck end, function(v) Config.Aimbot.WallCheck = v end)
addToggle(aimL, "Team Check", function() return Config.Aimbot.TeamCheck end, function(v) Config.Aimbot.TeamCheck = v end)
addToggle(aimL, "Show FOV", function() return Config.Aimbot.ShowFOV end, function(v) Config.Aimbot.ShowFOV = v end)
addSlider(aimR, "FOV", 40, 500, function() return Config.Aimbot.FOV end, function(v) Config.Aimbot.FOV = v end)
addSlider(aimR, "Strength %", 10, 100, function() return Config.Aimbot.Strength end, function(v) Config.Aimbot.Strength = v end)

addToggle(espL, "ESP Enabled", function() return Config.ESP.Enabled end, function(v) Config.ESP.Enabled = v end)
addToggle(espL, "Box ESP", function() return Config.ESP.Boxes end, function(v) Config.ESP.Boxes = v end)
addToggle(espL, "Health Bar", function() return Config.ESP.Health end, function(v) Config.ESP.Health = v end)
addToggle(espL, "Info Tags", function() return Config.ESP.Tags end, function(v) Config.ESP.Tags = v end)
addToggle(espL, "Team Check", function() return Config.ESP.TeamCheck end, function(v) Config.ESP.TeamCheck = v end)
addSlider(espR, "Max Dist", 100, 3000, function() return Config.ESP.MaxDist end, function(v) Config.ESP.MaxDist = v end)

addToggle(miscL, "Spinbot", function() return Config.Misc.Spinbot end, function(v) Config.Misc.Spinbot = v end)
addToggle(miscL, "Speed", function() return Config.Misc.SpeedBoost end, function(v) Config.Misc.SpeedBoost = v end)
addToggle(miscL, "Jump", function() return Config.Misc.JumpBoost end, function(v) Config.Misc.JumpBoost = v end)
addSlider(miscR, "Spin", 5, 60, function() return Config.Misc.SpinSpeed end, function(v) Config.Misc.SpinSpeed = v end)
addSlider(miscR, "WalkSpeed", 16, 65, function() return Config.Misc.WalkSpeed end, function(v) Config.Misc.WalkSpeed = v end)
addSlider(miscR, "JumpPower", 50, 120, function() return Config.Misc.JumpPower end, function(v) Config.Misc.JumpPower = v end)

local CFG_PATH = "rookie_compact_cfg.json"
addBtn(cfgL, "Save Config", function()
	if writefile then pcall(writefile, CFG_PATH, HttpService:JSONEncode(Config)) end
end)
addBtn(cfgR, "Load Config", function()
	if isfile and readfile and isfile(CFG_PATH) then
		local ok, d = pcall(function() return HttpService:JSONDecode(readfile(CFG_PATH)) end)
		if ok and type(d) == "table" then
			for grp, tbl in pairs(d) do
				if Config[grp] and type(tbl) == "table" then
					for k, v in pairs(tbl) do if Config[grp][k] ~= nil then Config[grp][k] = v end end
				end
			end
			for _, fn in ipairs(refreshers) do fn() end
		end
	end
end)

selectTab("AIM")

local hasDrawing = pcall(function() return Drawing and Drawing.new end)
local function newD(cls, props)
	if not hasDrawing then return nil end
	local ok, o = pcall(Drawing.new, cls)
	if not ok or not o then return nil end
	for k, v in pairs(props) do o[k] = v end
	return o
end

local fovCircle = newD("Circle", {
	Thickness = 1.5, NumSides = 64, Filled = false,
	Color = C_ACCENT, Transparency = 0.8, Visible = false,
})

local espCache = {}
local function makeEsp(plr)
	if espCache[plr] then return end
	espCache[plr] = {
		BoxOut = newD("Square", { Thickness = 3, Filled = false, Color = Color3.new(0, 0, 0), Transparency = 0.75, Visible = false }),
		Box = newD("Square", { Thickness = 1.5, Filled = false, Transparency = 1, Visible = false }),
		HpBg = newD("Line", { Thickness = 4, Color = Color3.fromRGB(20, 20, 24), Transparency = 0.85, Visible = false }),
		HpBar = newD("Line", { Thickness = 2, Color = Color3.fromRGB(80, 255, 130), Transparency = 1, Visible = false }),
		Tag = newD("Text", { Size = 13, Center = true, Outline = true, Color = Color3.new(1, 1, 1), Visible = false }),
	}
end

local function hideEsp(e)
	for _, d in pairs(e) do if d then d.Visible = false end end
end

local function dropEsp(plr)
	local e = espCache[plr]
	if not e then return end
	for _, d in pairs(e) do pcall(function() d:Remove() end) end
	espCache[plr] = nil
end

for _, p in ipairs(Players:GetPlayers()) do if p ~= player then makeEsp(p) end end
Players.PlayerAdded:Connect(function(p) if p ~= player then makeEsp(p) end end)
Players.PlayerRemoving:Connect(dropEsp)

local function isEnemy(plr)
	if not plr or plr == player then return false end
	local myT = player.Team and tostring(player.Team) or tostring(player:GetAttribute("Team") or "")
	local thT = plr.Team and tostring(plr.Team) or tostring(plr:GetAttribute("Team") or "")
	if myT ~= "" and thT ~= "" then return myT ~= thT end
	return true
end

local function getAimPt(cam, char)
	local head = char:FindFirstChild("Head")
	local ut = char:FindFirstChild("UpperTorso")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local basePos = (Config.Aimbot.TargetHead and head and (head.Position + Vector3.new(0, 0.12, 0)))
		or (ut and (ut.Position + Vector3.new(0, 0.1, 0)))
		or (hrp and (hrp.Position + Vector3.new(0, 0.8, 0)))
		or (head and head.Position)
	if not basePos then return nil end
	if Config.Aimbot.Prediction and hrp then
		local v = hrp.AssemblyLinearVelocity
		local dist = (basePos - cam.CFrame.Position).Magnitude
		basePos = basePos + Vector3.new(v.X, v.Y * 0.45, v.Z) * math.clamp(dist / 1400, 0, 0.08)
	end
	return basePos
end

local function clearWall(cam, pt, char)
	if not Config.Aimbot.WallCheck then return true end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { cam, player.Character, char }
	local hit = Workspace:Raycast(cam.CFrame.Position, pt - cam.CFrame.Position, params)
	return hit == nil or hit.Instance:IsDescendantOf(char)
end

local function findTarget(cam, center)
	local bestPt, bestScore = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if (not Config.Aimbot.TeamCheck or isEnemy(plr)) and plr.Character then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local pt = getAimPt(cam, plr.Character)
				if pt then
					local sp, on = cam:WorldToViewportPoint(pt)
					if on and sp.Z > 0 then
						local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
						if d <= Config.Aimbot.FOV and clearWall(cam, pt, plr.Character) then
							local sc = d + sp.Z * 0.02
							if sc < bestScore then bestScore, bestPt = sc, pt end
						end
					end
				end
			end
		end
	end
	return bestPt
end

UserInputService.InputBegan:Connect(function(i, gp)
	if not gp and i.KeyCode == Config.MenuKey then
		Config.MenuOpen = not Config.MenuOpen
		win.Visible = Config.MenuOpen
	end
end)

pcall(function() RunService:UnbindFromRenderStep("RookieCompactStep") end)
RunService:BindToRenderStep("RookieCompactStep", Enum.RenderPriority.Camera.Value + 2, function(dt)
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	local center = (UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter)
		and Vector2.new(vp.X * 0.5, vp.Y * 0.5)
		or UserInputService:GetMouseLocation()

	if fovCircle then
		fovCircle.Visible = Config.Aimbot.Enabled and Config.Aimbot.ShowFOV and Config.MenuOpen
		fovCircle.Position = center
		fovCircle.Radius = Config.Aimbot.FOV
	end

	local myHum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	local myHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if myHum and myHum.Health > 0 then
		if Config.Misc.SpeedBoost then myHum.WalkSpeed = Config.Misc.WalkSpeed end
		if Config.Misc.JumpBoost then myHum.UseJumpPower = true; myHum.JumpPower = Config.Misc.JumpPower end
	end

	for plr, e in pairs(espCache) do
		local char = plr.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local dist = hrp and math.floor((hrp.Position - cam.CFrame.Position).Magnitude) or math.huge
		if not hasDrawing or not Config.ESP.Enabled or not char or not hrp or not hum or hum.Health <= 0
			or (Config.ESP.TeamCheck and not isEnemy(plr)) or dist > Config.ESP.MaxDist then
			hideEsp(e)
		else
			local topSp, topOk = cam:WorldToViewportPoint(hrp.Position + Vector3.new(0, 2.8, 0))
			local botSp, botOk = cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3.2, 0))
			local h = math.abs(botSp.Y - topSp.Y)
			if (not topOk and not botOk) or (topSp.Z <= 0 and botSp.Z <= 0) or h < 4 then
				hideEsp(e)
			else
				local w = h * 0.55
				local cx = (topSp.X + botSp.X) * 0.5
				local ty = math.min(topSp.Y, botSp.Y)
				local by = ty + h
				local col = isEnemy(plr) and Color3.fromRGB(255, 70, 95) or Color3.fromRGB(72, 178, 255)
				if Config.ESP.Boxes then
					local p, s = Vector2.new(cx - w * 0.5, ty), Vector2.new(w, h)
					e.BoxOut.Position, e.BoxOut.Size, e.BoxOut.Visible = p, s, true
					e.Box.Position, e.Box.Size, e.Box.Color, e.Box.Visible = p, s, col, true
				else
					e.Box.Visible, e.BoxOut.Visible = false, false
				end
				if Config.ESP.Health then
					local r = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
					local bx = cx - w * 0.5 - 5
					e.HpBg.From, e.HpBg.To, e.HpBg.Visible = Vector2.new(bx, ty), Vector2.new(bx, by), true
					e.HpBar.From, e.HpBar.To = Vector2.new(bx, by - h * r), Vector2.new(bx, by)
					e.HpBar.Color, e.HpBar.Visible = Color3.fromRGB(255 * (1 - r), 255 * r, 70), true
				else
					e.HpBar.Visible, e.HpBg.Visible = false, false
				end
				if Config.ESP.Tags then
					e.Tag.Text = string.format("%s [%dm] %dHP", plr.DisplayName, dist, math.max(0, math.floor(hum.Health)))
					e.Tag.Position, e.Tag.Color, e.Tag.Visible = Vector2.new(cx, ty - 15), col, true
				else
					e.Tag.Visible = false
				end
			end
		end
	end

	local active = Config.Aimbot.Enabled and (Config.Aimbot.AlwaysLock or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2))
	if active then
		local pt = findTarget(cam, center)
		if pt then
			local alpha = math.clamp((Config.Aimbot.Strength / 100) * math.clamp(dt * 60, 0.25, 1.5), 0.05, 1)
			local look = cam.CFrame.LookVector:Lerp((pt - cam.CFrame.Position).Unit, alpha).Unit
			cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cam.CFrame.Position + look)
		end
	elseif Config.Misc.Spinbot and myHrp then
		myHrp.CFrame = myHrp.CFrame * CFrame.Angles(0, Config.Misc.SpinSpeed * math.clamp(dt, 0.001, 0.05), 0)
	end
end)