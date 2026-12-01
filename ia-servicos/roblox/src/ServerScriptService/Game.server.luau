-- Lógica do servidor (autoridade): cliques, upgrades, rebirth e gravação de dados.
-- NÃO TESTADO em Roblox Studio: testa em Play Solo antes de publicar.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")

local Config = require(ReplicatedStorage.Config)
local store = DataStoreService:GetDataStore(Config.DataStoreName)

local remotes = Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = ReplicatedStorage

local function newRemote(name)
	local r = Instance.new("RemoteEvent")
	r.Name = name
	r.Parent = remotes
	return r
end
local clickRemote = newRemote("Click")
local upgradeRemote = newRemote("BuyUpgrade")
local rebirthRemote = newRemote("Rebirth")

local profiles = {} -- [Player] = { Coins, Power, Rebirths, loaded, lastClick }

local function upgradeCost(p)
	return math.floor(Config.UpgradeBaseCost * Config.UpgradeCostGrowth ^ (p.Power - Config.StartPower))
end

local function rebirthCost(p)
	return Config.RebirthBaseCost * (p.Rebirths + 1)
end

local function clickValue(p)
	return math.floor(p.Power * (1 + p.Rebirths * Config.RebirthBonus))
end

local function syncStats(player)
	local p = profiles[player]
	local ls = player:FindFirstChild("leaderstats")
	if not p or not ls then return end
	ls.Coins.Value = p.Coins
	ls.Power.Value = p.Power
	ls.Rebirths.Value = p.Rebirths
end

local function save(player)
	local p = profiles[player]
	-- Só grava se os dados foram carregados com sucesso (evita apagar progresso).
	if not p or not p.loaded then return end
	local ok, err = pcall(function()
		store:SetAsync("u_" .. player.UserId, {
			Coins = p.Coins, Power = p.Power, Rebirths = p.Rebirths,
		})
	end)
	if not ok then warn("Falha ao gravar", player.Name, err) end
end

Players.PlayerAdded:Connect(function(player)
	local ls = Instance.new("Folder")
	ls.Name = "leaderstats"
	for _, name in ipairs({ "Coins", "Power", "Rebirths" }) do
		local v = Instance.new("IntValue")
		v.Name = name
		v.Parent = ls
	end
	ls.Parent = player

	local p = { Coins = 0, Power = Config.StartPower, Rebirths = 0, loaded = false, lastClick = 0 }
	profiles[player] = p

	local ok, data = pcall(function()
		return store:GetAsync("u_" .. player.UserId)
	end)
	if ok then
		if data then
			p.Coins = tonumber(data.Coins) or 0
			p.Power = tonumber(data.Power) or Config.StartPower
			p.Rebirths = tonumber(data.Rebirths) or 0
		end
		p.loaded = true
	else
		warn("Falha ao carregar", player.Name, data)
		-- Sem loaded=true: o progresso desta sessão não será gravado por cima.
	end
	syncStats(player)
end)

Players.PlayerRemoving:Connect(function(player)
	save(player)
	profiles[player] = nil
end)

clickRemote.OnServerEvent:Connect(function(player)
	local p = profiles[player]
	if not p then return end
	local now = os.clock()
	if now - p.lastClick < Config.ClickCooldown then return end
	p.lastClick = now
	p.Coins += clickValue(p)
	syncStats(player)
end)

upgradeRemote.OnServerEvent:Connect(function(player)
	local p = profiles[player]
	if not p then return end
	local cost = upgradeCost(p)
	if p.Coins >= cost then
		p.Coins -= cost
		p.Power += 1
		syncStats(player)
	end
end)

rebirthRemote.OnServerEvent:Connect(function(player)
	local p = profiles[player]
	if not p then return end
	if p.Coins >= rebirthCost(p) then
		p.Coins = 0
		p.Power = Config.StartPower
		p.Rebirths += 1
		syncStats(player)
	end
end)

-- Gravação periódica e ao fechar o servidor.
task.spawn(function()
	while true do
		task.wait(Config.SaveInterval)
		for player in pairs(profiles) do
			save(player)
		end
	end
end)

game:BindToClose(function()
	for player in pairs(profiles) do
		save(player)
	end
end)
