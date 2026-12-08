# teste-cego

Skill para Claude Code que faz **QA às cegas**: um subagente testador usa o seu produto como uma pessoa leiga que
abre o sistema pela primeira vez, sem ver código, banco nem logs. O agente principal prepara um ambiente de teste
isolado, escreve o roteiro na língua do usuário, faz a triagem dos achados, corrige e roda conferências até sobrar
**0 crítico, 0 alto e 0 médio**.

Saiu de 19 rodadas reais num sistema web de gestão de clínica. Está em português do Brasil.

## Instalar

Para todos os seus projetos:

```bash
git clone https://github.com/billyfranklim1/teste-cego ~/.claude/skills/teste-cego
```

Só num projeto:

```bash
git clone https://github.com/billyfranklim1/teste-cego .claude/skills/teste-cego
```

Para atualizar: `git -C ~/.claude/skills/teste-cego pull`.

## Usar

Peça em linguagem natural, por exemplo:

- "faz um teste às cegas do app em https://staging.meuapp.test"
- "testa como usuário leigo o cadastro e o primeiro pedido"
- "roda a conferência dos bugs corrigidos da rodada 3"
- "testa a minha CLI como um dev que nunca viu ela"

A skill procura um `qa-cego.yml` na pasta da rodada (modelo em `references/qa-cego.exemplo.yml`) ou pergunta o que
faltar: alvo, ambientes proibidos, personas, escopo, scripts de apoio.

**Nunca aponte para produção.** O testador cria contas, convida pessoas e cadastra dados de verdade no ambiente.

## Meios de teste (drivers)

| Driver | Para | Precisa de | Status |
|---|---|---|---|
| `web` | site e app web | CLI [`agent-browser`](https://www.npmjs.com/package/agent-browser) | validado em 19 rodadas |
| `ios-android` | app nativo, Expo, React Native | ferramentas de dispositivo do T3 Code (`device_list`, `device_open`, `device_screenshot`) | completo, sem rodada real ainda |
| `cli` | CLI e TUI | terminal e `tmux` | completo, sem rodada real ainda |
| `desktop` | app desktop | skill `computer-use` | esboço, não validado |
| `api` | API pública / SDK | documentação pública e sandbox | esboço, não validado |

Se o meio escolhido não estiver disponível, a skill avisa e para. Ela não troca de meio sozinha.

## O que tem aqui

```
SKILL.md                          o processo (fases 0 a 6, gravidades, regras)
references/drivers/*.md           um arquivo por meio de teste
references/ROTEIRO.base.md        modelo do roteiro do testador
references/roteiros-rodada-e-conferencia.md
references/relatorio.modelo.md    relatório do testador, consolidado e TODO
references/qa-cego.exemplo.yml    configuração da rodada
references/scripts-apoio.md       caixa de e-mail simulada, liberação manual, link de começo, semente
references/exemplo-real.md        o caso de onde a skill saiu, com as armadilhas
scripts/rodada.sh                 pasta da rodada, arquivamento de etapas, numeração de evidências
scripts/caixa.py                  caixa de e-mail simulada (lê .json e .eml)
scripts/registrar-cli.sh          evidência do driver cli
```

## Licença

MIT. Veja [LICENSE](LICENSE).
