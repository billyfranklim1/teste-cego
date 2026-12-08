---
name: teste-cego
description: >-
  Conduz QA às cegas: o agente principal (orquestrador) prepara um ambiente de teste isolado, escreve o roteiro
  na língua do usuário e dispara um subagente testador que usa o produto como uma pessoa leiga de primeira vez,
  sem ver código, banco nem logs; depois faz a triagem dos achados, corrige e roda conferências até sobrar
  0 crítico, 0 alto e 0 médio. Serve para qualquer produto: site/app web (navegador), app iOS/Android (simulador/
  emulador), CLI/TUI (terminal), app desktop e API pública. Use sempre que pedirem "teste às cegas", "testa como
  usuário leigo", "testa como usuário burro", "rodada de QA", "nova rodada do teste cego", "testador de
  usabilidade", "conferência dos bugs corrigidos", "QA pelo navegador", "vê se uma pessoa comum consegue usar",
  ou quiserem ver o produto pelos olhos de quem nunca usou, mesmo sem dizer "skill". Não use para escrever ou
  rodar testes unitários, de integração ou e2e de código (Playwright, Cypress, pytest, Detox), nem para revisão
  de código ou de PR.
---

# Teste às cegas (QA com testador leigo)

Esta skill transforma em processo o que foi feito em 19 rodadas reais num sistema web de gestão de clínica (dezembro de 2026). Quem a usa é o
**orquestrador**: o agente principal da conversa. Ele prepara o ambiente, escreve o roteiro, dispara um
**subagente testador**, faz a triagem do que voltou, corrige e repete as conferências até o critério de parada.

Por que funciona: quem construiu o sistema não consegue mais vê-lo como um estranho. O testador recebe só o
que um usuário real teria (a tela, a mensagem de erro, o `--help`, a documentação pública) e por isso tropeça
onde o usuário real tropeçaria. Tudo nesta skill existe para proteger essa cegueira e para que cada achado
tenha prova.

**Critério de parada:** 0 crítico, 0 alto e 0 médio em aberto. Baixos e decisões de produto vão para o TODO.

## Mapa dos arquivos

| Arquivo | Quando ler |
|---|---|
| `references/drivers/<driver>.md` (`web`, `ios-android`, `cli`, `desktop`, `api`) | Logo depois de escolher o driver. Tem o bloco que vai no roteiro |
| `references/ROTEIRO.base.md` | Fase 2, ao escrever o roteiro-base do produto |
| `references/roteiros-rodada-e-conferencia.md` | Fase 2 e Fase 5 (modelos de `ROTEIRO-rN.md` e `ROTEIRO-rN-conferenciaK.md`) |
| `references/relatorio.modelo.md` | Fase 3 (formato que o testador entrega) e Fase 6 (consolidado e TODO) |
| `references/qa-cego.exemplo.yml` | Fase 0, para montar ou conferir a configuração |
| `references/scripts-apoio.md` | Fase 1, se o produto precisar de caixa de e-mail, liberação manual, link de começo ou semente |
| `references/exemplo-real.md` | Quando quiser ver um caso real ponta a ponta e as armadilhas que já aconteceram |
| `scripts/rodada.sh` | Criar pasta da rodada, arquivar etapa, saber o próximo número de evidência |
| `scripts/caixa.py` | Caixa de e-mail simulada genérica |
| `scripts/registrar-cli.sh` | Evidência do driver `cli` (comando, saída e código de saída num arquivo) |

## Fase 0: configuração e escolha do driver

1. Procure `qa-cego.yml` na pasta da rodada (ou na pasta que o usuário indicar). Se existir, leia e use. Se não
   existir, monte um a partir de `references/qa-cego.exemplo.yml` e pergunte só o que não dá para descobrir
   sozinho. Nada do caso de exemplo é padrão: host, banco, personas e escopo sempre vêm da configuração.
2. Escolha o **driver**, que é o meio por onde o testador usa o produto:

   | Sinal no projeto | Driver |
   |---|---|
   | URL do produto; `package.json` com Next/Vite/React sem Expo; app servido por HTTP | `web` |
   | `app.json`/`app.config.*` com `expo`, `react-native`, `ios/`/`android/`, `*.xcodeproj`, `build.gradle` de app | `ios` / `android` (`references/drivers/ios-android.md`) |
   | campo `bin` no `package.json`, `[project.scripts]`/`console_scripts`, `cmd/` em Go, binário; TUI | `cli` |
   | Electron, Tauri, app nativo de desktop | `desktop` (esboço, não validado) |
   | O produto **é** a API ou o SDK (o cliente final é um desenvolvedor) | `api` (esboço, não validado) |

   Se houver mais de um sinal (ex.: monorepo com web e app), pergunte qual testar. Um produto web com API por trás
   é `web`: a API é detalhe interno e o testador não a chama.
3. Leia o arquivo do driver. Confira se o que ele exige está disponível (CLI `agent-browser`, simulador ou emulador
   listado pelas ferramentas de dispositivo, `tmux`, skill `computer-use`). **Se faltar, avise o usuário e pare.**
   Não troque de meio em silêncio: um teste de app pelo navegador não testa o app.
4. Drivers `desktop` e `api` são esboços. Se for usar um deles, avise que não foi validado em rodada real.

## Fase 1: preparar o ambiente (orquestrador)

O testador age como cliente de verdade: cria conta, convida gente, recebe e-mail, cadastra dados. Por isso o
ambiente precisa ser descartável e só dele.

- **Isolamento.** Stack, banco, host e conta/organização próprios do teste. Nunca produção, nunca o ambiente ou
  banco que a equipe usa. Liste os hosts proibidos na configuração e no roteiro.
- **Prova do apontamento.** Antes de cada etapa (rodada e cada conferência), confira para onde o ambiente aponta
  e anote no relatório. Exemplos: `current_database()`, versão da migration, commit do build no ar; no app, o
  bundle/versão instalado e a URL da API de teste; na CLI, `--version`, commit e o `HOME` descartável.
- **Configuração compartilhada.** Antes de mudar proxy, DNS, variável de ambiente ou qualquer coisa que outro
  serviço também lê, veja quem mais usa. No caso real, uma mudança assim já bloqueou o login da equipe.
- **Backup** do banco de teste antes de reconstruir.
- **Scripts de apoio** são opcionais. Pergunte quais o produto precisa (ver `references/scripts-apoio.md`):
  caixa de e-mail simulada (`caixa <email>`), liberação manual feita pela equipe (ex.: `avisar-implantacao`),
  link de começo em `LINK.txt`, semente de dados.
- **O que não tem tela.** Prepare antes o que o produto não deixa o usuário fazer sozinho (ex.: convênios
  semeados) e escreva no roteiro que aquilo "não é achado".
- **Pasta da rodada.** `scripts/rodada.sh nova <pasta> <N>` cria `evidencias/`, `logins.txt` com `chmod 600` e
  `relatorio.md`, e arquiva a rodada anterior em `rodada<N-1>/`. O testador fica proibido de ler `rodada*`.

## Fase 2: escrever o roteiro (orquestrador)

Três camadas, para não reescrever tudo a cada rodada:

- **`ROTEIRO.md` (base, reutilizável).** Parta de `references/ROTEIRO.base.md`. Tem regras, ferramentas (cole o
  bloco do driver), ponto de partida, personas por papel, "Repare em" e formato da entrega.
- **`ROTEIRO-rN.md`.** Só as diferenças da rodada: sufixo dos e-mails, nome da conta, data e fuso, escopo
  numerado, o que foi preparado e não é achado.
- **`ROTEIRO-rN-conferenciaK.md`.** Lista numerada de itens para responder OK ou NÃO, com captura e texto exato;
  numeração das evidências continua de onde parou (`scripts/rodada.sh proxima-evidencia <pasta>`); achados novos
  só se forem Crítico, Alto ou Médio, e os baixos vão numa lista curta.

Modelos em `references/roteiros-rodada-e-conferencia.md`.

Como escrever para manter a cegueira:

- **Situações na língua do usuário, não nomes de função.** "A consulta terminou antes da hora e a recepção quer
  encaixar outra pessoa no tempo que sobrou", e não "testar o endpoint de encaixe". Nada de nome de rota, tabela,
  componente, ID de tela do design ou de commit no roteiro.
- **Só peça o que existe na especificação ou no design.** Na r19, o item "encaixe" pediu uma função que não estava
  no canvas e gerou um falso Alto (A-03). Antes de colocar um item no escopo, confira que ele existe.
- **Persona padrão:** pessoa leiga do público-alvo usando o produto pela primeira vez. "Leiga" depende do produto:
  para uma CLI é um dev que nunca viu aquela CLI, não alguém que nunca abriu um terminal; para uma API é um dev de
  fora com só a documentação pública.
- Diga o que o testador vai encontrar de estranho por causa do ambiente (sem WhatsApp real, link de uso único,
  horário fora do expediente) para ele não gastar tempo nem registrar como achado.

## Fase 3: disparar o testador (subagente)

- `Agent` com `subagent_type: "general-purpose"`, em primeiro plano (`run_in_background: false`). **Uma rodada é um
  testador.** Não rode dois testadores no mesmo ambiente ao mesmo tempo: eles se atrapalham nos dados.
- O prompt é curto e aponta para o roteiro; o roteiro é a tarefa. Não cole contexto de código, do bug ou da
  correção no prompt: isso quebra a cegueira. Modelo (troque os colchetes; o "Lembre" vem do arquivo do driver):

  > Você é o testador de usabilidade às cegas (rodada N). Leia e siga integralmente as instruções em
  > `<pasta>/ROTEIRO.md` [e `<pasta>/ROTEIRO-rN.md`]: elas são a sua tarefa completa. Sufixo dos e-mails:
  > `.rN@exemplo.test`. Use SOMENTE <alvo de teste>; <alvos proibidos> são proibidos. Lembre: <linha "Lembre" do
  > driver>; sem ler código, banco, Docker, logs internos, painel interno nem as pastas `rodada*`; sem subagentes;
  > só dados fictícios; evidências com caminho absoluto; logins só em `logins.txt` (chmod 600).
  > [Situações que a pessoa dona do produto quer experimentar, como usuária comum: …]. Resposta final conforme a
  > seção "Entrega".

- **Entrega do testador** (detalhe em `references/relatorio.modelo.md`): `relatorio.md` com resumo (deu para ir de
  ponta a ponta? contagem por gravidade), achados por pessoa (ID, gravidade, tela, passos, esperado, texto exato,
  evidência), o que funcionou, menu por perfil e acessos indevidos, o que não foi testado. Resposta final: caminho
  do relatório, resumo e todos os Crítico/Alto/Médio, um por linha.
- **Ambiente falhou no meio** (e-mail não chegou porque a pasta da caixa simulada estava sem permissão, link de uso
  único gasto, emulador caiu): não é achado. Corrija o ambiente e **retome o mesmo testador** com `SendMessage`
  dizendo o que mudou, em vez de começar outro. O testador novo perderia o que já cadastrou e repetiria o caminho.
- Anote `total_tokens` e `duration_ms` da notificação de cada testador: vão para o custo na Fase 6.

## Gravidades (iguais em todos os drivers)

Escala usada nas 19 rodadas do caso real. Os exemplos vieram de lá; ajuste ao produto, mas mantenha a ideia.

| Gravidade | Quando | Exemplos |
|---|---|---|
| **Crítico** | Vazamento de dado de outra conta ou de pessoa que o testador não cadastrou; dinheiro ou dado errado sem aviso; segurança | relatório financeiro oferecido para alguém de fora da clínica; sinal pago não abatido, paciente paga a mais |
| **Alto** | Fluxo principal bloqueado sem contorno, ou risco real para o usuário | receita de remédio para paciente alérgico sem aviso; serviço não salva e a mensagem esconde o motivo |
| **Médio** | Funciona, mas leva a erro, confusão relevante ou retrabalho; layout que impede uma tarefa no celular | conta não confirmada recebe "senha incorreta"; dado do cadastro não chega à tela seguinte |
| **Baixo** | Acabamento: texto, rótulo, corte visual, atualização só ao recarregar, sem impedir a tarefa | "Nova receita" numa receita já emitida; botão cortado em 1440 px |

O testador classifica; o orquestrador pode rebaixar ou subir na triagem, sempre com justificativa escrita.

## Fase 4: triagem e correção (orquestrador)

1. **Confira cada Crítico, Alto e Médio** no código, no banco ou no design antes de corrigir. O testador vê a tela
   e pode supor errado a causa.
2. Classifique cada um:
   - **bug real** → corrigir;
   - **ambiente** → sai da lista e vai para "Ocorrências de ambiente (não são achados)";
   - **segue a especificação/design** → retirar e explicar no relatório (ex.: A-03 da r19);
   - **decisão de produto** → vira pergunta no TODO, em linguagem de produto.
   Rebaixe com justificativa quando for o caso (ex.: Médio → Baixo porque é passageiro e não bloqueia).
3. **Corrija em frentes paralelas**: um worktree por área (agenda, financeiro, login…), todos a partir do commit
   que foi testado, com teste automatizado e **um commit por achado** (a mensagem cita o ID, ex.: `fix: C-01 …`).
   Use o mecanismo de worktree do ambiente (`Agent` com `isolation: "worktree"`, ou a delegação do host). Junte as
   frentes numa branch local de correções. **Sem push nem merge sem o usuário pedir.**
4. Reconstrua o ambiente de teste com a branch de correções e **confira o apontamento de novo** (Fase 1).

## Fase 5: conferência em loop

1. Arquive o relatório da etapa: `scripts/rodada.sh etapa <pasta> <N> <nome>` (move `relatorio.md` para
   `rodada<N>/relatorio-<nome>.md` e cria um novo vazio).
2. Escreva `ROTEIRO-rN-conferenciaK.md` só com os itens corrigidos, cada um descrito como situação de uso com o
   resultado esperado observável na tela ("depois do estorno total, nada fica em 'A receber' com R$ 0,00"). Inclua
   uma "regressão rápida" com os Críticos/Altos já fechados em conferências anteriores. Peça entidades novas com
   marca da conferência no nome (ex.: "Conf2") para não tropeçar em dado antigo.
3. Dispare um **testador novo** (olhos frescos, sem o histórico de quem já viu a tela antes).
4. Triagem de novo (Fase 4). Repita até **0 crítico, 0 alto e 0 médio em aberto**.

## Fase 6: consolidar

1. **`relatorio.md` consolidado** (modelo em `references/relatorio.modelo.md`): ambiente e prova do isolamento;
   tabela de resumo por etapa; tabela de conferência do escopo; tabela "Crítico/Alto/Médio, todos fechados" (como
   ficou, commit, conferência com evidências); baixos corrigidos; o que funcionou; o que não foi testado;
   ocorrências de ambiente. Os relatórios de cada etapa ficam em `rodada<N>/`.
2. **`TODO-<dono>.md`**: baixos em aberto e decisões de produto em forma de pergunta. Diga onde estão as correções
   (branch local, commit, sem push).
3. **Rastreabilidade.** Siga a convenção do projeto (veja o `CLAUDE.md`/`AGENTS.md` do repositório). Se ela pedir
   issue para o que foi corrigido: procure antes uma existente, registre quem achou, causa, correção, commit e
   evidências, use as labels do projeto e marque como retroativa quando a issue só registra o que já foi corrigido.
   Informe os números (#n).
4. **Resposta ao usuário:** o que foi testado (driver, escopo, etapas), achados por gravidade e como fecharam, o
   que ficou pendente (TODO, push/merge que só o usuário autoriza) e o custo (soma de tokens e tempo dos
   testadores e das frentes de correção).

## Regras que valem para todos os drivers

- Proibido ao testador: ler código, banco, logs internos, painel interno ou rodadas anteriores; usar subagentes;
  contornar a interface (`eval`/JavaScript na página, chamar a API direto quando o produto é a tela, editar
  arquivo de configuração escondido quando o produto é a CLI). O que um humano não faria pela interface é achado.
- Dados fictícios: CPF inventado válido, telefone 11 9xxxx-xxxx, e-mail `@exemplo.test` com o sufixo da rodada.
  Um convite de propósito para um e-mail que já tem conta.
- Dado de outra conta ou de pessoa que o testador não cadastrou = **Crítico**. Registrar onde, sem copiar o dado.
- Cada achado tem evidência (captura com caminho absoluto, transcrição, requisição) e texto exato. Separar o que viu
  do que supõe.
- Logins só em `logins.txt` (chmod 600), nunca no relatório. O orquestrador não copia o conteúdo de `logins.txt` para
  a conversa nem para relatórios; quando uma conferência precisar das contas, aponta o arquivo ao testador.
- Nada de produção. Nada de GitHub Actions ou testadores mobile hospedados para esta tarefa (testados na r19 do
  caso real e abandonados).
