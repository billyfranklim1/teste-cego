# Driver `cli` (CLI e TUI)

Status: completo no desenho, ainda sem rodada real registrada. Na primeira rodada, anote o que precisou ajustar.

## Quem é o "leigo" aqui
Um desenvolvedor que nunca viu esta CLI. Sabe usar terminal, `cd`, variável de ambiente e pipe; não sabe nada do
projeto. Só conhece o que o produto mostra para fora: `--help`, mensagens de erro, `man`/README público e a
página de instalação. Não abre o código para entender uma mensagem.

## Pré-requisitos (orquestrador confere)
- A CLI instalada do jeito que um usuário instalaria (pacote publicado em registro de teste, `npm i -g` de um
  tarball, `pipx install` de um wheel, binário baixado). Evite `npm link` do repositório: o testador acabaria a um
  `cd` do código.
- Diretório de trabalho e `HOME` descartáveis, para a CLI não ler nem escrever configuração real:
  ```bash
  QA=$(mktemp -d /tmp/qa-cli-rN.XXXX); mkdir -p "$QA/home" "$QA/trabalho"
  export HOME="$QA/home" XDG_CONFIG_HOME="$QA/home/.config" XDG_DATA_HOME="$QA/home/.local/share"
  ```
  Se a CLI fala com um serviço, aponte para o ambiente isolado (variável ou flag documentada publicamente).
- `tmux` para TUI. Sem `tmux` e com TUI no escopo, avise e pare.
- Prova do apontamento: `<cli> --version`, commit do build e o `HOME` descartável usado.

## Como abrir o produto
- Comando: `cd "$QA/trabalho" && <cli> …`. Comece como um usuário começa: `<cli>`, `<cli> --help`, o primeiro
  comando do README.
- TUI: `tmux new-session -d -s qa -x 120 -y 40 -c "$QA/trabalho" '<cli> <args>'`.

## Como ler a tela
- Comando: a saída padrão, a saída de erro e o código de saída (`echo $?`).
- TUI: `tmux capture-pane -p -t qa` (o que está visível agora). Use `-e` para ver as cores, se a cor importar.

## Como agir
- Comando: digitar comandos como um humano, inclusive errados (flag com erro de digitação, argumento faltando,
  arquivo que não existe, Ctrl+C no meio).
- TUI: `tmux send-keys -t qa 'texto' Enter`, `tmux send-keys -t qa Down`, `C-c`, `Escape`.
- Credenciais e configuração só pelo caminho que a CLI oferece (`<cli> login`, `<cli> config set`, variável
  documentada no `--help`).

## Evidência
- Transcrição salva em arquivo: comando, saída (stdout e stderr) e código de saída. Use
  `scripts/registrar-cli.sh` da skill (o orquestrador copia para `{{PASTA}}/bin/registrar`):
  `{{PASTA}}/bin/registrar NN-pessoa-o-que <comando…>` grava `{{PASTA}}/evidencias/NN-pessoa-o-que.txt`.
- TUI: `tmux capture-pane -p -t qa > {{PASTA}}/evidencias/NN-pessoa-o-que.txt` em cada momento importante.
- Texto exato da mensagem no relatório.

## Passadas de acessibilidade e tamanho
- Terminal estreito: 80 colunas e 40 colunas (`tmux resize-window -t qa -x 40`, ou `COLUMNS=40`). Procure tabela
  quebrada, texto cortado, menu fora da tela.
- Sem cor: `NO_COLOR=1`. A informação continua compreensível sem cor?
- Saída para pipe e arquivo (`<cli> … | cat`, `> saida.txt`): sem códigos de controle soltos, sem pergunta
  interativa travando, sem barra de progresso poluindo.
- Idioma e acentos: nomes de arquivo e argumentos com acento e espaço.
- Erros: dizem o que houve e o que fazer? Código de saída diferente de 0 quando falha?

## Proibido neste meio
- Ler o código-fonte, o repositório, o pacote instalado por dentro (`node_modules/<cli>`, `site-packages`).
- Editar à mão arquivos de configuração escondidos (`~/.config/<cli>`, `.<cli>rc`) quando a CLI tem comando para
  isso. Se a única saída for editar o arquivo, isso é achado: registre e siga.
- `strace`, depurador, variáveis de depuração não documentadas no `--help`.
- Sair do diretório de trabalho descartável para mexer em arquivos reais.

## Bloco para o ROTEIRO (copiar para a seção "Ferramentas")

```markdown
1. Terminal: use SOMENTE a CLI `{{CLI}}` como um desenvolvedor que nunca a viu. Você só conhece o `--help`, as
   mensagens de erro e o README público em {{DOC_PUBLICA}}.
   - Antes de tudo, rode: `source {{PASTA}}/bin/ambiente-cli` (define HOME e diretório de trabalho descartáveis)
     e trabalhe em `$QA/trabalho`.
   - Para cada comando importante: `{{PASTA}}/bin/registrar NN-pessoa-o-que <comando…>` (grava comando, saída e
     código de saída em {{PASTA}}/evidencias/).
   - TUI: `tmux new-session -d -s qa -x 120 -y 40 '<cli>'`, `tmux send-keys -t qa …`, `tmux capture-pane -p -t qa`.
   - Passadas: 40 e 80 colunas, `NO_COLOR=1`, saída para pipe (`| cat`).
   - Proibido: ler o código ou o pacote instalado, editar arquivos de configuração escondidos à mão, depurador.
```

O `bin/ambiente-cli` é um arquivo de 3 linhas que o orquestrador cria com os `export` acima.

## Linha "Lembre" do prompt do testador
`só pelo terminal, com a CLI <cli> e o que ela mostra (--help, erros, README público); sem ler o código nem o pacote instalado, sem editar configuração escondida à mão; transcrições com bin/registrar`
