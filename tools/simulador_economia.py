#!/usr/bin/env python3
"""Simulador de economia do Animes Cards Simulator.

Lê os números direto de src/shared/Config/*.luau (nada é copiado à mão)
e gera o relatório docs/ECONOMIA.md.

Uso (na raiz do repositório):
    python3 tools/simulador_economia.py

Números PROVISÓRIOS (enquanto a issue #6 não define os atributos) ficam
na seção "SUPOSIÇÕES" logo abaixo e aparecem marcados no relatório.
"""
import math
import random
import re
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CONFIG = RAIZ / "src" / "shared" / "Config"
SAIDA = RAIZ / "docs" / "ECONOMIA.md"

# ---------------------------------------------------------------- SUPOSIÇÕES
# Tempo para derrotar um inimigo. Provisório: meio da meta de 2–4 s (§3).
# Supõe que o jogador fica mais forte no mesmo ritmo em que os inimigos crescem.
SEGUNDOS_POR_INIMIGO = 3.0  # TODO(#6)
SIMULACOES = 2000  # partidas simuladas para "completar o mapa"
SEMENTE = 117
# ---------------------------------------------------------------------------

RARIDADES = ["Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret"]
NOME = {"Common": "Comum", "Uncommon": "Incomum", "Rare": "Rara", "Epic": "Épica",
        "Legendary": "Lendária", "Mythic": "Mítica", "Secret": "Secreta"}


# ------------------------------------------------------------ leitura do Luau
def ler(nome):
    return (CONFIG / f"{nome}.luau").read_text(encoding="utf-8")


def tabela(texto, nome):
    """Lê `Config.NOME = { Chave = numero, ... }` como dict."""
    bloco = re.search(rf"\.{nome} = \{{(.*?)\n\}}", texto, re.S).group(1)
    return {k: float(v) for k, v in re.findall(r'\[?"?([\w+]+)"?\]? = ([\d.]+)', bloco)}


def lista(texto, nome):
    """Lê `Config.NOME = { 1, 2, 3 }` como lista."""
    bloco = re.search(rf"\.{nome} = \{{([^}}]*)\}}", texto).group(1)
    return [float(x) for x in re.findall(r"[\d.]+", bloco)]


def numero(texto, nome):
    return float(re.search(rf"\.{nome} = ([\d.]+)", texto).group(1))


def carregar():
    mapa_txt, roll_txt, rar_txt, forja_txt = ler("MapConfig"), ler("RollConfig"), ler("RarityConfig"), ler("ForgeConfig")
    mapas = [
        {"id": int(a), "nome": b, "moeda": int(c), "pacote": int(d), "liberar": int(e), "lancamento": f == "true"}
        for a, b, c, d, e, f in re.findall(
            r'id = (\d), name = "([^"]+)", coinPerEnemy = (\d+), packPrice = (\d+), unlockPrice = (\d+), inLaunch = (\w+)',
            mapa_txt)
    ]
    forja = {
        "subir_raridade": lista(forja_txt, "RARITY_UP_COST"),
        "subir_nota": list(tabela(forja_txt, "GRADE_UP_COST").values()),
        "mult_mapa": lista(forja_txt, "MAP_COST_MULTIPLIER"),
        "por_torre": tabela(forja_txt, "FRAGMENTS_PER_TOWER"),
    }
    return {
        "mapas": mapas,
        "fixas": tabela(roll_txt, "FIXED_PERCENT"),
        "base_1_em": tabela(roll_txt, "BASE_ONE_IN"),
        "queda": numero(roll_txt, "DECAY_PER_MAP"),
        "cartas_por_raridade": tabela(rar_txt, "CARDS_PER_MAP"),
        "venda": tabela(rar_txt, "SELL_PRICE"),
        "forja": forja,
    }


# -------------------------------------------------- mesma conta do RollConfig
def chances(cfg, mapa_id):
    """% de cada raridade numa ilha (espelho de RollConfig.percentages)."""
    r = dict(cfg["fixas"])
    for rar, n in cfg["base_1_em"].items():
        r[rar] = 100 / (n * (1 + cfg["queda"] * (mapa_id - 1)))
    r["Common"] = 100 - sum(r.values())
    return r


# ------------------------------------------------------------------- formatos
def br(x, casas=0):
    s = f"{x:,.{casas}f}".replace(",", "X").replace(".", ",").replace("X", ".")
    return s


def tempo(segundos):
    if segundos < 60:
        return f"{br(segundos)} s"
    if segundos < 3600:
        return f"{br(segundos / 60)} min"
    if segundos < 3600 * 10:
        return f"{br(segundos / 3600, 1)} h"
    return f"{br(segundos / 3600)} h"


# ---------------------------------------------------------------- simulações
def pacotes_para_completar(cfg, mapa_id, rng):
    """Mediana de pacotes para ter os 12 personagens de um mapa (Monte Carlo)."""
    p_carta = []
    ch = chances(cfg, mapa_id)
    for rar in RARIDADES:
        qtd = int(cfg["cartas_por_raridade"][rar])
        p_carta += [ch[rar] / 100 / qtd] * qtd
    resultados = []
    for _ in range(SIMULACOES):
        # tempo de espera geométrico de cada carta; completar = a última a sair
        resultados.append(max(math.ceil(math.log(1 - rng.random()) / math.log(1 - p)) for p in p_carta))
    resultados.sort()
    return resultados[len(resultados) // 2], resultados[int(len(resultados) * 0.9)]


# ------------------------------------------------------------------ relatório
def gerar():
    cfg = carregar()
    rng = random.Random(SEMENTE)
    L = []
    w = L.append

    w("# Relatório de economia")
    w("")
    w("> Gerado por `tools/simulador_economia.py` a partir de `src/shared/Config/`. Não edite à mão.")
    w(f"> **Provisório:** {br(SEGUNDOS_POR_INIMIGO, 1)} s por inimigo em todos os mapas, até a issue #6 definir os atributos.")
    w("")

    # 1. Roleta
    w("## 1. Roleta: pacotes em média até a primeira carta de cada raridade")
    w("")
    w("| Mapa | " + " | ".join(NOME[r] for r in RARIDADES[3:]) + " |")
    w("|---|" + "---|" * 4)
    for m in cfg["mapas"]:
        ch = chances(cfg, m["id"])
        celulas = []
        for rar in RARIDADES[3:]:
            pacotes = 100 / ch[rar]
            moedas = pacotes * m["pacote"]
            farm = moedas / (m["moeda"] / SEGUNDOS_POR_INIMIGO)
            celulas.append(f"{br(pacotes)} pacotes · {br(moedas)} moedas · {tempo(farm)} de farm")
        w(f"| {m['id']}. {m['nome']} | " + " | ".join(celulas) + " |")
    w("")
    w("Média: metade dos jogadores consegue antes disso, e alguns demoram bem mais.")
    w(f"O tempo de farm é provisório ({br(SEGUNDOS_POR_INIMIGO, 1)} s por inimigo, farmando no próprio mapa, sem boosts).")
    w("")

    # 2. Completar o mapa
    w("## 2. Completar a coleção de um mapa (os 12 personagens)")
    w("")
    w(f"Simulado {br(SIMULACOES)} vezes por mapa.")
    w("")
    w("| Mapa | Sem a secreta (metade consegue até) | Com a secreta (metade consegue até) | Com a secreta (90% consegue até) |")
    w("|---|---|---|---|")
    for m in cfg["mapas"]:
        med, p90 = pacotes_para_completar(cfg, m["id"], rng)
        # sem a secreta: as outras 11 cartas
        ch = chances(cfg, m["id"])
        p_sem = []
        for rar in RARIDADES[:-1]:
            q = int(cfg["cartas_por_raridade"][rar])
            p_sem += [ch[rar] / 100 / q] * q
        sem = sorted(max(math.ceil(math.log(1 - rng.random()) / math.log(1 - p)) for p in p_sem)
                     for _ in range(SIMULACOES))[SIMULACOES // 2]
        w(f"| {m['id']}. {m['nome']} | {br(sem)} pacotes | {br(med)} pacotes | {br(p90)} pacotes |")
    w("")

    # 3. Venda
    w("## 3. Quanto volta vendendo tudo que sai do pacote")
    w("")
    w("| Mapa | Preço do pacote | Venda média por pacote | Volta |")
    w("|---|---|---|---|")
    for m in cfg["mapas"]:
        ch = chances(cfg, m["id"])
        media = sum(ch[r] / 100 * cfg["venda"][r] for r in RARIDADES)
        w(f"| {m['id']}. {m['nome']} | {br(m['pacote'])} | {br(media, 1)} | {br(media / m['pacote'] * 100, 1)}% |")
    w("")
    w("A venda tem o mesmo valor em todos os mapas, mas o pacote fica mais caro. A partir do mapa 2, vender quase não ajuda.")
    w("")

    # 4. Tempo de farm
    w("## 4. Tempo de farm (provisório)")
    w("")
    w(f"Supondo {br(SEGUNDOS_POR_INIMIGO, 1)} s por inimigo, sem clique, sem boosts e sem poções.")
    w("")
    w("| Mapa | Moedas por minuto | 1 pacote | Liberar o próximo mapa |")
    w("|---|---|---|---|")
    total = 0.0
    for i, m in enumerate(cfg["mapas"]):
        por_seg = m["moeda"] / SEGUNDOS_POR_INIMIGO
        prox = cfg["mapas"][i + 1] if i + 1 < len(cfg["mapas"]) else None
        lib = "—"
        if prox:
            seg = prox["liberar"] / por_seg
            total += seg
            lib = f"{br(prox['liberar'])} moedas = {tempo(seg)} (acumulado {tempo(total)})"
        w(f"| {m['id']}. {m['nome']} | {br(por_seg * 60)} | {tempo(m['pacote'] / por_seg)} | {lib} |")
    w("")
    w("O tempo para liberar o próximo mapa conta só farm, sem gastar nada em pacotes.")
    w("")

    # 5. Forja
    f = cfg["forja"]
    total_rar = sum(f["subir_raridade"])
    total_nota = sum(f["subir_nota"])
    w("## 5. Forja de Poder (mapa 1)")
    w("")
    w(f"- Subir de comum até secreta: **{br(total_rar)}** fragmentos.")
    w(f"- Subir a nota de C até S+: **{br(total_nota)}** fragmentos.")
    w("")
    w("| Torre | Fragmentos por torre | Torres para raridade completa | Torres para nota completa | Torres para as duas |")
    w("|---|---|---|---|---|")
    for nome, chave in [("Média", "Medium"), ("Difícil", "Hard"), ("Ultra", "Ultra")]:
        fr = f["por_torre"][chave]
        w(f"| {nome} | {br(fr)} | {math.ceil(total_rar / fr)} | {math.ceil(total_nota / fr)} | {math.ceil((total_rar + total_nota) / fr)} |")
    w("")
    w("Os custos são multiplicados pelo mapa mais alto liberado: " +
      " / ".join(br(x, 2) for x in f["mult_mapa"]) + ".")
    w("")

    SAIDA.write_text("\n".join(L), encoding="utf-8")
    print(f"Relatório gerado: {SAIDA.relative_to(RAIZ)}")


if __name__ == "__main__":
    gerar()
