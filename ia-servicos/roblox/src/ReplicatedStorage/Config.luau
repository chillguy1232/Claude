-- Configuração central do jogo. Altera aqui para equilibrar a economia.
return {
	DataStoreName = "PlayerData_v1",
	StartPower = 1,
	UpgradeBaseCost = 10,
	UpgradeCostGrowth = 1.15,
	RebirthBaseCost = 5000,   -- custo x (rebirths + 1)
	RebirthBonus = 0.5,       -- +50% por rebirth
	ClickCooldown = 0.05,     -- segundos (anti-spam no servidor)
	SaveInterval = 60,
}
