--!strict
-- Chances da roleta. Fonte: docs/README.md §9 (versão mais recente, decisão do usuário).
-- Ver também a issue #3 (C3), que pede para corrigir os documentos antigos.
--
-- Regra:
--   * Incomum, rara e épica têm chance fixa em todas as ilhas.
--   * Lendária, mítica e secreta ficam mais raras a cada ilha: o "1 em N"
--     cresce 10% do valor base por ilha, em juros simples
--     (ilha n: N × (1 + 0,1 × (n − 1))).
--   * A comum fica com o que sobrar para fechar 100%.
--   * Dentro da raridade sorteada, cada personagem tem a mesma chance (🟡, a confirmar).

local RarityConfig = require(script.Parent.RarityConfig)
type RarityId = RarityConfig.RarityId

local RollConfig = {}

-- Chances fixas em % (iguais em todas as ilhas).
RollConfig.FIXED_PERCENT = {
	Uncommon = 25,
	Rare = 9,
	Epic = 4.5,
} :: { [RarityId]: number }

-- "1 em N" na ilha 1.
RollConfig.BASE_ONE_IN = {
	Legendary = 300,
	Mythic = 5000,
	Secret = 100000,
} :: { [RarityId]: number }

RollConfig.DECAY_PER_MAP = 0.10 -- juros simples sobre o valor base

-- Raridades que a sorte afeta (+5% por boost de sorte, §10).
RollConfig.LUCK_AFFECTS = { "Epic", "Legendary", "Mythic", "Secret" } :: { RarityId }
-- TODO(#2 · C2): sorte soma ou multiplica? A fórmula da sorte total ainda não existe.

-- Exibição: acima de 1% arredonda para inteiro; abaixo, 2 algarismos significativos.
-- O arredondamento é SÓ visual: o sorteio usa sempre o valor exato (ex.: épica 4,5% aparece "5%").
RollConfig.DISPLAY_INTEGER_ABOVE = 1

-- "1 em N" de uma raridade rara numa ilha.
function RollConfig.oneIn(rarity: RarityId, mapId: number): number
	return RollConfig.BASE_ONE_IN[rarity] * (1 + RollConfig.DECAY_PER_MAP * (mapId - 1))
end

-- Chances em % de cada raridade numa ilha, sem sorte. Soma = 100.
function RollConfig.percentages(mapId: number): { [RarityId]: number }
	local result: { [RarityId]: number } = {}
	local used = 0
	for rarity, percent in RollConfig.FIXED_PERCENT do
		result[rarity] = percent
		used += percent
	end
	for rarity in RollConfig.BASE_ONE_IN do
		local percent = 100 / RollConfig.oneIn(rarity, mapId)
		result[rarity] = percent
		used += percent
	end
	result.Common = 100 - used
	return result
end

-- Texto mostrado ao jogador para uma chance em %.
function RollConfig.formatPercent(percent: number): string
	if percent >= RollConfig.DISPLAY_INTEGER_ABOVE then
		return string.format("%d%%", math.floor(percent + 0.5))
	end
	-- 2 algarismos significativos
	local digits = math.max(0, 1 - math.floor(math.log10(percent)))
	local text = string.format("%." .. digits .. "f", percent)
	if text:find("%.") then
		text = text:gsub("0+$", ""):gsub("%.$", "") -- tira zeros que sobram: 0,020 -> 0,02
	end
	return (text:gsub("%.", ",")) .. "%"
end

return RollConfig
