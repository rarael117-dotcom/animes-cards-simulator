# Relatório de economia

> Gerado por `tools/simulador_economia.py` a partir de `src/shared/Config/`. Não edite à mão.
> **Provisório:** 3,0 s por inimigo em todos os mapas, até a issue #6 definir os atributos.

## 1. Roleta: pacotes em média até a primeira carta de cada raridade

| Mapa | Épica | Lendária | Mítica | Secreta |
|---|---|---|---|---|
| 1. One Piece | 22 pacotes · 2.222 moedas · 11 min de farm | 300 pacotes · 30.000 moedas · 2,5 h de farm | 5.000 pacotes · 500.000 moedas · 42 h de farm | 100.000 pacotes · 10.000.000 moedas · 833 h de farm |
| 2. Naruto | 22 pacotes · 5.556 moedas · 11 min de farm | 330 pacotes · 82.500 moedas · 2,8 h de farm | 5.500 pacotes · 1.375.000 moedas · 46 h de farm | 110.000 pacotes · 27.500.000 moedas · 917 h de farm |
| 3. Chainsaw Man | 22 pacotes · 13.889 moedas · 12 min de farm | 360 pacotes · 225.000 moedas · 3,1 h de farm | 6.000 pacotes · 3.750.000 moedas · 52 h de farm | 120.000 pacotes · 75.000.000 moedas · 1.042 h de farm |
| 4. Jujutsu Kaisen | 22 pacotes · 34.667 moedas · 12 min de farm | 390 pacotes · 608.400 moedas · 3,4 h de farm | 6.500 pacotes · 10.140.000 moedas · 56 h de farm | 130.000 pacotes · 202.800.000 moedas · 1.127 h de farm |
| 5. Hunter x Hunter | 22 pacotes · 86.667 moedas · 12 min de farm | 420 pacotes · 1.638.000 moedas · 3,6 h de farm | 7.000 pacotes · 27.300.000 moedas · 61 h de farm | 140.000 pacotes · 546.000.000 moedas · 1.213 h de farm |
| 6. Black Clover | 22 pacotes · 216.667 moedas · 12 min de farm | 450 pacotes · 4.387.500 moedas · 3,9 h de farm | 7.500 pacotes · 73.125.000 moedas · 65 h de farm | 150.000 pacotes · 1.462.500.000 moedas · 1.297 h de farm |

Média: metade dos jogadores consegue antes disso, e alguns demoram bem mais.
O tempo de farm é provisório (3,0 s por inimigo, farmando no próprio mapa, sem boosts).

## 2. Completar a coleção de um mapa (os 12 personagens)

Simulado 2.000 vezes por mapa.

| Mapa | Sem a secreta (metade consegue até) | Com a secreta (metade consegue até) | Com a secreta (90% consegue até) |
|---|---|---|---|
| 1. One Piece | 3.577 pacotes | 71.048 pacotes | 228.956 pacotes |
| 2. Naruto | 3.957 pacotes | 76.440 pacotes | 241.625 pacotes |
| 3. Chainsaw Man | 4.224 pacotes | 80.751 pacotes | 275.521 pacotes |
| 4. Jujutsu Kaisen | 4.293 pacotes | 88.678 pacotes | 303.092 pacotes |
| 5. Hunter x Hunter | 5.020 pacotes | 95.214 pacotes | 314.128 pacotes |
| 6. Black Clover | 5.314 pacotes | 106.982 pacotes | 350.220 pacotes |

## 3. Quanto volta vendendo tudo que sai do pacote

| Mapa | Preço do pacote | Venda média por pacote | Volta |
|---|---|---|---|
| 1. One Piece | 100 | 26,5 | 26,5% |
| 2. Naruto | 250 | 26,4 | 10,5% |
| 3. Chainsaw Man | 625 | 26,2 | 4,2% |
| 4. Jujutsu Kaisen | 1.560 | 26,1 | 1,7% |
| 5. Hunter x Hunter | 3.900 | 26,0 | 0,7% |
| 6. Black Clover | 9.750 | 25,9 | 0,3% |

A venda tem o mesmo valor em todos os mapas, mas o pacote fica mais caro. A partir do mapa 2, vender quase não ajuda.

## 4. Tempo de farm (provisório)

Supondo 3,0 s por inimigo, sem clique, sem boosts e sem poções.

| Mapa | Moedas por minuto | 1 pacote | Liberar o próximo mapa |
|---|---|---|---|
| 1. One Piece | 200 | 30 s | 1.000 moedas = 5 min (acumulado 5 min) |
| 2. Naruto | 500 | 30 s | 3.000 moedas = 6 min (acumulado 11 min) |
| 3. Chainsaw Man | 1.200 | 31 s | 9.000 moedas = 8 min (acumulado 18 min) |
| 4. Jujutsu Kaisen | 3.000 | 31 s | 27.000 moedas = 9 min (acumulado 28 min) |
| 5. Hunter x Hunter | 7.500 | 31 s | 81.000 moedas = 11 min (acumulado 38 min) |
| 6. Black Clover | 18.800 | 31 s | — |

O tempo para liberar o próximo mapa conta só farm, sem gastar nada em pacotes.

## 5. Forja de Poder (mapa 1)

- Subir de comum até secreta: **1.640** fragmentos.
- Subir a nota de C até S+: **1.190** fragmentos.

| Torre | Fragmentos por torre | Torres para raridade completa | Torres para nota completa | Torres para as duas |
|---|---|---|---|---|
| Média | 225 | 8 | 6 | 13 |
| Difícil | 280 | 6 | 5 | 11 |
| Ultra | 340 | 5 | 4 | 9 |

Os custos são multiplicados pelo mapa mais alto liberado: 1,00 / 1,25 / 1,56 / 1,95 / 2,44 / 3,05.
