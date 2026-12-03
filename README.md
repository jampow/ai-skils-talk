# Skills: do básico ao avançado

Este repositório demonstra, passo a passo, como uma **skill do OpenCode** pode evoluir de instruções simples para um fluxo de trabalho mais completo, organizado e reutilizável.

O exemplo usado ao longo das versões é o planejamento de uma viagem corporativa de Campinas a Paris. O cenário e o pedido são mantidos próximos entre as versões para facilitar a comparação: o foco é observar como a estrutura e as instruções da skill mudam a resposta.

## Como o repositório está organizado

```text
.
├── README.md
├── skills.sh             # Abertura visual do tema no terminal
├── whoami.sh             # Apresentação configurável no terminal
└── exemplos/
    ├── v0/
    ├── v1/
    ├── ...
    └── v7/
```

Cada diretório `exemplos/vN/` é uma etapa independente da demonstração e contém, em geral:

- `README.md`: instruções para executar aquela etapa;
- `prompt.md`: solicitação a ser enviada ao OpenCode;
- `output.md`: resposta de referência para comparação;
- `explain.md`: estrutura da skill, mudanças em relação à versão anterior e limitações;
- `.opencode/skills/`: skill local daquela versão, quando aplicável.

O `v0` é a linha de base: não tem skill. As versões seguintes acrescentam e refinam instruções, referências e ferramentas. Por isso, cada versão deve ser executada a partir do seu próprio diretório.

## Percurso de aprendizado

| Etapa | O que observar |
|---|---|
| `v0` | Resposta sem skill; serve como linha de base. |
| `v1` | Introdução de um fluxo de planejamento reutilizável. |
| `v2` | Formato de resposta padronizado, com seções e tabelas. |
| `v3` | Separação de políticas e informações de fornecedores em referências. |
| `v4` | Consulta às referências sob demanda e maior atenção ao uso de contexto. |
| `v5` | Metadados `name` e `description` para descrever quando a skill deve ser usada. |
| `v6` | Scripts para cálculos, conversão de moeda e validação de datas. |
| `v7` | Fluxo composto com referências, scripts, exemplo de saída e critérios de decisão. |

As diferenças detalhadas estão no `explain.md` de cada etapa. A tabela é um mapa rápido; consulte os arquivos da versão para entender exatamente o que foi alterado.

## Como acompanhar o passo a passo

1. **Comece pelo `v0`.** Leia `exemplos/v0/README.md` e `exemplos/v0/explain.md` para entender a linha de base.
2. **Leia o pedido.** Abra `prompt.md` e identifique os dados, restrições e formato solicitados.
3. **Examine a resposta de referência.** Compare `output.md` com o pedido e observe quais informações foram atendidas ou ficaram pendentes.
4. **Veja a explicação da etapa.** Em `explain.md`, confira a árvore da skill, as melhorias, a motivação e as limitações.
5. **Avance uma versão por vez**, de `v1` até `v7`. Compare cada etapa com a anterior antes de seguir para a próxima.
6. **Execute os exemplos no OpenCode** seguindo as instruções do README da versão, sempre a partir do diretório correspondente.

### Executar uma versão

É necessário ter o OpenCode instalado e configurado para usar um provedor/modelo. Por exemplo, para executar o `v3`:

```bash
cd exemplos/v3
opencode
```

No OpenCode, use o conteúdo de `prompt.md` como solicitação. As skills locais disponíveis nessa versão ficam em `.opencode/skills/`. No `v0`, não há skill local: isso é intencional para servir de comparação.

Repita o processo para outras versões, alterando o diretório, por exemplo, para `exemplos/v7`. Compare a resposta obtida com o `output.md` daquela versão. O arquivo é uma **referência**, não uma garantia de resposta idêntica em toda execução.

## Scripts de apresentação no terminal

Os scripts na raiz são auxiliares para apresentar o tema e não fazem parte das versões de exemplo:

- `./skills.sh`: exibe o título “Skills” e o subtítulo centralizados no terminal. Requer `figlet` e `lolcat`.
- `./whoami.sh`: exibe um perfil configurável. Edite `NOME`, `IDADE`, `PROFISSAO` e a lista `CURIOSIDADES` no início do arquivo. Requer `figlet`.

Ambos preenchem o espaço vertical disponível e deixam o cursor na última linha. A aparência depende do tamanho do terminal e das ferramentas instaladas.

## Observações sobre os exemplos

Os valores de viagem, taxas de conversão, fornecedores e preços nos arquivos são ilustrativos. Os scripts das skills calculam ou validam os dados recebidos; eles não consultam, por si só, preços, disponibilidade ou taxas atuais. Confira as premissas antes de usar qualquer resultado fora da demonstração.
