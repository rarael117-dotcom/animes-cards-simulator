# Pendências e contradições

Cada item vira uma issue no GitHub (`python3 tools/criar_issues.py`).
IDs: **C** = contradição (⚠️), **F** = falta definir algo grande, **P** = pendência menor (❓).
Quando um item for decidido, apague-o daqui e registre a decisão no `CHANGELOG.md`.

---

## Contradições (resolver antes de programar)

### C1 · Boosts e poções são vendidos com Robux?
Etiquetas: decisão, contradição, monetização

- `monetizacao.md`: Game Pass é a única venda; boosts não são comprados.
- `sistemas-basicos.md`: poção não é vendida por dinheiro real.
- `boosts-e-objetivos-da-torre.md`, `design-jogo.md` e o plano (Etapa 11): boosts e poções são vendidos com Robux.
- A tela de Loja segue a primeira versão.

**Decidir:** vende ou não? Se vender, quais itens (ver também F3).

### C2 · Sorte soma ou multiplica?
Etiquetas: decisão, contradição, economia

- `monetizacao.md` multiplica: ×1,30 × 1,2 × 1,5 = ×2,34.
- `boosts-e-objetivos-da-torre.md` soma: +30% +20% +50% = +100%, e a poção ×2.

**Decidir:** a fórmula final da sorte total (boosts + Game Passes + poção).

### C3 · Três versões das chances da roleta
Etiquetas: decisão, contradição, economia

- Versão atual (`design-jogo.md`, doc de boosts): 1/300, 1/5.000, 1/100.000, queda de 10% em juros simples.
- `exibicao-chances.md` e `personagens-one-piece.md`: 1%, 0,1%, 0,01%, queda de 5–9% acumulada.
- Docs dos mapas 4 a 6: queda composta 0,9 (0,729 / 0,6561 / 0,59049).
- `exibicao-chances.md` ainda fala em "sorte comprada com moeda", que foi proibida.

**Decidir:** confirmar a versão atual e corrigir os documentos antigos.

### C4 · Tutorial deixa o jogador com só 2 cartas
Etiquetas: decisão, contradição, tutorial

O jogador sai do tutorial com 2 cartas (presente + 1 pacote), mas a etapa 10 pede time de 3 + 3 no banco, e a calibração do DPS assume 3 seguidores.

**Decidir:** dar mais cartas/pacotes no tutorial, ou permitir time incompleto.

### C5 · Poções no lançamento
Etiquetas: decisão, contradição, torre

As poções só caem na torre ultra difícil, que não entra no lançamento.

**Decidir:** outra fonte de poções no lançamento (missões, diária, torre média) ou deixar poções para depois.

---

## Faltando (por ordem de importância)

### F1 · Atributos dos personagens (ATK, vida, velocidade)
Etiquetas: decisão, balanceamento, bloqueia-etapa-3

Os 72 personagens têm só elementos. Sem esses números não existe CardConfig, DPS, calibração de 2–4 s nem combate da torre. Falta também a força dos inimigos do mapa e da torre por andar.

### F2 · Fim de jogo (endgame) / rebirth
Etiquetas: decisão, retenção

Com 3 mapas no lançamento, quem libera o mapa 3 e zera a torre média fica sem objetivo. Avaliar rebirth (recomeçar com multiplicador permanente).

### F3 · Preços em Robux e Developer Products
Etiquetas: decisão, monetização

Nenhum preço definido (passes, boosts, poções). Game Pass se compra uma vez; receita recorrente vem de produtos comprados várias vezes. Depende de C1.

### F4 · Social e crescimento
Etiquetas: decisão, retenção

Placar (leaderboard), códigos promocionais (Discord/YouTube), eventos por tempo limitado, grupo do Roblox com bônus.

---

## Pendências menores

### P1 · Portal de auxílio continua grátis sem a Game Pass de Teleporte?
Etiquetas: decisão, mapas

### P2 · Quanto de dano o shiny dá a mais?
Etiquetas: decisão, cartas, balanceamento

### P3 · XP necessário para subir o nível da carta (1 a 10)
Etiquetas: decisão, cartas, balanceamento

### P4 · Duplas e trios: lista e valores do buff
Etiquetas: decisão, cartas

Primeira dupla já definida: Sakura e Sasuke.

### P5 · Lista de ataques especiais por personagem
Etiquetas: decisão, torre, cartas

Tipos já definidos: área, alvo único, imobilizar.

### P6 · A nota (C a S+) entra no teto de 80% do mítico?
Etiquetas: decisão, forja, balanceamento

### P7 · Fontes dos boosts: quais entregam o quê e com que chance
Etiquetas: decisão, economia

Fontes: torre, missões, nível, recompensa diária.

### P8 · Efeito em % de cada tipo de poção
Etiquetas: decisão, economia

Tipos: moeda, sorte, dano, drop.

### P9 · Tamanho da Game Pass de Inventário
Etiquetas: decisão, monetização

### P10 · Curva de XP e número de níveis do jogador
Etiquetas: decisão, retenção

### P11 · Valores da recompensa diária (7 dias)
Etiquetas: decisão, retenção

### P12 · Passivas e equipamentos finais
Etiquetas: decisão, cartas

### P13 · Telas: Progresso no menu ou em Configurações; minimapa ou barra; layout de celular/console
Etiquetas: decisão, interface

### P14 · Torre média: 7 torres não pagam a subida até secreta
Etiquetas: decisão, forja, balanceamento

O documento diz que subir uma carta de comum até secreta (1.640 fragmentos) custa "7 torres médias, 6 difíceis ou 5 ultra".
As contas: 7 × 225 = 1.575 (faltam 65), 6 × 280 = 1.680 ✓, 5 × 340 = 1.700 ✓.

**Decidir:** torre média passa a dar 235 fragmentos (7 × 235 = 1.645), ou o texto muda para "8 torres médias".
