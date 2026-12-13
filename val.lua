local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function getCamera()
	return Workspace.CurrentCamera
end

for _, guiName in ipairs({ "OllieHub", "OllieCursorTrail", "OllieEspTags", "OllieBoxEsp", "OllieTracers" }) do
	if playerGui:FindFirstChild(guiName) then
		playerGui[guiName]:Destroy()
	end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "OllieHub"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 100
screenGui.Parent = playerGui

local blindFrame = Instance.new("Frame")
blindFrame.Name = "BlindBackdrop"
blindFrame.Size = UDim2.fromScale(1, 1)
blindFrame.Position = UDim2.fromScale(0, 0)
blindFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
blindFrame.BackgroundTransparency = 0.52
blindFrame.BorderSizePixel = 0
blindFrame.ZIndex = 1
blindFrame.Parent = screenGui

local C_BG = Color3.fromRGB(14, 14, 18)
local C_SIDE = Color3.fromRGB(20, 20, 26)
local C_CARD = Color3.fromRGB(23, 23, 30)
local C_ROW = Color3.fromRGB(30, 30, 39)
local C_PILL = Color3.fromRGB(32, 32, 42)
local C_BORDER = Color3.fromRGB(48, 48, 66)
local C_ACCENT = Color3.fromRGB(124, 110, 250)
local C_ACCENT_DARK = Color3.fromRGB(28, 20, 96)
local C_NAV_ACTIVE = Color3.fromRGB(54, 56, 102)
local C_TEXT = Color3.fromRGB(246, 246, 252)
local C_SUB = Color3.fromRGB(182, 182, 198)
local C_DIM = Color3.fromRGB(115, 115, 130)
local C_OFF = Color3.fromRGB(56, 56, 68)
local C_OK = Color3.fromRGB(64, 196, 120)

local FULL_SIZE = UDim2.fromOffset(880, 540)
local FULL_POS = UDim2.new(0.5, -440, 0.5, -270)
local MINI_SIZE = UDim2.fromOffset(300, 42)
local MINI_POS = UDim2.new(0.5, -150, 0, 22)

local function round(inst, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = inst
	return c
end

local function addStroke(inst, color, thickness, transparency)
	local s = Instance.new("UIStroke")
	s.Color = color or C_BORDER
	s.Thickness = thickness or 1
	s.Transparency = transparency or 0.35
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = FULL_SIZE
mainFrame.Position = FULL_POS
mainFrame.BackgroundColor3 = C_BG
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = false
mainFrame.ZIndex = 10
mainFrame.Parent = screenGui
round(mainFrame, 24)
addStroke(mainFrame, Color3.fromRGB(72, 68, 116), 1.2, 0.25)

local dragBar = Instance.new("Frame")
dragBar.Name = "DragBar"
dragBar.Size = UDim2.new(1, 0, 0, 64)
dragBar.BackgroundTransparency = 1
dragBar.ZIndex = 11
dragBar.Parent = mainFrame

local sideBar = Instance.new("Frame")
sideBar.Name = "SideBar"
sideBar.Size = UDim2.new(0, 236, 1, -24)
sideBar.Position = UDim2.fromOffset(12, 12)
sideBar.BackgroundColor3 = C_SIDE
sideBar.BorderSizePixel = 0
sideBar.ZIndex = 20
sideBar.Parent = mainFrame
round(sideBar, 18)
addStroke(sideBar, C_BORDER, 1, 0.45)

local logoArea = Instance.new("Frame")
logoArea.Name = "LogoArea"
logoArea.Size = UDim2.new(1, 0, 0, 106)
logoArea.BackgroundTransparency = 1
logoArea.ZIndex = 21
logoArea.Parent = sideBar

local logoMain = Instance.new("TextLabel")
logoMain.Name = "LogoMain"
logoMain.Size = UDim2.new(1, -18, 0, 44)
logoMain.Position = UDim2.fromOffset(9, 20)
logoMain.BackgroundTransparency = 1
logoMain.Text = "짭발로란트나에게굴복하다"
logoMain.TextColor3 = Color3.fromRGB(255, 255, 255)
logoMain.Font = Enum.Font.GothamBlack
logoMain.TextSize = 15
logoMain.TextScaled = true
logoMain.ZIndex = 22
logoMain.Parent = logoArea

local logoSub = Instance.new("TextLabel")
logoSub.Name = "LogoSub"
logoSub.Size = UDim2.new(1, 0, 0, 16)
logoSub.Position = UDim2.fromOffset(0, 68)
logoSub.BackgroundTransparency = 1
logoSub.Text = "R O O K I E  ·  V 2 . 0"
logoSub.TextColor3 = C_ACCENT
logoSub.Font = Enum.Font.GothamBold
logoSub.TextSize = 11
logoSub.ZIndex = 22
logoSub.Parent = logoArea

local navHolder = Instance.new("Frame")
navHolder.Name = "NavHolder"
navHolder.Size = UDim2.new(1, 0, 1, -124)
navHolder.Position = UDim2.fromOffset(0, 112)
navHolder.BackgroundTransparency = 1
navHolder.ZIndex = 21
navHolder.Parent = sideBar

local navLayout = Instance.new("UIListLayout")
navLayout.Padding = UDim.new(0, 6)
navLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
navLayout.SortOrder = Enum.SortOrder.LayoutOrder
navLayout.Parent = navHolder

local navPadding = Instance.new("UIPadding")
navPadding.PaddingLeft = UDim.new(0, 12)
navPadding.PaddingRight = UDim.new(0, 12)
navPadding.Parent = navHolder

local versionLabel = Instance.new("TextLabel")
versionLabel.Size = UDim2.new(1, -24, 0, 18)
versionLabel.Position = UDim2.new(0, 14, 1, -28)
versionLabel.BackgroundTransparency = 1
versionLabel.Text = "짭발로란트나에게굴복하다"
versionLabel.TextColor3 = Color3.fromRGB(95, 95, 115)
versionLabel.Font = Enum.Font.GothamMedium
versionLabel.TextSize = 11
versionLabel.TextXAlignment = Enum.TextXAlignment.Left
versionLabel.ZIndex = 22
versionLabel.Parent = sideBar

local contentContainer = Instance.new("Frame")
contentContainer.Name = "ContentContainer"
contentContainer.Size = UDim2.new(1, -260, 1, 0)
contentContainer.Position = UDim2.fromOffset(260, 0)
contentContainer.BackgroundTransparency = 1
contentContainer.ZIndex = 20
contentContainer.Parent = mainFrame

local pill = Instance.new("Frame")
pill.Name = "TopPill"
pill.AnchorPoint = Vector2.new(0.5, 0)
pill.AutomaticSize = Enum.AutomaticSize.X
pill.Size = UDim2.fromOffset(0, 48)
pill.Position = UDim2.new(0.5, -26, 0, 14)
pill.BackgroundColor3 = C_PILL
pill.BorderSizePixel = 0
pill.ZIndex = 30
pill.Parent = contentContainer
round(pill, 13)
addStroke(pill, C_BORDER, 1, 0.4)

local pillLayout = Instance.new("UIListLayout")
pillLayout.FillDirection = Enum.FillDirection.Horizontal
pillLayout.VerticalAlignment = Enum.VerticalAlignment.Center
pillLayout.SortOrder = Enum.SortOrder.LayoutOrder
pillLayout.Padding = UDim.new(0, 4)
pillLayout.Parent = pill

local pillPadding = Instance.new("UIPadding")
pillPadding.PaddingLeft = UDim.new(0, 4)
pillPadding.PaddingRight = UDim.new(0, 4)
pillPadding.Parent = pill

local winButtons = Instance.new("Frame")
winButtons.Name = "WinButtons"
winButtons.Size = UDim2.fromOffset(76, 30)
winButtons.Position = UDim2.new(1, -92, 0, 18)
winButtons.BackgroundTransparency = 1
winButtons.ZIndex = 30
winButtons.Parent = contentContainer

local function makeWinButton(text, xPos)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(34, 30)
	b.Position = UDim2.fromOffset(xPos, 0)
	b.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
	b.Text = text
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 15
	b.AutoButtonColor = true
	b.ZIndex = 31
	b.Parent = winButtons
	round(b, 7)
	addStroke(b, C_BORDER, 1, 0.5)
	return b
end

local minBtn = makeWinButton("–", 0)
local closeBtn = makeWinButton("X", 40)

local pageArea = Instance.new("Frame")
pageArea.Name = "PageArea"
pageArea.Size = UDim2.new(1, -48, 1, -104)
pageArea.Position = UDim2.fromOffset(12, 84)
pageArea.BackgroundTransparency = 1
pageArea.ZIndex = 25
pageArea.Parent = contentContainer

local miniLabel = Instance.new("TextButton")
miniLabel.Name = "MiniLabel"
miniLabel.Size = UDim2.fromScale(1, 1)
miniLabel.BackgroundTransparency = 1
miniLabel.Text = "짭발로란트나에게굴복하다  ·  RightShift"
miniLabel.TextColor3 = C_TEXT
miniLabel.Font = Enum.Font.GothamBold
miniLabel.TextSize = 12
miniLabel.Visible = false
miniLabel.ZIndex = 40
miniLabel.Parent = mainFrame

local dragging = false
local dragStart = Vector3.zero
local startPos = UDim2.new()

local function bindDrag(handle)
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = mainFrame.Position
		end
	end)
	handle.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

bindDrag(dragBar)
bindDrag(logoArea)
bindDrag(miniLabel)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

local tabs, pillBtns, pages = {}, {}, {}
local navOrder = 0

local function addSection(text)
	navOrder += 1
	local lbl = Instance.new("TextLabel")
	lbl.Name = text .. "_Section"
	lbl.Size = UDim2.new(1, 0, 0, 22)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = C_SUB
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.LayoutOrder = navOrder
	lbl.ZIndex = 22
	lbl.Parent = navHolder
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 6)
	pad.PaddingTop = UDim.new(0, 6)
	pad.Parent = lbl
end

local function makeCard(parent, xScale, xOffset, title, subtitle)
	local card = Instance.new("Frame")
	card.Name = title .. "_Card"
	card.Size = UDim2.new(0.5, -8, 1, 0)
	card.Position = UDim2.new(xScale, xOffset, 0, 0)
	card.BackgroundColor3 = C_CARD
	card.BorderSizePixel = 0
	card.ZIndex = 30
	card.Parent = parent
	round(card, 14)
	addStroke(card, C_BORDER, 1, 0.45)

	local t = Instance.new("TextLabel")
	t.Size = UDim2.new(1, -36, 0, 24)
	t.Position = UDim2.fromOffset(18, 14)
	t.BackgroundTransparency = 1
	t.Text = title
	t.TextColor3 = C_TEXT
	t.Font = Enum.Font.GothamBold
	t.TextSize = 18
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.ZIndex = 31
	t.Parent = card

	local s = Instance.new("TextLabel")
	s.Size = UDim2.new(1, -36, 0, 16)
	s.Position = UDim2.fromOffset(18, 40)
	s.BackgroundTransparency = 1
	s.Text = subtitle
	s.TextColor3 = C_SUB
	s.Font = Enum.Font.Gotham
	s.TextSize = 12
	s.TextXAlignment = Enum.TextXAlignment.Left
	s.ZIndex = 31
	s.Parent = card

	local scroll = Instance.new("ScrollingFrame")
	scroll.Name = "List"
	scroll.Size = UDim2.new(1, 0, 1, -72)
	scroll.Position = UDim2.fromOffset(0, 70)
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 3
	scroll.ScrollBarImageColor3 = C_ACCENT
	scroll.CanvasSize = UDim2.fromOffset(0, 0)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.ZIndex = 32
	scroll.Parent = card

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 8)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = scroll

	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 12)
	pad.PaddingRight = UDim.new(0, 14)
	pad.PaddingTop = UDim.new(0, 2)
	pad.PaddingBottom = UDim.new(0, 10)
	pad.Parent = scroll

	return scroll
end

local firstTab = true
local function createTab(name, leftTitle, leftSub, rightTitle, rightSub)
	local isFirst = firstTab
	firstTab = false
	navOrder += 1

	local btn = Instance.new("TextButton")
	btn.Name = name .. "_Tab"
	btn.Size = UDim2.new(1, 0, 0, 44)
	btn.BackgroundColor3 = C_NAV_ACTIVE
	btn.BackgroundTransparency = isFirst and 0 or 1
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.LayoutOrder = navOrder
	btn.ZIndex = 30
	btn.Parent = navHolder
	round(btn, 10)

	local btnText = Instance.new("TextLabel")
	btnText.Name = "Text"
	btnText.Size = UDim2.new(1, -56, 1, 0)
	btnText.Position = UDim2.fromOffset(52, 0)
	btnText.BackgroundTransparency = 1
	btnText.Text = name
	btnText.TextColor3 = isFirst and C_ACCENT or C_SUB
	btnText.Font = Enum.Font.GothamBold
	btnText.TextSize = 14
	btnText.TextXAlignment = Enum.TextXAlignment.Left
	btnText.ZIndex = 31
	btnText.Parent = btn

	local dot = Instance.new("Frame")
	dot.Name = "Dot"
	dot.Size = UDim2.fromOffset(10, 10)
	dot.Position = UDim2.fromOffset(24, 17)
	dot.BackgroundColor3 = isFirst and C_ACCENT or C_DIM
	dot.BorderSizePixel = 0
	dot.ZIndex = 31
	dot.Parent = btn
	round(dot, 3)

	local pillBtn = Instance.new("TextButton")
	pillBtn.Name = name .. "_Pill"
	pillBtn.Size = UDim2.fromOffset(128, 38)
	pillBtn.BackgroundColor3 = C_ACCENT
	pillBtn.BackgroundTransparency = isFirst and 0 or 1
	pillBtn.Text = name
	pillBtn.TextColor3 = isFirst and C_ACCENT_DARK or C_SUB
	pillBtn.Font = Enum.Font.GothamBold
	pillBtn.TextSize = 13
	pillBtn.AutoButtonColor = false
	pillBtn.LayoutOrder = navOrder
	pillBtn.ZIndex = 31
	pillBtn.Parent = pill
	round(pillBtn, 10)

	local page = Instance.new("Frame")
	page.Name = name .. "_Page"
	page.Size = UDim2.fromScale(1, 1)
	page.BackgroundTransparency = 1
	page.Visible = isFirst
	page.ZIndex = 26
	page.Parent = pageArea

	local left = makeCard(page, 0, 0, leftTitle, leftSub)
	local right = makeCard(page, 0.5, 8, rightTitle, rightSub)

	tabs[name] = { btn = btn, text = btnText, dot = dot }
	pillBtns[name] = pillBtn
	pages[name] = page

	local function select()
		for tName, t in pairs(tabs) do
			TweenService:Create(t.btn, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
			TweenService:Create(t.text, TweenInfo.new(0.15), { TextColor3 = C_SUB }):Play()
			TweenService:Create(t.dot, TweenInfo.new(0.15), { BackgroundColor3 = C_DIM }):Play()
			TweenService:Create(pillBtns[tName], TweenInfo.new(0.15), { BackgroundTransparency = 1, TextColor3 = C_SUB }):Play()
			pages[tName].Visible = false
		end
		TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundTransparency = 0 }):Play()
		TweenService:Create(btnText, TweenInfo.new(0.15), { TextColor3 = C_ACCENT }):Play()
		TweenService:Create(dot, TweenInfo.new(0.15), { BackgroundColor3 = C_ACCENT }):Play()
		TweenService:Create(pillBtn, TweenInfo.new(0.15), { BackgroundTransparency = 0, TextColor3 = C_ACCENT_DARK }):Play()
		page.Visible = true
	end

	btn.MouseButton1Click:Connect(select)
	pillBtn.MouseButton1Click:Connect(select)
	return { left = left, right = right }
end

local function addToggle(page, labelText, defaultOn, callback)
	local state = defaultOn or false
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 46)
	holder.BackgroundColor3 = C_ROW
	holder.BorderSizePixel = 0
	holder.ZIndex = 35
	holder.Parent = page
	round(holder, 10)
	addStroke(holder, C_BORDER, 1, 0.55)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -78, 1, 0)
	lbl.Position = UDim2.fromOffset(14, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextColor3 = C_TEXT
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 13
	lbl.TextWrapped = true
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 36
	lbl.Parent = holder

	local toggleBtn = Instance.new("TextButton")
	toggleBtn.Size = UDim2.fromOffset(46, 24)
	toggleBtn.Position = UDim2.new(1, -58, 0.5, -12)
	toggleBtn.BackgroundColor3 = state and C_ACCENT or C_OFF
	toggleBtn.Text = ""
	toggleBtn.AutoButtonColor = false
	toggleBtn.ZIndex = 36
	toggleBtn.Parent = holder
	round(toggleBtn, 12)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(18, 18)
	knob.Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	knob.ZIndex = 37
	knob.Parent = toggleBtn
	round(knob, 9)

	toggleBtn.MouseButton1Click:Connect(function()
		state = not state
		TweenService:Create(toggleBtn, TweenInfo.new(0.15), { BackgroundColor3 = state and C_ACCENT or C_OFF }):Play()
		TweenService:Create(knob, TweenInfo.new(0.15), { Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3) }):Play()
		callback(state)
	end)
end

local function addSlider(page, labelText, minVal, maxVal, defaultVal, callback)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 60)
	holder.BackgroundColor3 = C_ROW
	holder.BorderSizePixel = 0
	holder.ZIndex = 35
	holder.Parent = page
	round(holder, 10)
	addStroke(holder, C_BORDER, 1, 0.55)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -28, 0, 24)
	lbl.Position = UDim2.fromOffset(14, 6)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText .. ": " .. tostring(defaultVal)
	lbl.TextColor3 = C_TEXT
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 13
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 36
	lbl.Parent = holder

	local track = Instance.new("TextButton")
	track.Size = UDim2.new(1, -28, 0, 8)
	track.Position = UDim2.fromOffset(14, 40)
	track.BackgroundColor3 = C_OFF
	track.Text = ""
	track.AutoButtonColor = false
	track.ZIndex = 36
	track.Parent = holder
	round(track, 4)

	local fill = Instance.new("Frame")
	local initRatio = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
	fill.Size = UDim2.new(initRatio, 0, 1, 0)
	fill.BackgroundColor3 = C_ACCENT
	fill.BorderSizePixel = 0
	fill.ZIndex = 37
	fill.Parent = track
	round(fill, 4)

	local sliding = false
	local function update(inputX)
		local ratio = math.clamp((inputX - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		fill.Size = UDim2.new(ratio, 0, 1, 0)
		local val = math.floor(minVal + (maxVal - minVal) * ratio)
		lbl.Text = labelText .. ": " .. tostring(val)
		callback(val)
	end

	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			sliding = true
			update(input.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			sliding = false
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			update(input.Position.X)
		end
	end)
end

addSection("MODULES")
local aimbotPage = createTab("에임봇", "에임봇 설정", "타겟 고정 및 판정", "조준 튜닝", "FOV, 강도, 예측")
local visualPage = createTab("ESP", "ESP", "하이라이트 및 박스", "정보 태그", "이름, 거리, 체력, 거리제한")
local skinsTab = createTab("스킨체인저", "무기 선택", "무기 카테고리", "스킨 목록", "클릭 시 즉시 적용")

-- ===== 에임봇 =====
local aimbotEnabled = false
local alwaysLock = false
local teamCheckEnabled = false
local wallCheckEnabled = false
local targetHead = true
local predictMove = true
local fovRadius = 220
local aimStrength = 0.85

local fovCircle = Instance.new("Frame")
fovCircle.Name = "AimbotFovCircle"
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Size = UDim2.fromOffset(fovRadius * 2, fovRadius * 2)
fovCircle.Position = UDim2.fromScale(0.5, 0.5)
fovCircle.BackgroundTransparency = 1
fovCircle.Visible = false
fovCircle.ZIndex = 40
fovCircle.Parent = screenGui
round(fovCircle, 999)
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(165, 148, 255)
fovStroke.Thickness = 1.5
fovStroke.Transparency = 0.22
fovStroke.Parent = fovCircle

local function getTeamToken(targetPlayer)
	if not targetPlayer then return nil end
	if targetPlayer.Team then return "T:" .. tostring(targetPlayer.Team.Name) .. ":" .. tostring(targetPlayer.Team.TeamColor) end
	if targetPlayer.TeamColor and targetPlayer.TeamColor ~= BrickColor.new("Medium stone grey") then
		return "C:" .. tostring(targetPlayer.TeamColor)
	end
	local attr = targetPlayer:GetAttribute("Team") or targetPlayer:GetAttribute("TeamName") or targetPlayer:GetAttribute("Squad")
	if attr ~= nil then return "A:" .. tostring(attr) end
	return nil
end

local function isEnemy(targetPlayer)
	if not targetPlayer or targetPlayer == player then return false end
	if not teamCheckEnabled then return true end
	local myT = getTeamToken(player)
	local theirT = getTeamToken(targetPlayer)
	if myT and theirT then return myT ~= theirT end
	return true
end

local function isCharacterAlive(character)
	if not character or not character.Parent then return false end
	local hum = character:FindFirstChildOfClass("Humanoid")
	if hum then
		if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
			return false
		end
	end
	local hrp = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	return hrp ~= nil
end

-- 헤드는 실제 히트박스 상단 편차를 반영하고, 몸통 모드는 다리가 아닌 상체(UpperTorso/Torso)를 우선 선택
local function resolveAimTarget(character)
	if not character then return nil, Vector3.zero end
	local head = character:FindFirstChild("Head")
	local upperTorso = character:FindFirstChild("UpperTorso")
	local torso = character:FindFirstChild("Torso")
	local hrp = character:FindFirstChild("HumanoidRootPart")

	if targetHead then
		if head and head:IsA("BasePart") then
			-- 머리 중심이 턱/목 쪽으로 치우친 리그 보정 (+Y 약간 상향)
			local headOffset = Vector3.new(0, math.clamp(head.Size.Y * 0.14, 0.08, 0.22), 0)
			return head, head.Position + headOffset
		end
		if upperTorso and upperTorso:IsA("BasePart") then
			return upperTorso, upperTorso.Position + Vector3.new(0, upperTorso.Size.Y * 0.35, 0)
		end
	end

	-- 몸통 조준 시 다리/골반 대신 가슴~상체 높이로 고정
	if upperTorso and upperTorso:IsA("BasePart") then
		return upperTorso, upperTorso.Position + Vector3.new(0, upperTorso.Size.Y * 0.12, 0)
	end
	if torso and torso:IsA("BasePart") then
		return torso, torso.Position + Vector3.new(0, torso.Size.Y * 0.15, 0)
	end
	if hrp and hrp:IsA("BasePart") then
		-- HumanoidRootPart 기준 상체(가슴) 위치로 보정
		return hrp, hrp.Position + Vector3.new(0, 0.85, 0)
	end
	if head and head:IsA("BasePart") then
		return head, head.Position
	end
	return nil, Vector3.zero
end

local function isClearLineOfSight(cam, targetPos, targetChar)
	if not wallCheckEnabled or not cam then return true end
	local origin = cam.CFrame.Position
	local delta = targetPos - origin
	if delta.Magnitude < 0.05 then return true end

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.IgnoreWater = true
	local ignoreList = { cam }
	if player.Character then table.insert(ignoreList, player.Character) end
	if targetChar then table.insert(ignoreList, targetChar) end
	rayParams.FilterDescendantsInstances = ignoreList

	local result = Workspace:Raycast(origin, delta, rayParams)
	if not result then return true end
	if targetChar and result.Instance:IsDescendantOf(targetChar) then return true end
	if result.Instance:IsA("BasePart") and result.Instance.Transparency >= 0.85 then
		return true
	end
	return false
end

local function getPredictedPoint(cam, part, basePos, char)
	if not predictMove then return basePos end
	local root = char and (char:FindFirstChild("HumanoidRootPart") or part) or part
	local vel = (root and root:IsA("BasePart") and root.AssemblyLinearVelocity) or Vector3.zero
	-- 수직 낙하/점프 지터 방지 위해 수평 속도에 가중치, 수직 속도는 약하게 반영
	local flatVel = Vector3.new(vel.X, vel.Y * 0.45, vel.Z)
	local dist = (basePos - cam.CFrame.Position).Magnitude
	local leadTime = math.clamp(dist / 1400, 0, 0.08)
	return basePos + flatVel * leadTime
end

-- ScreenGui가 IgnoreGuiInset = true이므로 WorldToViewportPoint와 동일한 좌표계 사용
local function getAimCenter(cam)
	if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
		return Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
	end
	return UserInputService:GetMouseLocation()
end

local function findBestTarget()
	local cam = getCamera()
	if not cam then return nil, nil, Vector3.zero end
	local center = getAimCenter(cam)
	local bestPart, bestChar, bestPos = nil, nil, Vector3.zero
	local bestScore = math.huge

	for _, other in ipairs(Players:GetPlayers()) do
		if isEnemy(other) and other.Character and isCharacterAlive(other.Character) then
			local part, aimBase = resolveAimTarget(other.Character)
			if part and part:IsDescendantOf(Workspace) then
				local pt = getPredictedPoint(cam, part, aimBase, other.Character)
				local screenPos, onScreen = cam:WorldToViewportPoint(pt)
				if onScreen and screenPos.Z > 0 then
					local screenPt = Vector2.new(screenPos.X, screenPos.Y)
					local fovDist = (screenPt - center).Magnitude
					if fovDist <= fovRadius and isClearLineOfSight(cam, pt, other.Character) then
						local score = fovDist + (screenPos.Z * 0.02)
						if score < bestScore then
							bestScore = score
							bestPart = part
							bestChar = other.Character
							bestPos = pt
						end
					end
				end
			end
		end
	end

	return bestPart, bestChar, bestPos
end

addToggle(aimbotPage.left, "에임봇 활성화", false, function(on) aimbotEnabled = on; fovCircle.Visible = on and (not isMinimized) end)
addToggle(aimbotPage.left, "항상 자동 조준 (OFF 시 우클릭)", false, function(on) alwaysLock = on end)
addToggle(aimbotPage.left, "헤드샷 우선 조준 (OFF 시 상체)", true, function(on) targetHead = on end)
addToggle(aimbotPage.left, "이동 속도 예측 조준", true, function(on) predictMove = on end)
addToggle(aimbotPage.left, "벽 너머 엄폐물 체크", true, function(on) wallCheckEnabled = on end)
addToggle(aimbotPage.left, "아군 팀 체크", true, function(on) teamCheckEnabled = on end)
addSlider(aimbotPage.right, "조준 범위 (FOV)", 40, 500, 220, function(val) fovRadius = val; fovCircle.Size = UDim2.fromOffset(fovRadius * 2, fovRadius * 2) end)
addSlider(aimbotPage.right, "조준 강도 (%)", 10, 100, 85, function(val) aimStrength = math.clamp(val / 100, 0.1, 1.0) end)

-- ===== ESP =====
local espEnabled = false
local boxEspEnabled = false
local espTagsEnabled = true
local espTeamCheck = true
local maxEspDistance = 1200
local espHighlights, espBillboards, boxEspFrames = {}, {}, {}

local espContainerGui = Instance.new("ScreenGui")
espContainerGui.Name = "OllieEspTags"
espContainerGui.ResetOnSpawn = false
espContainerGui.IgnoreGuiInset = true
espContainerGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
espContainerGui.DisplayOrder = 150
espContainerGui.Parent = playerGui

local boxEspGui = Instance.new("ScreenGui")
boxEspGui.Name = "OllieBoxEsp"
boxEspGui.ResetOnSpawn = false
boxEspGui.IgnoreGuiInset = true
boxEspGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
boxEspGui.DisplayOrder = 140
boxEspGui.Parent = playerGui

local cornerOffsets = {
	Vector3.new(-0.5, -0.5, -0.5), Vector3.new(0.5, -0.5, -0.5),
	Vector3.new(-0.5,  0.5, -0.5), Vector3.new(0.5,  0.5, -0.5),
	Vector3.new(-0.5, -0.5,  0.5), Vector3.new(0.5, -0.5,  0.5),
	Vector3.new(-0.5,  0.5,  0.5), Vector3.new(0.5,  0.5,  0.5)
}

local function clearEspForKey(key)
	if espHighlights[key] then espHighlights[key]:Destroy(); espHighlights[key] = nil end
	if espBillboards[key] then espBillboards[key]:Destroy(); espBillboards[key] = nil end
	if boxEspFrames[key] then boxEspFrames[key]:Destroy(); boxEspFrames[key] = nil end
end

local function clearAllEsp()
	for key in pairs(espHighlights) do clearEspForKey(key) end
	for key in pairs(espBillboards) do clearEspForKey(key) end
	for key in pairs(boxEspFrames) do clearEspForKey(key) end
end

local function shouldShowEsp(targetPlayer)
	if not targetPlayer or targetPlayer == player then return false end
	if not espTeamCheck then return true end
	local myT = getTeamToken(player)
	local theirT = getTeamToken(targetPlayer)
	if myT and theirT then return myT ~= theirT end
	return true
end

local function updateBoxForCharacter(cam, key, character, active)
	local box = boxEspFrames[key]
	if not box or not box.Parent then
		box = Instance.new("Frame")
		box.Name = "EspBox_" .. tostring(key)
		box.BackgroundTransparency = 1
		box.BorderSizePixel = 0
		box.Visible = false
		box.Parent = boxEspGui
		round(box, 4)
		local stroke = Instance.new("UIStroke", box)
		stroke.Color = Color3.fromRGB(165, 148, 255)
		stroke.Thickness = 1.6
		boxEspFrames[key] = box
	end

	if not active or not isCharacterAlive(character) then box.Visible = false; return end

	local root = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
	if root and (root.Position - cam.CFrame.Position).Magnitude > maxEspDistance then
		box.Visible = false
		return
	end

	local cf, size = character:GetBoundingBox()
	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	local anyInFront = false
	for _, offset in ipairs(cornerOffsets) do
		local screenPt = cam:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(size.X * offset.X, size.Y * offset.Y, size.Z * offset.Z)))
		if screenPt.Z > 0 then
			anyInFront = true
			if screenPt.X < minX then minX = screenPt.X end
			if screenPt.X > maxX then maxX = screenPt.X end
			if screenPt.Y < minY then minY = screenPt.Y end
			if screenPt.Y > maxY then maxY = screenPt.Y end
		end
	end
	if not anyInFront or maxX <= minX or maxY <= minY then box.Visible = false; return end
	box.Position = UDim2.fromOffset(minX, minY)
	box.Size = UDim2.fromOffset(maxX - minX, maxY - minY)
	box.Visible = true
end

local function ensureEspVisuals(targetPlayer, character)
	local key = targetPlayer.UserId
	if not (shouldShowEsp(targetPlayer) and isCharacterAlive(character)) then
		clearEspForKey(key)
		return
	end
	local root = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
	if not root then return end

	local cam = getCamera()
	local distStuds = cam and math.floor((root.Position - cam.CFrame.Position).Magnitude) or 0
	if distStuds > maxEspDistance then
		clearEspForKey(key)
		return
	end

	if espEnabled then
		local highlight = espHighlights[key]
		if not highlight or highlight.Parent ~= character then
			if highlight then highlight:Destroy() end
			highlight = Instance.new("Highlight")
			highlight.Name = "OllieEspHighlight"
			highlight.Adornee = character
			highlight.FillColor = Color3.fromRGB(124, 110, 250)
			highlight.OutlineColor = Color3.fromRGB(220, 215, 255)
			highlight.FillTransparency = 0.58
			highlight.OutlineTransparency = 0.08
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			highlight.Parent = character
			espHighlights[key] = highlight
		end

		local billboard = espBillboards[key]
		if not billboard or not billboard.Parent then
			if billboard then billboard:Destroy() end
			billboard = Instance.new("BillboardGui")
			billboard.Name = "OllieEspTag"
			billboard.Adornee = root
			billboard.Size = UDim2.fromOffset(170, 44)
			billboard.StudsOffset = Vector3.new(0, 3.2, 0)
			billboard.AlwaysOnTop = true
			billboard.Parent = espContainerGui

			local tagLabel = Instance.new("TextLabel")
			tagLabel.Name = "TagLabel"
			tagLabel.Size = UDim2.fromScale(1, 1)
			tagLabel.BackgroundTransparency = 1
			tagLabel.TextColor3 = Color3.fromRGB(235, 232, 255)
			tagLabel.TextStrokeColor3 = Color3.fromRGB(14, 14, 20)
			tagLabel.TextStrokeTransparency = 0.1
			tagLabel.Font = Enum.Font.GothamBold
			tagLabel.TextSize = 13
			tagLabel.Parent = billboard
			espBillboards[key] = billboard
		else
			billboard.Adornee = root
		end

		billboard.Enabled = espTagsEnabled
		local tagLabel = billboard:FindFirstChild("TagLabel")
		if tagLabel and espTagsEnabled then
			local hum = character:FindFirstChildOfClass("Humanoid")
			local hpText = hum and string.format("%d HP", math.max(0, math.floor(hum.Health))) or ""
			tagLabel.Text = string.format("%s [%dm]\n%s", targetPlayer.DisplayName, distStuds, hpText)
		end
	else
		if espHighlights[key] then espHighlights[key]:Destroy(); espHighlights[key] = nil end
		if espBillboards[key] then espBillboards[key]:Destroy(); espBillboards[key] = nil end
	end

	if cam then updateBoxForCharacter(cam, key, character, boxEspEnabled) end
end

addToggle(visualPage.left, "플레이어 ESP 활성화", false, function(on) espEnabled = on; if not on and not boxEspEnabled then clearAllEsp() end end)
addToggle(visualPage.left, "박스 ESP 활성화", false, function(on) boxEspEnabled = on; if not on then for k, f in pairs(boxEspFrames) do if f then f:Destroy() end; boxEspFrames[k] = nil end end end)
addToggle(visualPage.right, "이름 / 거리 / 체력 태그 표시", true, function(on) espTagsEnabled = on; for _, bb in pairs(espBillboards) do if bb then bb.Enabled = on end end end)
addToggle(visualPage.right, "ESP 아군 팀 체크", true, function(on) espTeamCheck = on end)
addSlider(visualPage.right, "최대 ESP 거리 (m)", 100, 3000, 1200, function(val) maxEspDistance = val end)

-- ===== 스킨체인저 =====
do
	local UNIVERSE = 10768266283
	local WAIT_SECONDS = 15
	local SKIN_LABELS = { AK = "Vandal", Harpoon = "Operator", Ranger = "Guardian", Revolver = "Sheriff", Scattergun = "Judge", SilentSMG = "Spectre" }

	local statusBanner = Instance.new("TextLabel")
	statusBanner.Size = UDim2.new(1, 0, 0, 30)
	statusBanner.LayoutOrder = 0
	statusBanner.BackgroundColor3 = C_ROW
	statusBanner.TextColor3 = C_SUB
	statusBanner.Font = Enum.Font.GothamMedium
	statusBanner.TextSize = 11
	statusBanner.Text = "스킨 상태 대기 중..."
	statusBanner.ZIndex = 35
	statusBanner.Parent = skinsTab.left
	round(statusBanner, 8)
	addStroke(statusBanner, C_BORDER, 1, 0.55)

	if game.GameId ~= UNIVERSE then
		statusBanner.Text = "Universe 불일치 (" .. tostring(game.GameId) .. ")"
	else
		local function findPath(root, ...)
			local cur = root
			for _, name in ipairs({ ... }) do
				local child = cur:WaitForChild(name, WAIT_SECONDS)
				if not child then return nil end
				cur = child
			end
			return cur
		end

		local shared = findPath(ReplicatedStorage, "Shared", "Config")
		local catalogMod = shared and findPath(shared, "SkinCatalog")
		local modelsMod = shared and findPath(shared, "SkinModels")
		local stateMod = findPath(player, "PlayerScripts", "Client", "Controllers", "SkinState")
		local okReq, catalog, models, skinState = pcall(function()
			return require(catalogMod), require(modelsMod), require(stateMod)
		end)

		if not okReq or type(catalog) ~= "table" or type(models) ~= "table" or type(skinState) ~= "table" or type(skinState.get) ~= "function" then
			statusBanner.Text = "스킨 모듈 로드 실패"
		else
			statusBanner.Text = "카탈로그 연결 완료"
			statusBanner.TextColor3 = C_OK

			local weapons, byId = {}, {}
			for _, entry in ipairs(models.entries or {}) do
				local def = catalog.byId and catalog.byId[entry.skinId]
				if def and def.weaponId == entry.weaponId then
					local w = byId[entry.weaponId]
					if not w then
						local std = catalog.standardByWeapon and catalog.byId[catalog.standardByWeapon[entry.weaponId]]
						w = { id = entry.weaponId, label = SKIN_LABELS[entry.weaponId] or entry.weaponId, skins = { { id = nil, name = "Default", image = std and std.iconAssetId or "" } } }
						byId[entry.weaponId] = w
						table.insert(weapons, w)
					end
					table.insert(w.skins, { id = entry.skinId, name = def.displayName, image = def.iconAssetId or "" })
				end
			end
			table.sort(weapons, function(a, b) return a.label < b.label end)

			local selected = {}
			local originalGet = skinState.get
			local function refreshSkins()
				local snap = skinState.get()
				if snap and skinState.changed and type(skinState.changed.Fire) == "function" then
					skinState.changed:Fire(snap)
				end
			end
			skinState.get = function()
				local snap = originalGet()
				if snap and snap.equipped then
					for weaponId, skinId in pairs(selected) do snap.equipped[weaponId] = skinId end
				end
				return snap
			end

			for _, child in ipairs(skinsTab.right:GetChildren()) do
				if child:IsA("UIListLayout") then child:Destroy() end
			end
			local skinGrid = Instance.new("UIGridLayout")
			skinGrid.CellPadding = UDim2.fromOffset(8, 8)
			skinGrid.CellSize = UDim2.fromOffset(106, 94)
			skinGrid.SortOrder = Enum.SortOrder.LayoutOrder
			skinGrid.Parent = skinsTab.right

			local weaponBtns = {}
			local function showWeaponSkins(weapon)
				for wId, wb in pairs(weaponBtns) do
					local active = (wId == weapon.id)
					wb.BackgroundColor3 = active and C_NAV_ACTIVE or C_ROW
					wb.TextColor3 = active and C_ACCENT or C_TEXT
				end
				for _, child in ipairs(skinsTab.right:GetChildren()) do
					if not child:IsA("UIGridLayout") and not child:IsA("UIPadding") then child:Destroy() end
				end
				skinsTab.right.CanvasPosition = Vector2.zero

				local skinCards = {}
				local function repaintCards()
					for sk, card in pairs(skinCards) do
						local equipped = (selected[weapon.id] == sk.id)
						card.BackgroundColor3 = equipped and C_ACCENT or C_ROW
					end
				end

				for idx, sk in ipairs(weapon.skins) do
					local card = Instance.new("TextButton")
					card.Name = sk.name
					card.LayoutOrder = idx
					card.Text = ""
					card.AutoButtonColor = false
					card.BackgroundColor3 = C_ROW
					card.BorderSizePixel = 0
					card.ZIndex = 35
					card.Parent = skinsTab.right
					round(card, 10)
					addStroke(card, C_BORDER, 1, 0.55)

					local img = Instance.new("ImageLabel")
					img.Size = UDim2.new(1, -12, 1, -28)
					img.Position = UDim2.fromOffset(6, 5)
					img.BackgroundTransparency = 1
					img.ScaleType = Enum.ScaleType.Fit
					img.Image = sk.image
					img.ZIndex = 36
					img.Parent = card

					local lbl = Instance.new("TextLabel")
					lbl.Size = UDim2.new(1, -8, 0, 20)
					lbl.Position = UDim2.new(0, 4, 1, -22)
					lbl.BackgroundTransparency = 1
					lbl.Font = Enum.Font.GothamMedium
					lbl.TextSize = 11
					lbl.TextColor3 = C_TEXT
					lbl.TextTruncate = Enum.TextTruncate.AtEnd
					lbl.Text = sk.name
					lbl.ZIndex = 36
					lbl.Parent = card

					skinCards[sk] = card
					card.MouseButton1Click:Connect(function()
						selected[weapon.id] = sk.id
						statusBanner.Text = weapon.label .. " -> " .. sk.name
						statusBanner.TextColor3 = C_ACCENT
						repaintCards()
						refreshSkins()
					end)
				end
				repaintCards()
			end

			for idx, weapon in ipairs(weapons) do
				local wb = Instance.new("TextButton")
				wb.Name = weapon.label
				wb.LayoutOrder = idx
				wb.Size = UDim2.new(1, 0, 0, 38)
				wb.Text = weapon.label
				wb.Font = Enum.Font.GothamMedium
				wb.TextSize = 13
				wb.TextColor3 = C_TEXT
				wb.BackgroundColor3 = C_ROW
				wb.BorderSizePixel = 0
				wb.AutoButtonColor = false
				wb.ZIndex = 35
				wb.Parent = skinsTab.left
				round(wb, 10)
				addStroke(wb, C_BORDER, 1, 0.55)
				weaponBtns[weapon.id] = wb
				wb.MouseButton1Click:Connect(function() showWeaponSkins(weapon) end)
			end

			if weapons[1] then showWeaponSkins(weapons[1]) end
		end
	end
end

local PARTICLE_BOOST = 2.0

pcall(function() RunService:UnbindFromRenderStep("OllieAimbotStep") end)
RunService:BindToRenderStep("OllieAimbotStep", Enum.RenderPriority.Camera.Value + 2, function(dt)
	local cam = getCamera()
	if not cam then return end

	if aimbotEnabled then
		local center = getAimCenter(cam)
		fovCircle.Position = UDim2.fromOffset(center.X, center.Y)
		fovCircle.Visible = not isMinimized

		if alwaysLock or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
			local targetPart, targetChar, aimPt = findBestTarget()
			if targetPart and targetChar then
				local camPos = cam.CFrame.Position
				local desired = CFrame.lookAt(camPos, aimPt)
				local stepAlpha = math.clamp(aimStrength * math.clamp(dt * 60, 0.25, 1.5), 0.05, 1)
				local blendedLook = cam.CFrame.LookVector:Lerp(desired.LookVector, stepAlpha).Unit
				cam.CFrame = CFrame.lookAt(camPos, camPos + blendedLook)
			end
		end
	else
		fovCircle.Visible = false
	end

	if espEnabled or boxEspEnabled then
		for _, other in ipairs(Players:GetPlayers()) do
			if other ~= player then ensureEspVisuals(other, other.Character) end
		end
	end
end)

Players.PlayerRemoving:Connect(function(leftPlayer) clearEspForKey(leftPlayer.UserId) end)

local isMinimized = false
local trailGui = Instance.new("ScreenGui")
trailGui.Name = "OllieCursorTrail"
trailGui.ResetOnSpawn = false
trailGui.IgnoreGuiInset = true
trailGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
trailGui.DisplayOrder = 200
trailGui.Parent = playerGui

local pinkShades = { Color3.fromRGB(255, 182, 213), Color3.fromRGB(255, 145, 195), Color3.fromRGB(255, 212, 232), Color3.fromRGB(255, 115, 178) }
local prevMousePos = UserInputService:GetMouseLocation()
local idleAccum = 0

local function spawnSparkle(x, y, spread)
	local size = math.random(6, 12)
	local sparkle = Instance.new("Frame")
	sparkle.Size = UDim2.fromOffset(size, size)
	sparkle.AnchorPoint = Vector2.new(0.5, 0.5)
	sparkle.Position = UDim2.fromOffset(x + math.random(-spread, spread), y + math.random(-spread, spread))
	sparkle.BackgroundColor3 = pinkShades[math.random(1, #pinkShades)]
	sparkle.BackgroundTransparency = 0
	sparkle.BorderSizePixel = 0
	sparkle.Rotation = math.random(0, 90)
	sparkle.ZIndex = 50
	sparkle.Parent = trailGui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = (math.random(1, 2) == 1) and UDim.new(1, 0) or UDim.new(0, 3)
	corner.Parent = sparkle
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(255, 240, 248)
	stroke.Thickness = 1.2
	stroke.Transparency = 0.1
	stroke.Parent = sparkle
	local driftRange = math.max(14, spread * 2)
	local duration = math.random(40, 65) / 100
	local tween = TweenService:Create(sparkle, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.fromOffset(x + math.random(-driftRange, driftRange), y + math.random(-driftRange, driftRange)),
		Size = UDim2.fromOffset(2, 2),
		BackgroundTransparency = 1,
		Rotation = sparkle.Rotation + math.random(-120, 120)
	})
	TweenService:Create(stroke, TweenInfo.new(duration), { Transparency = 1 }):Play()
	tween:Play()
	tween.Completed:Connect(function() sparkle:Destroy() end)
end

RunService.RenderStepped:Connect(function(dt)
	if isMinimized then return end
	local safeDt = math.max(dt, 0.001)
	local currentPos = UserInputService:GetMouseLocation()
	local distance = (currentPos - prevMousePos).Magnitude
	local speed = distance / safeDt
	prevMousePos = currentPos

	if speed < 15 then
		idleAccum += dt
		if idleAccum >= math.max(0.12, 0.28 / PARTICLE_BOOST) then
			idleAccum = 0
			spawnSparkle(currentPos.X, currentPos.Y, 6)
		end
	else
		idleAccum = 0
		local speedFactor = math.clamp(speed / 1800, 0.05, 1.0)
		local burstCount = math.clamp(math.floor((1 + speedFactor * 7) * PARTICLE_BOOST), 1, 10)
		local steps = math.clamp(math.floor(distance / 14), 1, 5)
		for s = 1, steps do
			local interpPos = prevMousePos:Lerp(currentPos, s / steps)
			for _ = 1, math.max(1, math.floor(burstCount / steps)) do
				spawnSparkle(interpPos.X, interpPos.Y, math.floor(6 + speedFactor * 16))
			end
		end
	end
end)

local function setMinimized(minimized)
	isMinimized = minimized
	sideBar.Visible = not minimized
	contentContainer.Visible = not minimized
	miniLabel.Visible = minimized
	blindFrame.Visible = not minimized
	fovCircle.Visible = aimbotEnabled and (not minimized)
	if minimized then
		for _, child in ipairs(trailGui:GetChildren()) do
			if child:IsA("Frame") then child:Destroy() end
		end
	end
	TweenService:Create(blindFrame, TweenInfo.new(0.2), { BackgroundTransparency = minimized and 1 or 0.52 }):Play()
	TweenService:Create(mainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = minimized and MINI_SIZE or FULL_SIZE,
		Position = minimized and MINI_POS or FULL_POS
	}):Play()
end

minBtn.MouseButton1Click:Connect(function() if not isMinimized then setMinimized(true) end end)
closeBtn.MouseButton1Click:Connect(function() if not isMinimized then setMinimized(true) end end)
miniLabel.MouseButton1Click:Connect(function() if isMinimized then setMinimized(false) end end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then setMinimized(not isMinimized) end
end)