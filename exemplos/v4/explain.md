# Explicação — v4

## Árvore da skill

```text
.opencode/skills/
└── plan-trip/
    ├── SKILL.md
    └── references/
        ├── policy.md
        └── providers.md
```

## Melhorias em relação ao v3

- O fluxo passa a pedir somente a referência necessária em cada etapa, em vez de tratar todas as referências como conteúdo sempre ativo.
- Explicita o controle de contexto: não carregar `references/` inteira nem reproduzir tabelas e políticas no histórico.
- Destaca a validação de datas e fusos, o cálculo antes de apresentar totais e o uso de uma taxa explícita para conversão de moeda.

## Motivo dos updates e problemas resolvidos

Com as referências introduzidas no v3, carregar todo o material em toda resposta pode consumir contexto sem necessidade. A consulta sob demanda busca reduzir esse carregamento e manter a resposta focada na etapa atual.

