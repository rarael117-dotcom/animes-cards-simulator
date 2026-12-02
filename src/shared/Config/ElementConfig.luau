--!strict
-- Elementos e tabela de vantagens. Fonte: docs/README.md §6 (✅ aprovado).
--
-- Só guardamos "forte contra". O "fraco contra" da tabela do documento é
-- exatamente o inverso (A é fraco contra B quando B é forte contra A),
-- então ele é calculado, nunca digitado à mão.

export type ElementId =
	"Fire" | "Water" | "Plant" | "Lightning" | "Earth" | "Ice" | "Steel" | "Dark"
	| "Fighter" | "Common" | "Wind" | "Spirit" | "Poison" | "Light" | "Magic"

local ElementConfig = {}

-- Ordem e nomes exibidos ao jogador.
ElementConfig.ORDER = {
	"Fire", "Water", "Plant", "Lightning", "Earth", "Ice", "Steel", "Dark",
	"Fighter", "Common", "Wind", "Spirit", "Poison", "Light", "Magic",
} :: { ElementId }

ElementConfig.DISPLAY_NAME = {
	Fire = "Fogo",
	Water = "Água",
	Plant = "Planta",
	Lightning = "Raio",
	Earth = "Terra",
	Ice = "Gelo",
	Steel = "Aço",
	Dark = "Dark",
	Fighter = "Lutador",
	Common = "Comum",
	Wind = "Vento",
	Spirit = "Espírito",
	Poison = "Veneno",
	Light = "Luz",
	Magic = "Magia",
} :: { [ElementId]: string }

-- Coluna "Forte contra" da tabela.
ElementConfig.STRONG_AGAINST = {
	Fire = { "Plant", "Ice", "Steel" },
	Water = { "Fire", "Earth", "Poison" },
	Plant = { "Water", "Earth", "Light" },
	Lightning = { "Water", "Ice", "Fighter" },
	Earth = { "Fire", "Lightning", "Wind" },
	Ice = { "Plant", "Wind", "Light" },
	Steel = { "Ice", "Poison", "Magic" },
	Dark = { "Spirit", "Magic", "Common" },
	Fighter = { "Common", "Dark", "Steel" },
	Common = { "Spirit", "Poison", "Light" },
	Wind = { "Plant", "Fighter", "Poison" },
	Spirit = { "Fighter", "Light", "Earth" },
	Poison = { "Plant", "Spirit", "Magic" },
	Light = { "Dark", "Water", "Lightning" },
	Magic = { "Fighter", "Lightning", "Common" },
} :: { [ElementId]: { ElementId } }

-- Dano = 1 + 0,3 × efeito (+30% superefetivo, −30% desvantagem).
ElementConfig.EFFECT_STEP = 0.3

-- Mesmo elemento no time: +10% (✅).
ElementConfig.SAME_ELEMENT_TEAM_BONUS = 0.10

-- Avisos na tela (🟡).
ElementConfig.HIT_TEXT = {
	Super = { text = "Super efetivo!", color = Color3.fromRGB(80, 200, 90) },
	Weak = { text = "Pouco efetivo…", color = Color3.fromRGB(150, 150, 150) },
	Resisted = { text = "Resistente!", color = Color3.fromRGB(80, 150, 230) }, -- só secreto
}

-- Tabela rápida: lookup[atacante][defensor] = true se superefetivo.
local strongLookup: { [ElementId]: { [ElementId]: boolean } } = {}
for attacker, targets in ElementConfig.STRONG_AGAINST do
	local set = {}
	for _, target in targets do
		set[target] = true
	end
	strongLookup[attacker] = set
end

function ElementConfig.isStrong(attacker: ElementId, defender: ElementId): boolean
	return strongLookup[attacker][defender] == true
end

-- Lista "Fraco contra" de um elemento (para mostrar na carta).
function ElementConfig.weakAgainst(element: ElementId): { ElementId }
	local list = {}
	for _, other in ElementConfig.ORDER do
		if strongLookup[other][element] then
			table.insert(list, other)
		end
	end
	return list
end

--[[
	Efeito de um ataque: +1, 0 ou −1.
	- attackElement: elemento do ataque usado.
	- defenderPrimary: só o elemento principal (o primeiro) do defensor conta.
	- defenderResistant: carta secreta tirada na roleta (vantagem contra ela vira neutra).
]]
function ElementConfig.effect(attackElement: ElementId, defenderPrimary: ElementId, defenderResistant: boolean?): number
	if ElementConfig.isStrong(attackElement, defenderPrimary) then
		return if defenderResistant then 0 else 1
	elseif ElementConfig.isStrong(defenderPrimary, attackElement) then
		return -1
	end
	return 0
end

function ElementConfig.multiplier(attackElement: ElementId, defenderPrimary: ElementId, defenderResistant: boolean?): number
	return 1 + ElementConfig.EFFECT_STEP * ElementConfig.effect(attackElement, defenderPrimary, defenderResistant)
end

return ElementConfig
