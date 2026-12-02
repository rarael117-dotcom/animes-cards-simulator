# Como levar o código para o Roblox Studio (Rojo)

O código fica no GitHub, em arquivos `.luau`. O **Rojo** copia esses arquivos para dentro do Studio
e mantém tudo sincronizado: mudou o arquivo, o Studio atualiza sozinho.

Você faz a instalação **uma vez só** (passos 1 a 4). Depois, no dia a dia, só os passos 5 e 6.

---

## 1. Baixar o projeto para o computador

Use o **GitHub Desktop** (https://desktop.github.com):

1. Abra o GitHub Desktop e entre na sua conta.
2. **File → Clone repository** → escolha `rarael117-dotcom/animes-cards-simulator` → **Clone**.
3. Anote a pasta onde ele salvou (ex.: `C:\Users\VOCÊ\Documents\GitHub\animes-cards-simulator`).

> Não use "Download ZIP": com o GitHub Desktop você recebe as atualizações com um clique (botão **Fetch origin → Pull**).

## 2. Instalar o Rokit (instalador de ferramentas)

1. Entre em https://github.com/rojo-rbx/rokit/releases e baixe o arquivo que termina em `windows-x86_64.zip`.
2. Extraia o zip. Vai aparecer um `rokit.exe`.
3. Na pasta onde está o `rokit.exe`, clique na barra de endereço, digite `powershell` e aperte Enter.
4. Rode:

```powershell
.\rokit.exe self-install
```

5. **Feche** essa janela do PowerShell.

## 3. Instalar o Rojo e as outras ferramentas do projeto

1. Abra a pasta do projeto (a do passo 1). Na barra de endereço, digite `powershell` e aperte Enter.
2. Rode e responda `y` (sim) se ele perguntar se confia nas ferramentas:

```powershell
rokit install
```

3. Confira se deu certo (deve mostrar `Rojo 7.4.4`):

```powershell
rojo --version
```

## 4. Instalar o plugin do Rojo no Studio

1. Com o Studio **fechado**, rode na pasta do projeto:

```powershell
rojo plugin install
```

2. Abra o Studio. Na aba **Plugins** deve aparecer o botão **Rojo**.

---

## 5. Todo dia: ligar a sincronização

1. Na pasta do projeto, abra o PowerShell e rode (e **deixe a janela aberta**):

```powershell
rojo serve
```

2. No Studio, abra o seu lugar (ou crie um **Baseplate** novo).
3. Aba **Plugins → Rojo → Connect**.

Pronto: as pastas aparecem no Explorer:

| Onde no Studio | Pasta no projeto |
|---|---|
| `ReplicatedStorage > Shared > Config` | `src/shared/Config` (os 6 arquivos de dados) |
| `ServerScriptService > Server` | `src/server` |
| `StarterPlayer > StarterPlayerScripts > Client` | `src/client` |

## 6. Testar

Aperte **Play** e abra a janela **Output** (aba **View → Output**). Deve aparecer:

```
[Animes Cards] Configs OK: 72 cartas, 15 elementos, 6 mapas. Mapa 1: lendária 0,33%, mítica 0,02%, secreta 0,001%
[Animes Cards] Cliente carregado para SeuNome
```

Se aparecer `problema(s) nas configs` em amarelo, copie as linhas e mande para o Claude.

---

## Regras importantes

- **Edite o código nos arquivos, não no Studio.** O Rojo só copia dos arquivos para o Studio.
  O que você mudar num script sincronizado dentro do Studio é apagado na próxima sincronização.
- **Mapas, modelos e cenário** (coisas visuais) você faz normalmente no Studio. Salve o lugar com **File → Save**.
- **Quando o Claude mandar código novo:** no GitHub Desktop, clique em **Fetch origin** e depois **Pull**.
  Se o `rojo serve` estiver rodando, o Studio atualiza sozinho.

## Deu problema?

| Problema | O que fazer |
|---|---|
| `rokit` ou `rojo` "não é reconhecido" | Feche e abra o PowerShell de novo. Se continuar, refaça o passo 2. |
| Botão Rojo não aparece no Studio | Feche o Studio, rode `rojo plugin install` de novo e abra o Studio. |
| Connect dá erro | Confira se a janela com `rojo serve` ainda está aberta. |
| Aviso de versão diferente entre plugin e Rojo | Rode `rojo plugin install` de novo com o Studio fechado. |
