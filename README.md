# Animes Cards Simulator

Jogo do Roblox (grátis) estilo Pet Simulator, para PC, celular e console.
Derrote inimigos, colete moedas, abra pacotes de cartas de anime, monte seu time e suba a torre.

## Onde está cada coisa

| Pasta / arquivo | Conteúdo |
|---|---|
| [`docs/README.md`](docs/README.md) | Documento de design consolidado (fonte da verdade) |
| [`docs/PENDENCIAS.md`](docs/PENDENCIAS.md) | Tudo que falta decidir (❓) e as contradições (⚠️) |
| [`CHANGELOG.md`](CHANGELOG.md) | Histórico das decisões de design |
| `src/shared/Config/` | Dados do jogo em Luau: elementos, raridades, 72 personagens, mapas, chances da roleta, Forja |
| [`docs/ECONOMIA.md`](docs/ECONOMIA.md) | Relatório de economia gerado pelo simulador |
| `tools/` | `criar_issues.py` (issues a partir das pendências) e `simulador_economia.py` (gera o relatório de economia) |

## Legenda usada nos documentos

✅ aprovado · 🟡 proposta · ❓ pendente · ⚠️ contradição entre documentos

## Como decidir algo

1. Cada pendência vira uma issue no GitHub (etiqueta `decisão`).
2. A decisão é escrita na issue e a issue é fechada.
3. O `docs/README.md` é atualizado e a decisão entra no `CHANGELOG.md`.
