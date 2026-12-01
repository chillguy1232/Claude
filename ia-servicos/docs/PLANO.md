# Plano: Serviços de IA para pequenos negócios (Portugal)

> Mercado: Portugal. Escolha de nicho e regras locais em `docs/NICHOS_PT.md`. Os preços abaixo em R$ são de uma versão anterior; **usa a tabela em euros de NICHOS_PT.md**.

## Oferta principal (começar só com esta)
**Atendente de WhatsApp com IA** para negócios locais: clínicas, salões, restaurantes, oficinas, imobiliárias, escolas.

Ele faz:
- Responde dúvidas frequentes (preço, horário, endereço) 24h
- Captura leads (nome, telefone, interesse)
- Agenda horários e avisa o dono

### Modelo de preço (referência de mercado, ajuste com testes)
| Item | Faixa sugerida (R$) |
|---|---|
| Setup (configuração única) | 600 – 1.500 |
| Mensalidade (manutenção + ajustes) | 200 – 600 |
| Custo de API/plataforma | repassado ao cliente ou embutido |

Evidências da pesquisa: listagens de 2026 usam modelo "setup + mensalidade"; o mercado de bots de WhatsApp genéricos é saturado, então **o diferencial deve ser nicho (um tipo de negócio) + suporte contínuo**, não preço.

## Os 3 passos para o 1º cliente
1. **Escolher UM nicho** (ex.: clínicas odontológicas da sua cidade).
2. **Criar uma demo** do bot para esse nicho (use `templates/prompt_atendente.md`).
3. **Prospectar 20 negócios/dia** com `scripts/gerar_mensagens.py` e registrar em `data/leads.csv`.

Meta realista de início: 100 contatos → 5–10 respostas → 1–3 clientes. Sem resultados em 2 semanas, mude o nicho ou a mensagem.

## O que dá para automatizar (e o que não)
| Etapa | Automático? |
|---|---|
| Gerar mensagens e propostas personalizadas | Sim (scripts deste kit) |
| Controle de leads e follow-ups | Sim (`scripts/followups.py`) |
| Atendimento do cliente final | Sim (o próprio bot) |
| Fechar venda, receber pagamento, aceitar termos | **Não**: precisa ser você |
| Criar contas (WhatsApp Business API, pagamento) | **Não**: exige sua identidade |

## Regras para não ter problema
- Mensagem a frio no WhatsApp pode levar a banimento: personalize, envie em volume baixo, ofereça sair da lista. Prefira e-mail, Instagram e indicação.
- Cumpra a LGPD: o bot deve avisar que é automatizado e não coletar dados além do necessário.
- Nunca prometa resultado financeiro garantido.
