# Explicação — v5

## Árvore da skill

```text
.opencode/skills/
└── plan-trip/
    ├── SKILL.md
    └── references/
        ├── policy.md
        └── providers.md
```

## Melhorias em relação ao v4

- Adiciona frontmatter com `name` e `description`, incluindo situações em que a skill deve ou não ser usada.
- Mantém as referências sob demanda e orienta estimar custos com premissas explícitas, sem apresentá-los como cotações reais.
- O output de referência identifica a skill pelo nome real `plan-trip`.

## Motivo dos updates e problemas resolvidos

O v4 não declarava metadados de ativação e descrevia cálculos por scripts que não existiam na árvore. O v5 deixa mais claro quando a skill é pertinente e remove a dependência desses arquivos ausentes, alinhando o fluxo ao conteúdo efetivamente disponível nesta etapa.

## Limitações desta etapa

- Os custos ainda são estimativas orientadas pelo modelo; não há scripts para repetir cálculos de forma determinística.
- As referências e fornecedores são demonstrativos, não fontes de cotações atuais.
