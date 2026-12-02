--!strict
-- Os 72 personagens. Fonte: docs/README.md §5 (todos ✅).
--
-- O primeiro elemento é o principal (usado na defesa e no ataque especial).
-- Atributos (atk, hp, speed) ainda não existem: TODO(#6 · F1).
-- DPS do seguidor no mapa = atk × (speed ÷ 100).

local ElementConfig = require(script.Parent.ElementConfig)
local RarityConfig = require(script.Parent.RarityConfig)

type ElementId = ElementConfig.ElementId
type RarityId = RarityConfig.RarityId

export type Card = {
	id: string,
	name: string,
	map: number,
	rarity: RarityId,
	elements: { ElementId },
	hpBuff: boolean, -- +10% de vida (só com elemento único)
	atk: number?, -- TODO(#6)
	hp: number?, -- TODO(#6)
	speed: number?, -- TODO(#6)
}

local CardConfig = {}

-- Buff de +10% de vida para cartas de elemento único (✅).
CardConfig.HP_BUFF = 0.10

local function card(id: string, name: string, map: number, rarity: RarityId, elements: { ElementId }, hpBuff: boolean?): Card
	return {
		id = id,
		name = name,
		map = map,
		rarity = rarity,
		elements = elements,
		hpBuff = hpBuff == true,
	}
end

local HP = true -- marca do buff de vida, só para deixar a lista legível

CardConfig.LIST = {
	-- Mapa 1 — One Piece
	card("op_usopp", "Usopp", 1, "Common", { "Plant" }, HP),
	card("op_chopper", "Chopper", 1, "Common", { "Common" }, HP),
	card("op_franky", "Franky", 1, "Common", { "Lightning" }),
	card("op_sanji", "Sanji", 1, "Uncommon", { "Fire" }),
	card("op_brook", "Brook", 1, "Uncommon", { "Spirit" }),
	card("op_robin", "Nico Robin", 1, "Rare", { "Plant" }, HP),
	card("op_jinbe", "Jinbe", 1, "Rare", { "Water" }),
	card("op_zoro", "Zoro", 1, "Epic", { "Fighter", "Steel" }),
	card("op_hancock", "Boa Hancock", 1, "Epic", { "Magic" }),
	card("op_law", "Law", 1, "Legendary", { "Magic" }),
	card("op_luffy", "Luffy", 1, "Mythic", { "Fire", "Spirit" }),
	card("op_shanks", "Shanks", 1, "Secret", { "Dark", "Wind" }),

	-- Mapa 2 — Naruto
	card("nar_konohamaru", "Konohamaru", 2, "Common", { "Common" }, HP),
	card("nar_kiba", "Kiba", 2, "Common", { "Wind" }),
	card("nar_rocklee", "Rock Lee", 2, "Common", { "Fighter" }, HP),
	card("nar_shikamaru", "Shikamaru", 2, "Uncommon", { "Dark" }),
	card("nar_hinata", "Hinata", 2, "Uncommon", { "Wind" }),
	card("nar_gaara", "Gaara", 2, "Rare", { "Earth" }),
	card("nar_kakashi", "Kakashi", 2, "Rare", { "Lightning" }),
	card("nar_sakura", "Sakura", 2, "Epic", { "Fighter" }, HP),
	card("nar_sasuke", "Sasuke", 2, "Epic", { "Lightning" }),
	card("nar_minato", "Minato", 2, "Legendary", { "Lightning", "Magic" }),
	card("nar_naruto", "Naruto", 2, "Mythic", { "Wind", "Fire" }),
	card("nar_madara", "Madara", 2, "Secret", { "Fire", "Earth" }),

	-- Mapa 3 — Chainsaw Man
	card("csm_kobeni", "Kobeni", 3, "Common", { "Common" }, HP),
	card("csm_katanaman", "Katana Man", 3, "Common", { "Steel" }),
	card("csm_yoru", "Yoru", 3, "Common", { "Dark" }),
	card("csm_quanxi", "Quanxi", 3, "Uncommon", { "Fighter" }, HP),
	card("csm_himeno", "Himeno", 3, "Uncommon", { "Fire" }),
	card("csm_aki", "Aki", 3, "Rare", { "Lightning" }),
	card("csm_power", "Power", 3, "Rare", { "Poison", "Dark" }),
	card("csm_kishibe", "Kishibe", 3, "Epic", { "Spirit" }),
	card("csm_reze", "Reze", 3, "Epic", { "Fire", "Lightning" }),
	card("csm_denji", "Denji", 3, "Legendary", { "Steel", "Spirit" }),
	card("csm_pochita", "Pochita", 3, "Mythic", { "Dark", "Fire" }),
	card("csm_makima", "Makima", 3, "Secret", { "Steel", "Dark" }),

	-- Mapa 4 — Jujutsu Kaisen
	card("jjk_panda", "Panda", 4, "Common", { "Common" }, HP),
	card("jjk_maki", "Maki", 4, "Common", { "Fighter" }, HP),
	card("jjk_meimei", "Mei Mei", 4, "Common", { "Spirit" }),
	card("jjk_nanami", "Nanami", 4, "Uncommon", { "Steel" }),
	card("jjk_choso", "Choso", 4, "Uncommon", { "Poison" }, HP),
	card("jjk_megumi", "Megumi", 4, "Rare", { "Spirit" }),
	card("jjk_nobara", "Nobara", 4, "Rare", { "Earth" }),
	card("jjk_yuji", "Yuji", 4, "Epic", { "Lightning", "Fighter" }),
	card("jjk_toge", "Toge", 4, "Epic", { "Wind" }),
	card("jjk_gojo", "Gojo", 4, "Legendary", { "Magic", "Light" }),
	card("jjk_mahoraga", "Mahoraga", 4, "Mythic", { "Spirit", "Dark" }),
	card("jjk_sukuna", "Sukuna", 4, "Secret", { "Fire", "Earth" }),

	-- Mapa 5 — Hunter x Hunter
	card("hxh_leorio", "Leorio", 5, "Common", { "Common" }, HP),
	card("hxh_uvogin", "Uvogin", 5, "Common", { "Fighter" }, HP),
	card("hxh_kite", "Kite", 5, "Common", { "Steel" }),
	card("hxh_feitan", "Feitan", 5, "Uncommon", { "Earth" }),
	card("hxh_illumi", "Illumi", 5, "Uncommon", { "Dark" }),
	card("hxh_killua", "Killua", 5, "Rare", { "Lightning" }),
	card("hxh_gon", "Gon", 5, "Rare", { "Fighter" }, HP),
	card("hxh_hisoka", "Hisoka", 5, "Epic", { "Magic" }),
	card("hxh_netero", "Netero", 5, "Epic", { "Fighter", "Light" }),
	card("hxh_ging", "Ging", 5, "Legendary", { "Spirit", "Fighter" }),
	card("hxh_chrollo", "Chrollo", 5, "Mythic", { "Spirit", "Magic" }),
	card("hxh_meruem", "Meruem", 5, "Secret", { "Plant", "Fighter" }),

	-- Mapa 6 — Black Clover
	card("bc_charmy", "Charmy", 6, "Common", { "Common" }, HP),
	card("bc_gordon", "Gordon", 6, "Common", { "Steel" }),
	card("bc_finral", "Finral", 6, "Common", { "Fighter" }, HP),
	card("bc_gauche", "Gauche", 6, "Uncommon", { "Ice" }),
	card("bc_lolo", "Lolo", 6, "Uncommon", { "Magic" }),
	card("bc_julius", "Julius", 6, "Rare", { "Light" }, HP),
	card("bc_mereoleona", "Mereoleona", 6, "Rare", { "Fire" }),
	card("bc_noelle", "Noelle", 6, "Epic", { "Water", "Light" }),
	card("bc_yami", "Yami", 6, "Epic", { "Dark", "Fighter" }),
	card("bc_asta", "Asta", 6, "Legendary", { "Dark", "Magic" }),
	card("bc_yuno", "Yuno", 6, "Mythic", { "Wind", "Light" }),
	card("bc_lucius", "Lucius", 6, "Secret", { "Spirit", "Light" }),
} :: { Card }

-- Índices para busca rápida.
CardConfig.BY_ID = {} :: { [string]: Card }
CardConfig.BY_MAP = {} :: { [number]: { Card } }
CardConfig.BY_MAP_RARITY = {} :: { [number]: { [RarityId]: { Card } } }

for _, c in CardConfig.LIST do
	assert(CardConfig.BY_ID[c.id] == nil, "id repetido: " .. c.id)
	CardConfig.BY_ID[c.id] = c

	CardConfig.BY_MAP[c.map] = CardConfig.BY_MAP[c.map] or {}
	table.insert(CardConfig.BY_MAP[c.map], c)

	CardConfig.BY_MAP_RARITY[c.map] = CardConfig.BY_MAP_RARITY[c.map] or {}
	local byRarity = CardConfig.BY_MAP_RARITY[c.map]
	byRarity[c.rarity] = byRarity[c.rarity] or {}
	table.insert(byRarity[c.rarity], c)
end

-- Duplas e trios com buff juntos. TODO(#13 · P4): lista completa e valores.
CardConfig.SYNERGIES = {
	{ cards = { "nar_sakura", "nar_sasuke" }, bonus = nil :: number? },
}

return CardConfig
