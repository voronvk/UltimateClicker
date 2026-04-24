local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local SCROLL_SPEED_PX_PER_SEC = 80
local INITIAL_CITY1_POS = UDim2.new(0.662, 0, 0.171, 0)
local INITIAL_CITY2_POS = UDim2.new(-0.338, 0, 0.172, 0)

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local gameGui = playerGui:WaitForChild("GameGui")

-- Remove mobile safe-area/topbar margins so the UI can fill the screen.
gameGui.IgnoreGuiInset = true
gameGui.ScreenInsets = Enum.ScreenInsets.None
gameGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
gameGui.ClipToDeviceSafeArea = false

local frame = gameGui:WaitForChild("Frame")
local cityLabel1 = frame:WaitForChild("CityLabel1") :: ImageLabel
local cityLabel2 = frame:WaitForChild("CityLabel2") :: ImageLabel

cityLabel1.Position = INITIAL_CITY1_POS
cityLabel2.Position = INITIAL_CITY2_POS

-- Wait for layout to settle so AbsoluteSize is valid.
while cityLabel1.AbsoluteSize.X <= 0 or frame.AbsoluteSize.X <= 0 do
	RunService.Heartbeat:Wait()
end

local x1 = cityLabel1.Position.X.Scale
local x2 = cityLabel2.Position.X.Scale
local y1Scale = cityLabel1.Position.Y.Scale
local y2Scale = cityLabel2.Position.Y.Scale
local y1Offset = cityLabel1.Position.Y.Offset
local y2Offset = cityLabel2.Position.Y.Offset
local gap = math.abs(x1 - x2)

if gap == 0 then
	gap = 1
end

RunService.RenderStepped:Connect(function(dt)
	local stepScale = (SCROLL_SPEED_PX_PER_SEC / frame.AbsoluteSize.X) * dt

	x1 -= stepScale
	x2 -= stepScale

	if x1 <= -gap then
		x1 = x2 + gap
	end

	if x2 <= -gap then
		x2 = x1 + gap
	end

	cityLabel1.Position = UDim2.new(x1, 0, y1Scale, y1Offset)
	cityLabel2.Position = UDim2.new(x2, 0, y2Scale, y2Offset)
end)
