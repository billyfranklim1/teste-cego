# Modelos de relatório

Três formatos: o do testador (cada etapa), o consolidado (orquestrador, Fase 6) e o TODO.

## 1. Relatório do testador (cada etapa)

```markdown
# Relatório — rodada N {{(conferência K)}}

Data e hora: … ({{fuso}}). Meio: {{driver e ferramenta}}, {{tamanhos/passadas feitas}}. Dados fictícios, e-mails `…rN@exemplo.test`.
Alvo: SOMENTE {{alvo de teste}}. Evidências em `{{PASTA}}/evidencias/` ({{faixa de números}}).

## Conferência  <!-- só em conferências ou rodadas com escopo -->
| # | Item | Resultado (OK/NÃO) | Evidência |
|---|---|---|---|

## Resumo
Deu para ir de ponta a ponta? Onde quebrou? Crítico: n · Alto: n · Médio: n · Baixo: n.

## Achados por pessoa
### {{Pessoa / papel}}
| ID | Gravidade | Tela | Passos | Esperado | O que aconteceu (texto exato) | Evidência |
|---|---|---|---|---|---|---|
| C-01 | Crítico | … | 1. … 2. … | … | "…" | /caminho/absoluto/NN-….png |

## O que funcionou
- …

## Menu por perfil e acessos indevidos
| Perfil | Menu visto | Tentou acessar | Resultado |
|---|---|---|---|

## O que não foi testado
- … (e por quê)

## Visto × suposto
- Suposições, marcadas como tal.
```

IDs: `C-NN` crítico, `A-NN` alto, `M-NN` médio, `B-NN` baixo. Em conferências, achados novos podem levar o prefixo
da etapa (ex.: "C-1 (conf. 1)") para não colidir com os da etapa anterior.

## 2. Relatório consolidado (orquestrador)

```markdown
# Relatório — rodada N ({{tema da rodada}})

Data: … ({{fuso}}). Teste às cegas {{meio}}, {{tamanhos}}. Dados fictícios.
Alvo: SOMENTE {{alvo}}.
Evidências em `{{PASTA}}/evidencias/` ({{faixas por etapa}}). Logins em `{{PASTA}}/logins.txt`.
Relatórios de cada etapa, escritos pelos testadores: `{{PASTA}}/rodadaN/`.

## Ambiente
- Stack/instância própria: {{qual, onde}}, separada de {{ambiente da equipe}}.
- Banco: {{nome}} (conferido antes de cada etapa: {{prova, ex.: current_database() = …, migration …}}). {{O que NÃO foi tocado}}.
- Código: parte 1 em `{{commit}}` ({{branch}}); conferências em `{{branch de correções}}` (`{{commit}}`). Push: {{não houve}}.
- Preparação feita como a equipe faria (não são achados): {{lista}}.

## Resumo
| Etapa | Crítico | Alto | Médio | Baixo |
|---|---|---|---|---|
| Parte 1 | | | | |
| Conferência 1 | | | | |
| **Em aberto no fim** | **0** | **0** | **0** | lista no TODO |

A rodada fecha pelo critério: 0 crítico, 0 alto e 0 médio em aberto. {{Apareceu ou não dado de outra conta.}}

## Conferência final dos itens do escopo
| # | Item | Resultado | Evidência |
|---|---|---|---|

## Achados Crítico, Alto e Médio — todos fechados
| ID | Gravidade | Achado | Como ficou | Commit | Conferido |
|---|---|---|---|---|---|
| | | | Corrigido: … / Segue o design: … / Ambiente / Decisão de produto no TODO | | Conf. K item n (evidências) |

Baixos corrigidos nesta rodada:
- …

## O que funcionou
## O que não foi testado
## Ocorrências de ambiente (não são achados)
- P-01: … Corrigido com …

## Custo
| Etapa | Tokens | Tempo |
|---|---|---|
```

## 3. TODO do dono do produto

```markdown
# TODO do {{dono}} — rodada N, {{data}}

Rodada encerrada em {{data}} com 0 crítico, 0 alto e 0 médio em aberto. As correções estão em {{branch/commit}},
{{sem push}}; falta {{levar para a branch X / abrir PR}}. Relatório: `relatorio.md` e `rodadaN/`.

## Decisões de produto (perguntas)
- {{Pergunta em linguagem de produto, com o achado de origem entre parênteses}} (M2 da conf. 2)

## Baixos em aberto, por tela
- {{Tela}}: {{problema}} (B-NN).
```
