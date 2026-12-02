#!/usr/bin/env python3
"""Cria uma issue no GitHub para cada item de docs/PENDENCIAS.md.

Uso (na raiz do repositório, com o `gh` logado):
    python3 tools/criar_issues.py            # mostra o que seria criado
    python3 tools/criar_issues.py --criar    # cria de verdade

Issues com o mesmo título já existentes são puladas.
"""
import json
import re
import subprocess
import sys
from pathlib import Path

ARQUIVO = Path(__file__).resolve().parent.parent / "docs" / "PENDENCIAS.md"

CORES = {
    "decisão": "1d76db",
    "contradição": "d93f0b",
    "bloqueia-etapa-3": "b60205",
}


def ler_itens():
    texto = ARQUIVO.read_text(encoding="utf-8")
    itens = []
    for bloco in re.split(r"^### ", texto, flags=re.M)[1:]:
        bloco = bloco.split("\n---")[0].split("\n## ")[0]
        titulo, _, resto = bloco.partition("\n")
        etiquetas = []
        corpo = []
        for linha in resto.strip().splitlines():
            if linha.startswith("Etiquetas:"):
                etiquetas = [e.strip() for e in linha.split(":", 1)[1].split(",")]
            else:
                corpo.append(linha)
        corpo_txt = "\n".join(corpo).strip() or "_Sem detalhes ainda._"
        corpo_txt += "\n\n---\nOrigem: `docs/PENDENCIAS.md`"
        itens.append({"titulo": titulo.strip(), "etiquetas": etiquetas, "corpo": corpo_txt})
    return itens


def gh(*args):
    return subprocess.run(["gh", *args], check=True, capture_output=True, text=True).stdout


def main():
    criar = "--criar" in sys.argv
    itens = ler_itens()
    if not criar:
        for i in itens:
            print(f"- {i['titulo']}  [{', '.join(i['etiquetas'])}]")
        print(f"\n{len(itens)} issues. Rode com --criar para criar no GitHub.")
        return

    existentes = {i["title"] for i in json.loads(gh("issue", "list", "--state", "all", "--limit", "500", "--json", "title"))}
    etiquetas = sorted({e for i in itens for e in i["etiquetas"]})
    for e in etiquetas:
        subprocess.run(["gh", "label", "create", e, "--force", "--color", CORES.get(e, "c5def5")],
                       capture_output=True)
    for i in itens:
        if i["titulo"] in existentes:
            print(f"já existe: {i['titulo']}")
            continue
        args = ["issue", "create", "--title", i["titulo"], "--body", i["corpo"]]
        for e in i["etiquetas"]:
            args += ["--label", e]
        print(gh(*args).strip())


if __name__ == "__main__":
    main()
