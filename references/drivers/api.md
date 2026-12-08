# Driver `api` (API pública ou SDK) — ESBOÇO, NÃO VALIDADO

> Nunca foi usado numa rodada real. Use **só** quando o produto é a própria API ou o SDK, e o cliente final é um
> desenvolvedor. Se o produto é uma tela que usa uma API por trás, o driver é `web`/`ios-android`, e chamar a API
> direto é proibido.

## Quem é o "leigo" aqui
Um desenvolvedor de fora que vai integrar com o produto. Só tem a documentação pública (portal, referência,
exemplos, página de chaves) e uma chave de teste. Não vê o código do servidor, os logs nem o banco.

## Pré-requisitos
- Ambiente de API isolado (sandbox) e chave de teste emitida pelo fluxo público (cadastro no portal), não por
  atalho interno. A chave vai para `logins.txt` (chmod 600), nunca para o relatório.
- Documentação pública acessível ao testador (URL ou pasta só com o que é público).
- `curl` ou o SDK publicado, instalado num diretório descartável (como no driver `cli`).

## Como usar
- Seguir o "primeiros passos" da documentação, ao pé da letra, e depois os casos do escopo.
- Errar de propósito: sem chave, chave errada, campo faltando, tipo errado, limite de taxa, paginação no fim.

## Evidência
- Requisição e resposta salvas (`{{PASTA}}/evidencias/NN-pessoa-o-que.http` ou `.txt`): método, URL, cabeçalhos
  sem o segredo (troque a chave por `<CHAVE>`), corpo, status e corpo da resposta.

## O que observar (a validar)
- Exemplos da documentação que não funcionam como escritos; mensagem de erro que não diz o que corrigir; status
  HTTP incoerente; nomes diferentes entre documentação e resposta; dado de outra conta na resposta (= Crítico).

## Proibido
- Endpoints não documentados, painel interno, banco, logs, código do servidor ou do SDK.

## Linha "Lembre" (rascunho)
`só pela documentação pública e pela API de sandbox com a sua chave de teste; nada de endpoint não documentado; segredos trocados por <CHAVE> nas evidências`
