# Histórico de decisões

Formato: data — decisão (seção do `docs/README.md`).

## 02/12/2026 — Estrutura do Rojo

- Projeto pronto para o Rojo: `default.project.json`, `rokit.toml` (Rojo 7.4.4, selene, StyLua, Lune).
- Script do servidor confere as configs ao dar Play e mostra o resultado no Output.
- StreamingEnabled ligado (plano, etapa 2).
- Guia de instalação em `docs/STUDIO.md`.

## 02/12/2026 — Ajustes após conferência

- Forja: o texto passa a dizer "8 torres médias, 6 difíceis ou 5 ultra"; a torre média continua dando 225 fragmentos. (§8, issue #23)
- Exibição das chances: continua arredondando acima de 1% (épica 4,5% aparece "5%"), mas só na tela; o sorteio usa o valor exato. (§9)

## 02/12/2026 — Configs como dados

- Criados os 6 arquivos de config em `src/shared/Config/`, conferidos contra o `docs/README.md`.
- Tabela de elementos: "fraco contra" é sempre o inverso de "forte contra"; só o "forte contra" é guardado.
- Na roleta, dentro da mesma raridade, todos os personagens têm a mesma chance (🟡, a confirmar).
- Encontrada conta que não fecha na Forja: 7 torres médias não pagam 1.640 fragmentos (issue #23).

## 02/12/2026 — Consolidação

- Os 20 documentos do projeto foram unidos em `docs/README.md`.
- Chances da roleta: lendária 1/300, mítica 1/5.000 e secreta 1/100.000 na ilha 1, caindo 10% do valor base por ilha em juros simples. A épica não cai e a diferença vai para a comum. (§9)
- Elementos fechados em 15. Fada, Sangue, Som e Maldição saíram. (§6)
- Lançamento com 3 mapas (One Piece, Naruto, Chainsaw Man) e torres fácil e média, sem troca. (§15)
- Poções caem só na torre ultra difícil, 20% por andar. (§7) — ver pendência C5.
