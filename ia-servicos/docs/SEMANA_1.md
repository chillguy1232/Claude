# Semana 1: do zero ao primeiro contacto (Portugal)

Meta realista da semana: **ter a demo pronta, a atividade em ordem e 30–50 contactos feitos**. Receber dinheiro na semana 1 é possível, mas não garantido.

## Dia 1: Base legal e escolha
- [ ] Escolher **cidade** e **nicho** (recomendado: cabeleireiros/estética).
- [ ] Falar com um contabilista sobre abrir **atividade nas Finanças** (recibos verdes ou empresa), IVA e o regime simplificado. Sem isto não podes faturar.
- [ ] Decidir nome profissional e criar e-mail dedicado (não uses o pessoal).

## Dia 2: Demo
- [ ] Criar o bot de demo com `templates/exemplo_salao.md` (ver `scripts/demo_bot.py` para testar no terminal).
- [ ] Gravar um vídeo de ecrã de 2 min: cliente pergunta preços, horário e marca um corte.
- [ ] Criar uma página simples ou PDF de 1 página com a oferta (podes pedir-me).

## Dia 3: Lista de prospeção
- [ ] Recolher 50 negócios da cidade (Google Maps/Instagram): nome, canal, uma observação concreta. Regista em `data/leads.csv`.
- [ ] Priorizar quem anuncia "marque por mensagem" e não responde fora de horas.

## Dias 4–5: Contactos
- [ ] Enviar 10–20 mensagens/dia com `templates/sequencia_contacto.md` (personaliza a 1.ª linha).
- [ ] Atualizar `status` e `ultimo_contato` no CSV; correr `python3 scripts/followups.py`.

## Dia 6: Follow-ups e conversas
- [ ] Enviar lembretes (dia 3 da sequência) e responder a quem interessar. Usa `templates/objecoes.md`.

## Dia 7: Revisão
- [ ] Quantos contactos? Quantas respostas? Quantas demos? Muda a mensagem ou o nicho se for 0 respostas em 40+ contactos.

## Primeiro cliente: checklist
1. Proposta (`gerar_mensagens.py proposta`), 2. contrato revisto por jurista, 3. recolher informação por escrito do dono, 4. configurar WhatsApp Business (o cliente tem de ser o titular da conta), 5. testar com a equipa, 6. 15 dias de acompanhamento próximo.

## Honestidade
Não sei quantas respostas vais ter; salões pequenos recebem muitas abordagens e a taxa de resposta pode ser baixa. Mede e ajusta.
