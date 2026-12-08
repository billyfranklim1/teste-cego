# Scripts de apoio (opcionais)

Servem para o que uma pessoa faria **fora** da tela do produto: abrir o e-mail, esperar a equipe liberar algo,
receber um link. Pergunte ao usuário quais o produto precisa; nenhum é obrigatório. Ficam em `<pasta>/bin/` e são
o único "atalho" que o testador pode usar, porque representam o mundo de fora, não o sistema por dentro.

Regra para todos: o script faz o mesmo caminho que o produto faria (a mesma função/serviço que a tela da equipe
chama), nunca um `UPDATE` direto que pule regras. Assim o que o testador vê depois é o que o cliente veria.

## Caixa de e-mail simulada (`bin/caixa <email>`)
- O ambiente de teste não manda e-mail de verdade. Configure o produto para gravar cada e-mail como arquivo numa
  pasta (backend de arquivo do framework, um SMTP de teste que grava em disco, ou um adaptador pequeno).
- `scripts/caixa.py` da skill lê essa pasta (`.json` com `to`, `subject`, `text`, `at`, ou `.eml`) e mostra os
  e-mails de um endereço, do mais velho ao mais novo. Copie para `<pasta>/bin/caixa` e defina a pasta:
  `QA_CAIXA_DIR=<pasta>/caixa` (variável) ou edite o padrão no topo do arquivo.
- **Armadilha real (r19, P-01):** a pasta da caixa sem permissão de escrita para o container. Nenhum e-mail chegou
  e parecia bug. Antes de disparar o testador, mande um e-mail de teste e rode `bin/caixa` para ver se chega.

## Liberação manual pela equipe (ex.: `bin/avisar-implantacao`)
- Para produtos em que alguém da equipe precisa agir (liberar portal, aprovar cadastro, ativar plano).
- Modelo:
  ```sh
  #!/bin/sh
  # Simula a equipe de <área> fazendo <ação> depois que <condição>.
  # Usa o mesmo caminho da tela da equipe (<rota ou função>), não um UPDATE direto.
  <comando que chama a função do produto no ambiente de TESTE, com o ID da conta de teste>
  echo 'A equipe de <área> <fez a ação>. Atualize a página.'
  ```
- Uma conta nova (ex.: segunda clínica numa conferência) precisa de outro script ou de um parâmetro: o ID é da conta
  de teste, nunca de conta da equipe.

## Link de começo (`LINK.txt`)
- Quando a pessoa começa por um link (convite de venda, onboarding), gere no ambiente de teste e grave em
  `<pasta>/LINK.txt`. Se for de uso único, diga no roteiro e gere um novo para cada etapa que precisar
  (na r19 os dois primeiros links eram de uso único).

## Semente de dados (o que não tem tela)
- Cadastros que só a equipe faz (ex.: convênios, tabela de preços). Rode antes do testador e liste no roteiro como
  "já preparado, não é achado". Se a falta da tela atrapalhar a pessoa, isso vira decisão de produto no TODO.

## Driver `cli`
- `scripts/registrar-cli.sh` → `<pasta>/bin/registrar` (transcrição com código de saída).
- `<pasta>/bin/ambiente-cli` com os `export` do `HOME` e do diretório de trabalho descartáveis (ver `drivers/cli.md`).
