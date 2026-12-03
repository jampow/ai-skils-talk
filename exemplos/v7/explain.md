# Explicação — v7

## Árvore da skill

```text
.opencode/skills/
└── plan-trip/
    ├── SKILL.md
    ├── examples/
    │   └── output.md
    ├── references/
    │   ├── policy.md
    │   └── providers.md
    └── scripts/
        ├── calculate_trip.py
        ├── convert_currency.py
        └── validate_dates.py
```

## Melhorias em relação ao v6

- Adiciona `references/providers.md` e orienta consultá-lo somente ao comparar fornecedores.
- Expande o fluxo para classificar o pedido, avaliar se o cenário está viável, excedido ou incompleto e aplicar critérios de conclusão.
- Acrescenta `examples/output.md` como exemplo de formato esperado.
- Mantém os scripts de cálculo, conversão e validação de datas introduzidos no v6.

## Motivo dos updates e problemas resolvidos

O v6 automatizava operações determinísticas, mas não tinha uma referência de fornecedores nesta árvore nem um exemplo curto de saída esperado. O v7 reúne política, fornecedores, scripts e exemplo sob a skill e detalha melhor a sequência de decisão, ajudando a produzir relatórios mais completos e consistentes.

