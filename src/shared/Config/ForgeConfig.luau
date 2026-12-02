--!strict
-- Forja de Poder (máquina de upgrade) e fragmentos da torre. Fonte: docs/README.md §7 e §8 (🟡).
--
-- Gasta só Fragmentos de Poder (não usa moeda).
-- Todos os custos abaixo são do mapa 1 e são multiplicados pelo multiplicador
-- do mapa mais alto liberado (×1,25 por ilha).

local ForgeConfig = {}

-- Multiplicador de custo pelo mapa mais alto liberado (valores do documento).
ForgeConfig.MAP_COST_MULTIPLIER = { 1.00, 1.25, 1.56, 1.95, 2.44, 3.05 }

-- Subir raridade: custo de cada subida (comum→incomum, …, mítica→secreta). Total 1.640.
ForgeConfig.RARITY_UP_COST = { 10, 20, 60, 150, 400, 1000 }
ForgeConfig.RARITY_UP_BONUS = 0.10 -- cada subida: +10% dano e vida

-- Subir nota.
ForgeConfig.GRADE_UP_COST = {
	["C"] = 30, -- C→B
	["B"] = 90, -- B→A
	["A"] = 270, -- A→S
	["S"] = 800, -- S→S+
}

-- Ponto de status: 5, 8, 11, 17, 25… (o documento diz ×1,5; os 3 primeiros não seguem isso à risca).
ForgeConfig.STAT_POINT_COST_START = { 5, 8, 11, 17, 25 }
ForgeConfig.STAT_POINT_COST_GROWTH = 1.5 -- a partir do último valor da lista

-- Teto: carta subida chega no máximo a 80% do mítico do mesmo mapa.
ForgeConfig.POWER_CAP_OF_MYTHIC = 0.80
ForgeConfig.CAP_INCLUDES_GRADE = nil :: boolean? -- TODO(#15 · P6)

-- Fragmentos ganhos (mapa 1).
ForgeConfig.FRAGMENTS_PER_TOWER = {
	Easy = 0, -- torre fácil não dá fragmento
	Medium = 225, -- TODO(#23 · P14): 7 torres médias não chegam a 1.640
	Hard = 280,
	Ultra = 340,
}
ForgeConfig.FRAGMENTS_MINIBOSS = 25
ForgeConfig.FRAGMENTS_BOSS = 100
ForgeConfig.FRAGMENTS_MINION = { amount = 1, chance = 0.01 }
ForgeConfig.DROP_BOOST_BONUS = 0.10 -- +10% de fragmentos por boost de drop, até 3

-- Torre (§7).
ForgeConfig.TOWER = {
	floors = 50,
	maxEnemiesPerFloor = 6,
	miniBossEvery = 10, -- "~10"
	difficultyMultiplier = { Easy = 1, Medium = 2, Hard = 4, Ultra = 8 }, -- vida e recompensas (🟡)
	inLaunch = { Easy = true, Medium = true, Hard = false, Ultra = false },
	teamMain = 3,
	teamBench = 3,
	potionChancePerFloor = { Easy = 0, Medium = 0, Hard = 0, Ultra = 0.20 }, -- TODO(#5 · C5)
	rareCardChanceFromBoss = 0.05, -- só da média para cima
}

-- Custo de subir raridade de `fromIndex` (1 = comum) com o mapa mais alto liberado `highestMap`.
function ForgeConfig.rarityUpCost(fromIndex: number, highestMap: number): number
	return math.ceil(ForgeConfig.RARITY_UP_COST[fromIndex] * ForgeConfig.MAP_COST_MULTIPLIER[highestMap])
end

-- Custo do n-ésimo ponto de status (n começa em 1).
function ForgeConfig.statPointCost(n: number): number
	local list = ForgeConfig.STAT_POINT_COST_START
	if n <= #list then
		return list[n]
	end
	return math.ceil(list[#list] * ForgeConfig.STAT_POINT_COST_GROWTH ^ (n - #list))
end

return ForgeConfig
