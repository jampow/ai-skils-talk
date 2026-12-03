# Output de referência — v4: consumo de contexto

## Consumo indicativo da skill

| Versão | Conteúdo ativo na skill | Referências carregadas |
|---|---:|---|
| v1 | Instrução curta de fluxo | Nenhuma |
| v2 | Fluxo + formato | Nenhuma |
| v3 | Fluxo + regras + formato | `policy.md` |
| v4 | Fluxo compacto + regras de contexto | Apenas referência necessária |

Valores ilustrativos desta demonstração:
- v1: cerca de 180 tokens.
- v2: cerca de 350 tokens.
- v3: cerca de 850 tokens.
- v4: cerca de 950 tokens ativos.

A referência completa não fica carregada: o agente consulta apenas a seção necessária.

## Resultados calculados fora do texto da skill

- Calendário e fuso horário.
- Hotel: R$ 1.100 × 3 = R$ 3.300.
- Total: R$ 11.250.
- Conversão EUR→BRL deve ser feita por script ou taxa explícita.

## Referências não carregadas

- Lista completa de hotéis somente seria consultada ao comparar fornecedores.
- Informações de aprovação por cargo não seriam carregadas sem uso específico.
