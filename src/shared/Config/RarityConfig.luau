--!strict
-- Raridades, notas, shiny e venda. Fonte: docs/README.md §4 e §8.

export type RarityId = "Common" | "Uncommon" | "Rare" | "Epic" | "Legendary" | "Mythic" | "Secret"
export type GradeId = "C" | "B" | "A" | "S" | "S+"

local RarityConfig = {}

-- Da mais comum para a mais rara. O índice é usado como "nível" da raridade.
RarityConfig.ORDER = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret" } :: { RarityId }

RarityConfig.DISPLAY_NAME = {
	Common = "Comum",
	Uncommon = "Incomum",
	Rare = "Rara",
	Epic = "Épica",
	Legendary = "Lendária",
	Mythic = "Mítica",
	Secret = "Secreta",
} :: { [RarityId]: string }

-- Quantos personagens de cada raridade existem por mapa (✅). Total 12.
RarityConfig.CARDS_PER_MAP = {
	Common = 3,
	Uncommon = 2,
	Rare = 2,
	Epic = 2,
	Legendary = 1,
	Mythic = 1,
	Secret = 1,
} :: { [RarityId]: number }

-- Máximo de elementos por raridade (✅): comuns e incomuns têm 1; raras ou acima até 2.
RarityConfig.MAX_ELEMENTS = {
	Common = 1,
	Uncommon = 1,
	Rare = 2,
	Epic = 2,
	Legendary = 2,
	Mythic = 2,
	Secret = 2,
} :: { [RarityId]: number }

-- Venda em moedas (🟡). Shiny vende ×5.
RarityConfig.SELL_PRICE = {
	Common = 10,
	Uncommon = 25,
	Rare = 60,
	Epic = 150,
	Legendary = 500,
	Mythic = 1500,
	Secret = 5000,
} :: { [RarityId]: number }

-- Shiny: 1 em 100, skin diferente e mais dano.
RarityConfig.SHINY_CHANCE = 1 / 100
RarityConfig.SHINY_SELL_MULTIPLIER = 5
RarityConfig.SHINY_DAMAGE_BONUS = nil :: number? -- TODO(#11 · P2): quanto de dano a mais

-- Nota sorteada na roleta (🟡). Soma = 100.
RarityConfig.GRADE_ORDER = { "C", "B", "A", "S", "S+" } :: { GradeId }
RarityConfig.GRADE_CHANCE = {
	C = 60,
	B = 25,
	A = 10,
	S = 4,
	["S+"] = 1,
} :: { [GradeId]: number }

-- Bônus por ter sido tirada na roleta (🟡, §8).
RarityConfig.ROLL_BONUS = {
	Mythic = { damage = 0.15, resistant = false },
	Secret = { damage = 0.20, resistant = true }, -- vantagem de elemento contra ela vira neutra
} :: { [RarityId]: { damage: number, resistant: boolean } }

-- Nível da carta (sobe com uso).
RarityConfig.MAX_CARD_LEVEL = 10
RarityConfig.CARD_LEVEL_XP = nil :: { number }? -- TODO(#12 · P3): XP por nível

function RarityConfig.index(rarity: RarityId): number
	return table.find(RarityConfig.ORDER, rarity) :: number
end

return RarityConfig
