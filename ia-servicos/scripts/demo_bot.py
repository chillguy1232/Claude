#!/usr/bin/env python3
"""Bot de demonstração no terminal, usando um prompt de templates/.

Requer: pip install anthropic  e a variável ANTHROPIC_API_KEY definida.
Uso: python3 scripts/demo_bot.py [templates/exemplo_salao.md]

Serve para testar e gravar demos. Em produção, o cliente final fala com o bot
pelo WhatsApp Business API (ver docs/SEMANA_1.md), não por este script.
"""
import pathlib
import sys

try:
    import anthropic
except ImportError:
    sys.exit("Instala primeiro: pip install anthropic")

RAIZ = pathlib.Path(__file__).resolve().parent.parent
caminho = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else RAIZ / "templates" / "exemplo_salao.md"
sistema = caminho.read_text(encoding="utf-8")

cliente = anthropic.Anthropic()  # lê ANTHROPIC_API_KEY
historico = []
print("Demo iniciada. Escreve como se fosses o cliente. Ctrl+C para sair.\n")

while True:
    try:
        texto = input("Cliente: ").strip()
    except (KeyboardInterrupt, EOFError):
        print()
        break
    if not texto:
        continue
    historico.append({"role": "user", "content": texto})
    resposta = cliente.messages.create(
        model="claude-haiku-5-5",
        max_tokens=300,
        system=sistema,
        messages=historico,
    )
    resposta_txt = resposta.content[0].text
    historico.append({"role": "assistant", "content": resposta_txt})
    print(f"Assistente: {resposta_txt}\n")
