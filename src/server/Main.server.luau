--!strict
-- Ponto de entrada do servidor.
-- Por enquanto só carrega as configs e confere se estão consistentes,
-- mostrando o resultado no Output do Studio.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Config")
local ElementConfig = require(Config:WaitForChild("ElementConfig"))
local RarityConfig = require(Config:WaitForChild("RarityConfig"))
local CardConfig = require(Config:WaitForChild("CardConfig"))
local MapConfig = require(Config:WaitForChild("MapConfig"))
local RollConfig = require(Config:WaitForChild("RollConfig"))
local ForgeConfig = require(Config:WaitForChild("ForgeConfig"))

local problemas: { string } = {}
local function conferir(ok: boolean, mensagem: string)
	if not ok then
		table.insert(problemas, mensagem)
	end
end

-- Elementos
conferir(#ElementConfig.ORDER == 15, "deveriam existir 15 elementos")
conferir(ElementConfig.multiplier("Fire", "Plant") == 1.3, "Fogo contra Planta deveria dar ×1,3")
conferir(ElementConfig.multiplier("Plant", "Fire") == 0.7, "Planta contra Fogo deveria dar ×0,7")
conferir(ElementConfig.multiplier("Fire", "Plant", true) == 1, "secreta deveria resistir à vantagem")

-- Cartas
conferir(#CardConfig.LIST == 72, "deveriam existir 72 cartas, existem " .. #CardConfig.LIST)
for _, mapa in MapConfig.LIST do
	local porRaridade = CardConfig.BY_MAP_RARITY[mapa.id]
	for raridade, quantidade in RarityConfig.CARDS_PER_MAP do
		local tem = if porRaridade and porRaridade[raridade] then #porRaridade[raridade] else 0
		conferir(tem == quantidade, `mapa {mapa.id}: {raridade} tem {tem}, deveria ter {quantidade}`)
	end
end
for _, carta in CardConfig.LIST do
	for _, elemento in carta.elements do
		conferir(ElementConfig.DISPLAY_NAME[elemento] ~= nil, `{carta.name}: elemento desconhecido {elemento}`)
	end
	conferir(#carta.elements <= RarityConfig.MAX_ELEMENTS[carta.rarity], `{carta.name}: elementos demais`)
	conferir(not carta.hpBuff or #carta.elements == 1, `{carta.name}: buff de vida só com elemento único`)
end

-- Roleta
for _, mapa in MapConfig.LIST do
	local soma = 0
	for _, chance in RollConfig.percentages(mapa.id) do
		soma += chance
	end
	conferir(math.abs(soma - 100) < 1e-9, `mapa {mapa.id}: chances somam {soma}, deveria ser 100`)
end

-- Forja
local totalRaridade = 0
for _, custo in ForgeConfig.RARITY_UP_COST do
	totalRaridade += custo
end
conferir(totalRaridade == 1640, "subir raridade deveria custar 1.640 no total")

if #problemas == 0 then
	local chances = RollConfig.percentages(1)
	print(
		`[Animes Cards] Configs OK: {#CardConfig.LIST} cartas, {#ElementConfig.ORDER} elementos, {#MapConfig.LIST} mapas.`
			.. ` Mapa 1: lendária {RollConfig.formatPercent(chances.Legendary)},`
			.. ` mítica {RollConfig.formatPercent(chances.Mythic)},`
			.. ` secreta {RollConfig.formatPercent(chances.Secret)}`
	)
else
	warn(`[Animes Cards] {#problemas} problema(s) nas configs:`)
	for _, p in problemas do
		warn("  - " .. p)
	end
end
