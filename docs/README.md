# Animes Cards Simulator — tudo o que temos no projeto

Jogo do Roblox (grátis) estilo Pet Simulator, para PC, celular e console.
Consolidado em 02/12/2026 a partir dos 20 documentos do projeto.
Legenda: ✅ aprovado · 🟡 proposta · ❓ pendente · ⚠️ contradição entre documentos

---

## 1. Visão geral e loop

1. O jogador derrota inimigos parados no mapa (moedas ou NPCs com a cara do anime) e coleta as moedinhas que caem no chão.
2. Com a moeda, abre pacotes no hub (1 carta por pacote, sorteada na roleta).
3. As cartas viram seguidores (até 3, versão mini) que aumentam o DPS no mapa, e formam o time da torre.
4. Paga moeda para liberar o próximo mapa.
5. Na torre (caverna), ganha fragmentos, tokens, equipamentos e boosts para fortalecer as cartas.

Sem roubo de ovo e sem boss de mapa.

## 2. Mapas e mundo

| # | Mapa | Moeda por inimigo 🟡 | Pacote 🟡 | Liberar 🟡 |
|---|---|---|---|---|
| 1 | One Piece | 10 | 100 | já liberado |
| 2 | Naruto | 25 | 250 | 1.000 |
| 3 | Chainsaw Man | 60 | 625 | 3.000 |
| 4 | Jujutsu Kaisen | 150 | 1.560 | 9.000 |
| 5 | Hunter x Hunter | 375 | 3.900 | 27.000 |
| 6 | Black Clover | 940 | 9.750 | 81.000 |

- Moeda e pacote crescem ×2,5 por mapa; liberação ×3.
- Mundo em linha reta: hub no início → mapa 1 → … → mapa 6. Cada mapa tem barreira de saída paga. ✅
- Portal de auxílio (grátis) no hub e em cada mapa liberado, levando só a mapas liberados. ✅ (❓ confirmar que continua grátis para quem não tem a Game Pass de Teleporte)
- Inimigo reaparece em 2 s. ✅ Vida dos inimigos ×2,5 por mapa. 🟡
- Inimigos compartilhados no servidor: todos que deram dano recebem a moeda. ✅

## 3. Combate no mapa e DPS

- DPS do seguidor = ATK × (velocidade ÷ 100). ✅
- DPS do jogador = soma dos seguidores ativos. 🟡
- Botão de clique = 10% do DPS por clique, limite de ~10 cliques/s no servidor. 🟡
- Elemento não conta no mapa, só na torre. 🟡
- Meta de calibração: 2 a 4 s por inimigo no mapa 1 com 3 seguidores. 🟡
- Ataque especial no mapa: dispara sozinho e dá só dano extra (maior quanto mais demora a carregar). ✅

## 4. Cartas

- Raridades: comum, incomum, rara, épica, lendária, mítica, secreta.
- 12 personagens por mapa: 3 comuns, 2 incomuns, 2 raras, 2 épicas, 1 lendária, 1 mítica, 1 secreta (72 no total).
- Comuns e incomuns têm 1 elemento; raras ou acima podem ter 2.
- Shiny: 1 em 100, skin diferente e mais dano (❓ quanto de dano).
- Nota (C a S+) aleatória na roleta: C 60%, B 25%, A 10%, S 4%, S+ 1%. 🟡
- Nível da carta 1 a 10, sobe com uso (❓ XP necessário).
- Força por ilha: +10% do valor base da ilha 1 por ilha, linear (ilha 6 = +50%). ✅ (testar; alternativa 5%)
- Venda 🟡: comum 10, incomum 25, rara 60, épica 150, lendária 500, mítica 1.500, secreta 5.000. Shiny ×5.
- Passivas (rolagem com tokens) 🟡: crítico, vida, velocidade de ataque, alcance, moeda extra, cura ao derrotar, dano contra elemento da torre, redução de dano, área, dano no 1º ataque.
- Equipamentos 🟡: 3 slots (arma, armadura, acessório), raridade de comum a secreta.
- Duplas e trios ganham buff juntos (❓ lista e valores; primeira dupla: Sakura e Sasuke).
- Mesmo elemento no time: +10%. ✅

## 5. Personagens (todos aprovados)

**Mapa 1 — One Piece**
- Comum: Usopp (Planta), Chopper (Comum), Franky (Raio)
- Incomum: Sanji (Fogo), Brook (Espírito)
- Rara: Nico Robin (Planta), Jinbe (Água)
- Épica: Zoro (Lutador + Aço), Boa Hancock (Magia)
- Lendária: Law (Magia) · Mítica: Luffy (Fogo + Espírito) · Secreta: Shanks (Dark + Vento)

**Mapa 2 — Naruto**
- Comum: Konohamaru (Comum), Kiba (Vento), Rock Lee (Lutador)
- Incomum: Shikamaru (Dark), Hinata (Vento)
- Rara: Gaara (Terra), Kakashi (Raio)
- Épica: Sakura (Lutador), Sasuke (Raio)
- Lendária: Minato (Raio + Magia) · Mítica: Naruto (Vento + Fogo) · Secreta: Madara (Fogo + Terra)

**Mapa 3 — Chainsaw Man**
- Comum: Kobeni (Comum), Katana Man (Aço), Yoru (Dark)
- Incomum: Quanxi (Lutador), Himeno (Fogo)
- Rara: Aki (Raio), Power (Veneno + Dark)
- Épica: Kishibe (Espírito), Reze (Fogo + Raio)
- Lendária: Denji (Aço + Espírito) · Mítica: Pochita (Dark + Fogo) · Secreta: Makima (Aço + Dark)

**Mapa 4 — Jujutsu Kaisen**
- Comum: Panda (Comum), Maki (Lutador), Mei Mei (Espírito)
- Incomum: Nanami (Aço), Choso (Veneno)
- Rara: Megumi (Espírito), Nobara (Terra)
- Épica: Yuji (Raio + Lutador), Toge (Vento)
- Lendária: Gojo (Magia + Luz) · Mítica: Mahoraga (Espírito + Dark) · Secreta: Sukuna (Fogo + Terra)

**Mapa 5 — Hunter x Hunter**
- Comum: Leorio (Comum), Uvogin (Lutador), Kite (Aço)
- Incomum: Feitan (Terra), Illumi (Dark)
- Rara: Killua (Raio), Gon (Lutador)
- Épica: Hisoka (Magia), Netero (Lutador + Luz)
- Lendária: Ging (Espírito + Lutador) · Mítica: Chrollo (Espírito + Magia) · Secreta: Meruem (Planta + Lutador)

**Mapa 6 — Black Clover**
- Comum: Charmy (Comum), Gordon (Aço), Finral (Lutador)
- Incomum: Gauche (Gelo), Lolo (Magia)
- Rara: Julius (Luz), Mereoleona (Fogo)
- Épica: Noelle (Água + Luz), Yami (Dark + Lutador)
- Lendária: Asta (Dark + Magia) · Mítica: Yuno (Vento + Luz) · Secreta: Lucius (Espírito + Luz)

Buff de +10% de vida (só com elemento único) ✅: todos os "só Comum" (Chopper, Konohamaru, Kobeni, Panda, Leorio, Charmy) e os candidatos fracos (Usopp, Rock Lee, Maki, Uvogin, Finral, Choso, Quanxi, Nico Robin, Julius, Gon, Sakura).

## 6. Elementos (15) ✅

Fogo, Água, Planta, Raio, Terra, Gelo, Aço, Dark, Lutador, Comum, Vento, Espírito, Veneno, Luz, Magia. (Fada, Sangue, Som e Maldição saíram.)

- Um ataque por elemento. Dano = 1 + 0,3 × efeito (+30% superefetivo, −30% desvantagem).
- Defesa usa só o elemento principal (o primeiro).
- Regra de mítico e secreto: "Recebe" ≤ "Dá superefetivo".

| Elemento | Forte contra | Fraco contra |
|---|---|---|
| Fogo | Planta, Gelo, Aço | Água, Terra |
| Água | Fogo, Terra, Veneno | Planta, Raio, Luz |
| Planta | Água, Terra, Luz | Fogo, Gelo, Vento, Veneno |
| Raio | Água, Gelo, Lutador | Terra, Luz, Magia |
| Terra | Fogo, Raio, Vento | Água, Planta, Espírito |
| Gelo | Planta, Vento, Luz | Fogo, Raio, Aço |
| Aço | Gelo, Veneno, Magia | Fogo, Lutador |
| Dark | Espírito, Magia, Comum | Lutador, Luz |
| Lutador | Comum, Dark, Aço | Raio, Vento, Espírito, Magia |
| Comum | Espírito, Veneno, Luz | Dark, Lutador, Magia |
| Vento | Planta, Lutador, Veneno | Terra, Gelo |
| Espírito | Lutador, Luz, Terra | Dark, Comum, Veneno |
| Veneno | Planta, Espírito, Magia | Água, Aço, Comum, Vento |
| Luz | Dark, Água, Raio | Planta, Gelo, Comum, Espírito |
| Magia | Lutador, Raio, Comum | Aço, Dark, Veneno |

Equilíbrio: saldo +1 em Fogo, Aço, Dark e Vento; −1 em Planta, Lutador, Veneno e Luz.

Avisos na tela 🟡: "Super efetivo!" (verde), "Pouco efetivo…" (cinza), "Resistente!" (azul, só secreto). Na carta: "Forte contra / Fraco contra".

## 7. Torre (caverna)

- Portais: fácil → médio → difícil → ultra difícil (precisa zerar a anterior). 50 andares, até 6 inimigos por andar, mini boss a cada ~10, boss no 50.
- Multiplicador de dificuldade 🟡: ×1, ×2, ×4, ×8 (vida e recompensas).
- Time: 3 principais + 3 no banco. Tela de informações antes de entrar.
- Derrota: recomeça do andar 1, mas mantém o que já pegou (recompensa salva a cada andar). ✅
- Combate por turnos ✅: ordem por velocidade (empate = sorteio); até 3 ataques por turno; derrotar inimigo dá 1 turno extra (máx. 1 por rodada, 4 turnos); modo automático (maior dano; empate → inimigo com menos vida) ou manual (escolhe alvo, depois ataque), trocável no meio.
- Ataque especial ✅: um por personagem, carrega após N ataques, usa o elemento principal. Tipos: área, alvo único, imobilizar (perde 1 ação). ❓ lista por personagem.
- Recompensas de bosses: tokens, equipamentos, boosts, Fragmentos de Poder, 5% de carta rara (só da média para cima).
- Poções: 20% por andar, **só na ultra difícil** (~10 por torre). ✅

## 8. Forja de Poder / máquina de upgrade 🟡

Gasta só Fragmentos de Poder (não usa moeda). Custos × multiplicador do mapa mais alto liberado (×1,25 por ilha: 1,00 / 1,25 / 1,56 / 1,95 / 2,44 / 3,05).

- Fragmentos por torre completa (mapa 1): média 225, difícil 280, ultra 340. Mini boss 25, boss 100, minion 1 (1%). Torre fácil não dá fragmento.
- Subir raridade (mapa 1): 10 → 20 → 60 → 150 → 400 → 1.000 (total 1.640). Cada subida +10% dano e vida. = 8 torres médias, 6 difíceis ou 5 ultra (igual em todas as ilhas).
- Subir nota: C→B 30, B→A 90, A→S 270, S→S+ 800.
- Ponto de status: 5, 8, 11, 17, 25… (×1,5).
- Teto: comum subido chega no máximo a 80% do mítico do mesmo mapa. ❓ nota entra no teto?
- Buffs de roleta: mítico +15% dano; secreto +20% dano + resistência (vantagem contra ele vira neutra). Só para cartas tiradas na roleta.

## 9. Chances da roleta

Versão mais recente (decisão do usuário, doc de boosts): lendária, mítica e secreta caem 10% do valor base por ilha, em juros simples. Épica não cai. A diferença vai para a comum.

| Ilha | Lendária | Mítica | Secreta |
|---|---|---|---|
| 1 | 1 em 300 | 1 em 5.000 | 1 em 100.000 |
| 2 | 1 em 330 | 1 em 5.500 | 1 em 110.000 |
| 3 | 1 em 360 | 1 em 6.000 | 1 em 120.000 |
| 4 | 1 em 390 | 1 em 6.500 | 1 em 130.000 |
| 5 | 1 em 420 | 1 em 7.000 | 1 em 140.000 |
| 6 | 1 em 450 | 1 em 7.500 | 1 em 150.000 |

Mapa 1 por raridade: comum 61,15%, incomum 25%, rara 9%, épica 4,5%, lendária 0,33%, mítica 0,02%, secreta 0,001%.
Exibição para o jogador: acima de 1% arredonda para inteiro; abaixo, 2 casas significativas.

## 10. Boosts, sorte e poções

- Mochila: +20 espaços por boost, até 6 (200 → 320 cartas).
- Drop: +10% de fragmentos por boost, até 3.
- Sorte: +5% em épica/lendária/mítica/secreta por boost, até 6 (um por ilha).
- Fontes: torre, missões, nível, recompensa diária (❓ quais entregam o quê e com que chance).
- Poções ✅: 4 tipos (moeda, sorte, dano, drop; 25% cada); pequena 5 min (60%), média 15 min (30%), grande 30 min (10%); mesmo efeito em todos os tamanhos; pilha até 99; usar com uma ativa soma o tempo; tipos diferentes ao mesmo tempo; timer só corre online. ❓ efeito em % de cada tipo.

## 11. Monetização

Game Passes:
| Game Pass | Efeito | Status |
|---|---|---|
| Inventário | Aumenta a bag | ✅ (❓ quanto) |
| Teleporte | Menu de teleporte de qualquer lugar | 🟡 |
| Clique automático | Clique automático, só no mapa | 🟡 |
| Roleta múltipla | Várias cartas de uma vez (também por missões) | 🟡 |
| Sorte | +20% / ×1,2 | ✅ |
| Sorte Dourada | +50% / ×1,5 | ✅ |

❓ Nenhum preço em Robux definido (passes, boosts, poções).

## 12. Progressão e retenção

- Nível do jogador por XP de missões; recompensa pequena por nível; nível 10 libera troca. 🟡 (❓ curva de XP e quantos níveis)
- Missões 🟡: coleta, derrota, torre, progresso de mapa; parte diária.
- Recompensa diária: 7 dias, 7º melhor. ❓ valores.
- Troca ✅ (entra depois do lançamento): nível 10, mesma raridade, sem trancadas, 5 por dia, aviso único, confirmação dupla, nunca envolve Robux.

## 13. Tutorial 🟡

Começa com 100 moedas, escolhe 1 de 3 comuns do mapa 1 de presente, 3 seguidores. 13 etapas (~5 min): boas-vindas → carta de presente → 1º inimigo → coleta → seguidores → clique → 1º pacote → revelação → inventário (trancar/equipar) → torre fácil → combate guiado → saída → objetivo: liberar o mapa 2 (1.000). Pode pular; "Refazer tutorial" em Configurações; texto muda por plataforma.

## 14. Telas 🟡

Início, Configurações, Recompensa diária, Carta de presente, HUD do mapa, Hub (roletas), Revelação da carta, Inventário, Detalhe da carta, Forja de Poder, Seleção de time, Caverna, Combate da torre, Resultado da torre, Liberar mapa, Menu de teleporte, Loja, Tabela de elementos, Tutorial. Apoio: Progresso, Missões, Boosts, Confirmação de compra.
❓ Progresso no menu ou em Configurações; minimapa ou barra; layout de celular/console.

## 15. Plano de desenvolvimento ✅

Lançamento com **3 mapas** (One Piece, Naruto, Chainsaw Man) e **torre fácil e média**, sem troca. Personagens primeiro como dados, com blocos coloridos.

1. Salvamento (ProfileStore, DataService)
2. Sistema de mapas (MapConfig, barreiras, portal, StreamingEnabled)
3. Loop do mapa 1 com blocos (CardConfig, RollService, inventário, seguidores, clique)
4. Teste e economia (Analytics, playtest de 3–5 pessoas)
5. Produção do mapa 1 (cenário + 12 personagens + shiny)
6. Produção dos mapas 2 e 3
7. Elementos e atributos (ElementConfig, CombatMath, CalcularStatus)
8. Torre fácil e média
9. Profundidade das cartas (nível, passivas, equipamentos, Forja, duplas)
10. Retenção (missões, nível, diária, poções, boosts)
11. Monetização
12. Telas finais e tutorial
13. Acabamento e lançamento
14. Atualizações: mapas 4, 5, 6 + torres difícil e ultra
15. Troca

Risco: nomes e visuais de anime podem levar denúncia de direitos autorais. Ter uma "versão inspirada" pronta como plano B.

---

## 16. ⚠️ Contradições entre os documentos (resolver antes de programar)

1. **Boosts e poções são vendidos com Robux?** `monetizacao.md` diz que Game Pass é a única venda e boosts não são comprados; `sistemas-basicos.md` diz que poção não é vendida por dinheiro real. Já `boosts-e-objetivos-da-torre.md`, `design-jogo.md` e o plano (Etapa 11) dizem que boosts e poções são vendidos com Robux. A tela de Loja segue a primeira versão.
2. **Sorte soma ou multiplica?** `monetizacao.md` multiplica (×1,30 × 1,2 × 1,5 = ×2,34). `boosts-e-objetivos-da-torre.md` soma (+30% +20% +50% = +100%, e a poção ×2). Os resultados são diferentes.
3. **Três versões das chances.** `design-jogo.md` e o doc de boosts usam lendária 1/300, mítica 1/5.000, secreta 1/100.000, queda de 10% em juros simples. `exibicao-chances.md` e `personagens-one-piece.md` ainda usam lendária 1%, mítica 0,1%, secreta 0,01%, com queda de 5–9% acumulada. Os docs dos mapas 4 a 6 usam outra queda (0,9 composto: 0,729 / 0,6561 / 0,59049). `exibicao-chances.md` também fala em "sorte comprada com moeda", que foi proibida.
4. **Tutorial x torre:** o jogador sai do tutorial com 2 cartas (presente + 1 pacote), mas a etapa 10 pede time de 3 + 3 no banco, e a calibração do DPS assume 3 seguidores.
5. **Poções no lançamento:** só caem na torre ultra difícil, que não entra no lançamento.

## 17. O que está faltando (por ordem de importância)

1. **Atributos dos personagens (ATK, vida, velocidade).** Os 72 personagens têm só elementos. Sem esses números não existe CardConfig, DPS, calibração de 2–4 s nem combate da torre. Trava a Etapa 3. Falta também a força dos inimigos do mapa e da torre por andar.
2. **Fim de jogo (endgame) / rebirth.** Com 3 mapas no lançamento, o jogador que libera o mapa 3 e zera a torre média não tem mais objetivo. Em simuladores, o rebirth (recomeçar com multiplicador permanente) é o que mais segura o jogador e vende Game Pass.
3. **Preços em Robux e produtos avulsos (Developer Products).** Nenhum preço definido. Game Pass se compra uma vez; quem gera receita recorrente são produtos que se compram várias vezes (poções, pacotes de sorte temporária).
4. **Social e crescimento:** placar (leaderboard), códigos promocionais (Discord/YouTube), eventos por tempo limitado, grupo do Roblox com bônus.
5. Pendências menores já listadas: duplas/trios, passivas e equipamentos finais, XP da carta e do jogador, missões, recompensa diária, dano do shiny, tamanho da Game Pass de Inventário, lista de ataques especiais.
