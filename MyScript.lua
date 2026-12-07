local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local PROTECTED_FOLDER_NAME = "Workshop"
local PROTECTED_MODEL_NAME = "inviswalls"
local TOGGLE_KEY = Enum.KeyCode.Zero

local COLORS = {
	[BrickColor.new("Really red").Number] = true,
	[BrickColor.new("Medium stone grey").Number] = true,
	[BrickColor.new("New Yeller").Number] = true,
	[BrickColor.new(Color3.fromRGB(84, 255, 0)).Number] = true,
	[BrickColor.new("Crimson").Number] = true,
	[BrickColor.new("Alder").Number] = true,
	[BrickColor.new(Color3.fromRGB(230, 107, 255)).Number] = true,
    [BrickColor.new("Carnation pink").Number] = true,
	[BrickColor.new(Color3.fromRGB(255, 152, 220)).Number] = true,
}

local DELETE_NAMES = {
	["sword"] = true,
	["tornado"] = true,
	["wahh"] = true,
	["yahdog"] = true,
	["ss"] = true,
	["lasvegas"] = true,
	["miwhayt"] = true,
	["starlo"] = true,
	["micmen"] = true,
	["PCP"] = true,
	["azersword"] = true,
    ["sword2"] = true,
    ["disc"] = true,
    ["falsesupernova"] = true,
    ["ahatsword"] = true,
}

local enabled = true
local cachedFolder = nil
local cachedModel = nil
local lower = string.lower

local player = Players.LocalPlayer
local playerGui = player and player:WaitForChild("PlayerGui")
local existingGui = playerGui and playerGui:FindFirstChild("CleanupIndicatorGui")
if existingGui then
	existingGui:Destroy()
end

local statusLabel
if playerGui then
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "CleanupIndicatorGui"
	screenGui.ResetOnSpawn = false
	screenGui.IgnoreGuiInset = true
	screenGui.Parent = playerGui

	statusLabel = Instance.new("TextLabel")
	statusLabel.Name = "StatusLabel"
	statusLabel.Size = UDim2.fromOffset(140, 20)
	statusLabel.Position = UDim2.new(0.5, -70, 0, 6)
	statusLabel.BackgroundTransparency = 1
	statusLabel.Font = Enum.Font.Code
	statusLabel.TextSize = 13
	statusLabel.TextStrokeTransparency = 0.4
	statusLabel.Parent = screenGui
end

local function updateIndicator()
	if not statusLabel then
		return
	end
	if enabled then
		statusLabel.Text = "CLEANUP: ON"
		statusLabel.TextColor3 = Color3.fromRGB(140, 255, 160)
	else
		statusLabel.Text = "CLEANUP: OFF"
		statusLabel.TextColor3 = Color3.fromRGB(255, 130, 130)
	end
end

updateIndicator()

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.KeyCode == TOGGLE_KEY then
		enabled = not enabled
		updateIndicator()
		print("[Cleanup Loop] Enabled:", enabled)
	end
end)

local function getCachedInstance(currentCache, targetName)
	if currentCache and currentCache.Parent then
		return currentCache
	end
	return Workspace:FindFirstChild(targetName, true)
end

local function isProtected(obj, folder, model)
	if folder and (obj == folder or obj:IsDescendantOf(folder)) then
		return true
	end
	if model and (obj == model or obj:IsDescendantOf(model)) then
		return true
	end
	return false
end

local function isInsideMiwhayt(obj)
	local current = obj.Parent
	while current and current ~= Workspace do
		if lower(current.Name) == "miwhayt" then
			return true
		end
		current = current.Parent
	end
	return false
end

while task.wait(0.01) do
	if enabled then
		cachedFolder = getCachedInstance(cachedFolder, PROTECTED_FOLDER_NAME)
		cachedModel = getCachedInstance(cachedModel, PROTECTED_MODEL_NAME)

		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj:IsA("BasePart") and not isProtected(obj, cachedFolder, cachedModel) then
				local nameLower = lower(obj.Name)

				if nameLower == "fire" and isInsideMiwhayt(obj) then
					obj:Destroy()
				elseif DELETE_NAMES[nameLower] then
					obj:Destroy()
				elseif nameLower == "part" and COLORS[obj.BrickColor.Number] then
					obj:Destroy()
				end
			end
		end
	end
end