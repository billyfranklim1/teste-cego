# Driver `web` (site e app web)

Validado: 19 rodadas reais num sistema web (dezembro de 2026).

## Pré-requisitos (orquestrador confere)
- CLI `agent-browser` instalada (`agent-browser --help`). O guia oficial vem com a própria CLI, na versão
  instalada: `agent-browser skills get core` (e `--full` para a referência completa). Prefira o guia às flags de
  memória: as opções mudam entre versões.
- URL de teste respondendo e apontando para o ambiente isolado (Fase 1).
- Se a CLI não existir, avise e pare. Não troque para outra ferramenta de navegador sem o usuário decidir.

## Como abrir o produto
- Uma sessão por pessoa: `agent-browser --session dono open <url>`, `--session recepcao …`. Sessões separadas =
  cookies separados, como pessoas em computadores diferentes.
- Tela de desktop: `agent-browser --session dono set viewport 1440 900`.
- Idioma e fuso: a CLI não tem flag própria para isso (versão conferida em 08/12/2026). O que funcionou no teste
  da skill foi passar variáveis de ambiente no **primeiro** comando da sessão (é quando o navegador sobe):
  `LANGUAGE=pt_BR LANG=pt_BR.UTF-8 TZ=America/Sao_Paulo agent-browser --session dono open <url>`
  (deu `navigator.language = pt-BR` e fuso `America/Sao_Paulo`; `--args "--lang=pt-BR"` não mudou o idioma).
  Confira na tela (data e hora exibidas). Se não pegar, registre como limitação do ambiente, não como achado.
- Opcional e útil: `--allowed-domains <host-de-teste>` impede, pela própria ferramenta, que a sessão abra um host
  proibido. Confira no guia as restrições dessa opção antes de usar.

## Como ler a tela
- `snapshot -i`: árvore de acessibilidade com referências `@eN` dos elementos interativos.
- `get title` para o título da aba (a lista de `tab` não se atualiza após navegação dentro da página).
- `get text <seletor>` para copiar o texto exato de uma mensagem.
- `errors` e `console` mostram erros da página. Erro visível ao usuário é achado; erro só no console vai como
  observação, não como achado.

## Como agir
- `click @eN`, `fill @eN "texto"`, `type`, `press Enter`, `select`, `check`, `upload`, `scroll`.
- Esperar como humano: `wait <ms>` curto. Se algo demora mais de 3 s, é para registrar.
- Digitar endereços de outro perfil na barra (`open <url>/financeiro` logado como recepção) é permitido e
  desejado: é assim que se testa permissão.

## Evidência
- `agent-browser --session <p> screenshot <caminho absoluto>/evidencias/NN-pessoa-o-que.png`.
- Texto exato copiado da tela entre aspas no relatório.
- Captura sempre com caminho absoluto. Sem captura, não é achado.

## Passadas de acessibilidade e tamanho
- Celular: `set viewport 390 844` nas telas principais de cada papel. Procure: corte, sobreposição, rolagem para o
  lado, botão fora da tela, logo/nome do topo cortados.
- Zoom de 200%: `set viewport 195 422` (metade do celular, como na r19) no login e na tela principal.
- Tema escuro, se o produto tiver: `set media dark`.
- Teclado: chegar aos campos principais com `press Tab` e enviar com `press Enter`.

## Proibido neste meio
- `eval` ou qualquer JavaScript na página, `storage`, `cookies set`, cabeçalhos customizados para pular login,
  `network`/interceptação, chamar a API do produto com `curl`.
- Abrir painel administrativo interno ou hosts da equipe.
- Medir layout por JavaScript: meça pela janela (viewport) e pela captura.

## Bloco para o ROTEIRO (copiar para a seção "Ferramentas")

```markdown
1. Navegador: SOMENTE o CLI `agent-browser`. Comece com `agent-browser skills get core`.
   - Uma sessão por pessoa (`--session dono`, `--session recepcao`…), em pt-BR e fuso America/Sao_Paulo: abra cada
     sessão com `LANGUAGE=pt_BR LANG=pt_BR.UTF-8 TZ=America/Sao_Paulo agent-browser --session dono open <url>`.
   - Tela 1440x900 (`set viewport 1440 900`). Para ler: `snapshot -i`. Título da aba: `get title`.
   - Captura: `screenshot <caminho absoluto>`, em {{PASTA}}/evidencias/ com o nome `NN-pessoa-o-que.png`.
   - Passada em 390x844 nas telas principais de cada papel e em zoom de 200% (195x422) no login e na tela principal.
   - Ignore aviso de versão do Chrome. No fim: `agent-browser close --all`.
   - Proibido: `eval`/JavaScript na página, mexer em cookies ou storage, chamar a API direto. Meça pela janela e pela captura.
```

## Linha "Lembre" do prompt do testador
`só pelo navegador, com o CLI agent-browser; sem eval nem JavaScript na página (meça pela janela ou pela captura)`
