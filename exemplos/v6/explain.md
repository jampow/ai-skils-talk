# Explicação — v6

## Árvore da skill

```text
.opencode/skills/
└── plan-trip/
    ├── SKILL.md
    ├── references/
    │   └── policy.md
    └── scripts/
        ├── calculate_trip.py
        ├── convert_currency.py
        └── validate_dates.py
```

## Melhorias em relação ao v5

- Adiciona scripts executáveis para calcular custos, converter moedas com uma taxa fornecida e validar datas/fusos horários.
- O `SKILL.md` passa a apontar para esses arquivos e pede que cálculos determinísticos não sejam refeitos manualmente.

## Motivo dos updates e problemas resolvidos

No v5, os custos eram estimativas sem execução determinística. Os scripts do v6 tornam as operações repetíveis e reduzem erros de aritmética e de conversão, desde que os dados e a taxa sejam fornecidos corretamente. A existência dos arquivos também resolve as referências a scripts ausentes vistas nas etapas v3 e v4.

## Limitações desta etapa

- Os scripts calculam com os valores recebidos; não consultam preços, disponibilidade ou taxas atuais.
- Nesta árvore não há `references/providers.md`, presente no v5, então a lista demonstrativa de fornecedores não está disponível nesta versão.
