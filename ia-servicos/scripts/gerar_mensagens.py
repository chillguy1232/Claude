#!/usr/bin/env python3
"""Gera mensagens de primeiro contato e propostas a partir de data/leads.csv.

Uso:
  python3 scripts/gerar_mensagens.py contato   # mensagens de 1º contato (status=novo)
  python3 scripts/gerar_mensagens.py proposta NOME_DO_NEGOCIO --setup 900 --mensal 350

Não envia nada: apenas escreve arquivos em data/saida/ para você revisar e enviar.
"""
import argparse
import csv
import datetime
import pathlib

RAIZ = pathlib.Path(__file__).resolve().parent.parent
LEADS = RAIZ / "data" / "leads.csv"
SAIDA = RAIZ / "data" / "saida"
CAMPOS = ["nome", "nicho", "cidade", "contato", "canal", "status", "ultimo_contato", "notas"]

MENSAGEM = (
    "Olá, boa tarde! Encontrei {nome} em {cidade} e fiquei com uma dúvida: "
    "quando alguém envia mensagem no WhatsApp fora do horário, conseguem responder logo?\n\n"
    "Crio assistentes de IA para {nicho} que respondem a dúvidas e tratam de marcações 24h. "
    "Posso mostrar-lhe uma demonstração de 2 minutos, sem compromisso?\n\n"
    "Se não fizer sentido, basta dizer e não volto a contactar."
)


def ler_leads():
    if not LEADS.exists():
        return []
    with LEADS.open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def contato():
    SAIDA.mkdir(parents=True, exist_ok=True)
    novos = [l for l in ler_leads() if l["status"] == "novo"]
    arq = SAIDA / f"contatos_{datetime.date.today()}.md"
    with arq.open("w", encoding="utf-8") as f:
        for l in novos:
            f.write(f"## {l['nome']} ({l['canal']}: {l['contato']})\n\n")
            f.write(MENSAGEM.format(**l) + "\n\n---\n\n")
    print(f"{len(novos)} mensagens em {arq}")


def proposta(nome, setup, mensal, prazo, custos):
    SAIDA.mkdir(parents=True, exist_ok=True)
    txt = (RAIZ / "templates" / "proposta.md").read_text(encoding="utf-8")
    valores = {
        "cliente": nome,
        "data": datetime.date.today().strftime("%d/%m/%Y"),
        "setup": setup,
        "mensal": mensal,
        "prazo": prazo,
        "custos_api": custos,
    }
    for k, v in valores.items():
        txt = txt.replace("{{" + k + "}}", str(v))
    arq = SAIDA / f"proposta_{nome.replace(' ', '_')}.md"
    arq.write_text(txt, encoding="utf-8")
    print(f"Proposta em {arq}")


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    sub = p.add_subparsers(dest="cmd", required=True)
    sub.add_parser("contato")
    pp = sub.add_parser("proposta")
    pp.add_argument("nome")
    pp.add_argument("--setup", default="600")
    pp.add_argument("--mensal", default="120")
    pp.add_argument("--prazo", default="5")
    pp.add_argument("--custos", default="incluídos na mensalidade")
    a = p.parse_args()
    if a.cmd == "contato":
        contato()
    else:
        proposta(a.nome, a.setup, a.mensal, a.prazo, a.custos)
