# Driver `desktop` (app desktop) — ESBOÇO, NÃO VALIDADO

> Nunca foi usado numa rodada real. Antes de usar, avise o usuário e, na primeira rodada, revise este arquivo com
> o que funcionou.

## Pré-requisitos
- Skill `computer-use` disponível na sessão (ferramentas `mcp__computer-use__*` ou equivalentes). Leia a skill antes
  do primeiro passo; ela traz as regras de acesso e de segurança do controle do computador.
- Sem `computer-use`: avise e pare. Não troque por automação do app por código.
- App instalado como o usuário instalaria (instalador, `.dmg`, `.AppImage`), apontando para o backend de teste.
- Conta de sistema ou perfil do app descartável, para não misturar com dados reais da máquina.

## Como abrir, ler e agir
- Abrir o app pelo lançador do sistema, como uma pessoa faria.
- Ler pela captura de tela; agir por clique, digitação e atalhos de teclado, pela skill `computer-use`.

## Evidência
- Captura de tela salva em `{{PASTA}}/evidencias/NN-pessoa-o-que.png` + texto exato.

## Passadas (a validar)
- Janela pequena (ex.: 1024x768) e maximizada; escala de tela de 200% do sistema; tema escuro do sistema;
  navegação só por teclado.

## Proibido
- Ler arquivos internos do app (banco local, preferências, logs), DevTools de Electron, chamar a API direto.
- Usar outros apps da pessoa além do necessário para o teste (ex.: cliente de e-mail só se for a caixa simulada).

## Linha "Lembre" (rascunho)
`só pela tela do app, com a skill computer-use; sem DevTools, sem arquivos internos do app, sem chamar a API`
