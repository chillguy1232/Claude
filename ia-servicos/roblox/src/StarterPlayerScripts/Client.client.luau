-- Interface simples criada por código (sem assets). NÃO TESTADO em Studio.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remotes = ReplicatedStorage:WaitForChild("Remotes")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ClickerGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function makeButton(text, position, color, remote)
	local b = Instance.new("TextButton")
	b.Text = text
	b.Size = UDim2.fromOffset(220, 60)
	b.Position = position
	b.BackgroundColor3 = color
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextScaled = true
	b.Font = Enum.Font.GothamBold
	b.Parent = gui
	local corner = Instance.new("UICorner")
	corner.Parent = b
	b.Activated:Connect(function()
		remotes[remote]:FireServer()
	end)
	return b
end

makeButton("CLICAR!", UDim2.new(0.5, -110, 0.8, 0), Color3.fromRGB(46, 160, 67), "Click")
makeButton("Melhorar poder", UDim2.new(0.5, -240, 0.9, 0), Color3.fromRGB(37, 99, 235), "BuyUpgrade")
makeButton("Rebirth", UDim2.new(0.5, 20, 0.9, 0), Color3.fromRGB(168, 85, 247), "Rebirth")
