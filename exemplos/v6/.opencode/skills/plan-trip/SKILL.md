---
name: plan-trip
description: >
  Planeja viagens corporativas de {origem} para {destino}, incluindo voo, hotel,
  itinerário, reunião, política, moeda, orçamento e pendências.
  Use esta skill para solicitações de viagem corporativa, roteiro ou orçamento.
  Não use para turismo pessoal ou dúvidas gerais sobre cidades.
---

# Planejamento de viagem

## Fluxo

1. Leia a referência necessária em `references/policy.md`.
2. Calcule o calendário com `scripts/validate_dates.py`.
3. Calcule o orçamento em reais com `scripts/calculate_trip.py`.
4. Converta valores com `scripts/convert_currency.py`.
5. Compare opções e aplique os limites da política.
6. Use o formato abaixo.

## Scripts

- `validate_dates.py`: fusos horários e conflito de datas.
- `calculate_trip.py`: hotel e total da viagem.
- `convert_currency.py`: conversão explícita entre moedas.

Não recompute um cálculo determinístico manualmente quando o script estiver disponível.
Não arredonde o resultado antes de apresentar o detalhamento.

## Formato

Use: Resumo, Itinerário, Custos, Opções descartadas, Pendências e Premissas.
