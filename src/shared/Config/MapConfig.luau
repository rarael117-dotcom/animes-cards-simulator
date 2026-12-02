--!strict
-- Mapas, economia do mapa e combate no mapa. Fonte: docs/README.md §2, §3 e §4.
--
-- Moeda e pacote crescem ×2,5 por mapa; liberação ×3 (🟡).
-- Os valores abaixo são os da tabela do documento (já arredondados).

export type MapInfo = {
	id: number,
	name: string,
	coinPerEnemy: number,
	packPrice: number,
	unlockPrice: number, -- 0 = já liberado
	inLaunch: boolean, -- entra no lançamento (§15)
}

local MapConfig = {}

MapConfig.LIST = {
	{ id = 1, name = "One Piece", coinPerEnemy = 10, packPrice = 100, unlockPrice = 0, inLaunch = true },
	{ id = 2, name = "Naruto", coinPerEnemy = 25, packPrice = 250, unlockPrice = 1000, inLaunch = true },
	{ id = 3, name = "Chainsaw Man", coinPerEnemy = 60, packPrice = 625, unlockPrice = 3000, inLaunch = true },
	{ id = 4, name = "Jujutsu Kaisen", coinPerEnemy = 150, packPrice = 1560, unlockPrice = 9000, inLaunch = false },
	{ id = 5, name = "Hunter x Hunter", coinPerEnemy = 375, packPrice = 3900, unlockPrice = 27000, inLaunch = false },
	{ id = 6, name = "Black Clover", coinPerEnemy = 940, packPrice = 9750, unlockPrice = 81000, inLaunch = false },
} :: { MapInfo }

-- Inimigos do mapa.
MapConfig.ENEMY_RESPAWN_SECONDS = 2 -- ✅
MapConfig.ENEMY_HP_GROWTH = 2.5 -- vida ×2,5 por mapa (🟡)
MapConfig.ENEMY_BASE_HP = nil :: number? -- TODO(#6 · F1): vida do inimigo do mapa 1
-- Inimigos são compartilhados: todos que deram dano recebem a moeda (✅).

-- Força da carta por ilha: +10% do valor base da ilha 1 por ilha, linear (✅, testar; alternativa 5%).
MapConfig.CARD_POWER_PER_MAP = 0.10

-- Combate no mapa (🟡).
MapConfig.MAX_FOLLOWERS = 3
MapConfig.CLICK_DPS_FRACTION = 0.10 -- cada clique = 10% do DPS
MapConfig.MAX_CLICKS_PER_SECOND = 10 -- limite no servidor
MapConfig.TARGET_SECONDS_PER_ENEMY = { min = 2, max = 4 } -- mapa 1 com 3 seguidores
-- Elemento não conta no mapa, só na torre.

function MapConfig.get(id: number): MapInfo
	return MapConfig.LIST[id]
end

-- Multiplicador de força de uma carta do mapa `id` (ilha 1 = 1,0; ilha 6 = 1,5).
function MapConfig.cardPowerMultiplier(id: number): number
	return 1 + MapConfig.CARD_POWER_PER_MAP * (id - 1)
end

function MapConfig.enemyHp(id: number): number?
	local base = MapConfig.ENEMY_BASE_HP
	if base == nil then
		return nil
	end
	return base * MapConfig.ENEMY_HP_GROWTH ^ (id - 1)
end

return MapConfig
