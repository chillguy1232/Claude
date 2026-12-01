#!/usr/bin/env python3
"""Lista leads que precisam de follow-up (contatados há 3+ dias sem resposta).

Uso: python3 scripts/followups.py [dias]
"""
import csv
import datetime
import pathlib
import sys

LEADS = pathlib.Path(__file__).resolve().parent.parent / "data" / "leads.csv"
dias = int(sys.argv[1]) if len(sys.argv) > 1 else 3
hoje = datetime.date.today()

with LEADS.open(newline="", encoding="utf-8") as f:
    for l in csv.DictReader(f):
        if l["status"] != "contatado" or not l["ultimo_contato"]:
            continue
        espera = (hoje - datetime.date.fromisoformat(l["ultimo_contato"])).days
        if espera >= dias:
            print(f"[{espera}d] {l['nome']} - {l['canal']}: {l['contato']}")
