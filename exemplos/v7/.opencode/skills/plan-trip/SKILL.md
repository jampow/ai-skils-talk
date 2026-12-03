---
name: plan-trip
description: >
  Planeja viagens corporativas completas de {origem} para {destino} com itinerário,
  voo, hotel, custos, fusos horários, política, moedas e pendências.
  Use para solicitações de viagem, roteiro ou orçamento corporativo.
  Não use para turismo pessoal, clima ou dúvidas gerais sem compromisso corporativo.
---

# Planejamento de viagem corporativa

## Objetivo

Produzir uma recomendação verificável de viagem e registrar tudo que não puder ser confirmado.

## Fluxo

1. Classifique a solicitação entre voo, hotel, itinerário, orçamento ou viagem completa.
2. Leia apenas `references/policy.md` para aplicação da política.
3. Leia `references/providers.md` apenas ao comparar fornecedores.
4. Classifique o cenário como viável, excedido ou incompleto.
5. Execute `scripts/validate_dates.py` para datas e fusos.
6. Execute `scripts/calculate_trip.py` para o orçamento.
7. Execute `scripts/convert_currency.py` para moedas.
8. Compare opções e aplique critérios de descarte.
9. Gere o relatório com o formato abaixo.

## Scripts

Use scripts para operações determinísticas. Não reproduza manualmente cálculos disponíveis em script.

- `validate_dates.py`: datas e calendário.
- `calculate_trip.py`: cálculo de viagem.
- `convert_currency.py`: conversão monetária.

## Critério de conclusão

Finalize somente quando:

- Origem, destino e reunião estiverem claros.
- Datas estiverem compatíveis com o fuso local.
- Custos tiverem sido calculados por script.
- A taxa de câmbio estiver registrada.
- Limites da política tiverem sido aplicados.
- Opções descartadas tiverem justificativa.
- Premissas estiverem separadas de fatos confirmados.

## Formato

Use: Resumo, Itinerário, Custos, Opções descartadas, Pendências e Premissas.
