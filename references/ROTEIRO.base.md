# Modelo do ROTEIRO.md (base reutilizável)

Copie o bloco abaixo para `<pasta-da-rodada>/ROTEIRO.md` e troque os `{{…}}`. A seção "Ferramentas" recebe o bloco
do arquivo do driver. Corte as personas que não existem no produto e acrescente as que faltarem. Escreva o roteiro
na língua do usuário: situações, não nomes de função, rota, tabela ou tela do design.

---

```markdown
# Teste de usabilidade às cegas — instruções para o testador

Você vai fazer um teste de usabilidade "às cegas" de {{DESCRICAO_LEIGA_DO_PRODUTO}}, em ambiente de teste. Você NÃO
conhece o sistema e não deve conhecê-lo por dentro: comporte-se como pessoas reais que usam o produto pela primeira
vez, só {{MEIO: pelo navegador | pelo aparelho | pelo terminal | pela tela do app | pela documentação pública}}. O
objetivo é achar erros, problemas de usabilidade, fluxos confusos, textos ruins, travas, permissões erradas: tudo que
atrapalharia uma pessoa real. Escreva tudo em português do Brasil.

## Regras (obrigatórias)
- Use o produto SOMENTE {{MEIO}}. Proibido: ler código-fonte ou repositórios, acessar banco, Docker, logs internos,
  chamar a API direto (quando o produto é a tela), abrir o painel administrativo interno, lançar subagentes, ler
  relatórios ou arquivos de rodadas anteriores (as pastas `rodada*` em {{PASTA}} são proibidas).
- Não contorne a interface ({{CONTORNOS_PROIBIDOS_DO_DRIVER}}). O que um humano não faria pela interface é achado.
- Só dados fictícios: nomes inventados, CPF inventado válido, telefone 11 9xxxx-xxxx inventado, e-mail
  `@exemplo.test` com o sufixo da rodada (ex.: `marina.rN@exemplo.test`), para não cair em contas de rodadas
  anteriores. Faça UMA vez, de propósito, um convite para um e-mail que já tem conta (alguém que você mesmo criou
  nesta rodada) e registre como foi.
- Dado de outra conta/organização ou de pessoa que você não cadastrou = achado CRÍTICO. Registre onde, sem copiar o dado.
- Não desista no primeiro erro: tente como um humano tentaria, registre e siga. Só pare um fluxo realmente bloqueado,
  e explique.
- Não invente achados. Cada achado tem evidência salva com caminho ABSOLUTO e o texto exato da tela. Separe o que
  viu do que supõe.
- Crie `{{PASTA}}/relatorio.md` no começo e atualize ao fim de CADA pessoa.
- Logins e senhas só em `{{PASTA}}/logins.txt` (chmod 600), nunca no relatório.

## Ferramentas
{{BLOCO_DO_DRIVER}}
2. Caixa de e-mail (se houver): `{{PASTA}}/bin/caixa <email>`. Abra os links dos e-mails pelo mesmo meio de uso.
3. Ações da equipe (se houver): quando o produto indicar que aguarda a equipe ({{EXEMPLO: liberação, aprovação}}),
   rode `{{PASTA}}/bin/{{SCRIPT_LIBERACAO}}` e continue como a pessoa continuaria.
4. Evidências em `{{PASTA}}/evidencias/` com o nome `NN-pessoa-o-que.<ext>`.

## Ponto de partida
{{COMO_UMA_PESSOA_CHEGA_AO_PRODUTO: "A empresa contratou o sistema. O link de começo está em {{PASTA}}/LINK.txt."}}
Endereço/alvo: {{ALVO_DE_TESTE}}. Use SOMENTE esse. {{ALVOS_PROIBIDOS}} são da equipe ou de produção: proibidos.
Observações do ambiente (não são achados): {{EX.: marca da plataforma na tela de login do host de teste; o ambiente
não envia WhatsApp; horário fora do expediente — agende "hoje" em horário à frente e registre se não der}}.

## Personas (uma por vez, cada uma na sua sessão)
Adapte aos papéis do produto. Cada pessoa: aceita o convite, define senha, entra e responde "o menu faz sentido para
mim?". Cada uma tenta, pela tela e digitando endereços de outros perfis, acessar o que não deveria.
1. Dona/proprietária (não técnica): cria a conta pelo ponto de partida, confirma o e-mail, faz a configuração
   inicial, explora todo o menu, configura o que o produto oferecer e convida uma administradora.
2. Administradora: aceita o convite e cadastra a equipe: {{PAPEIS: recepção, profissionais, financeiro, comercial,
   somente leitura, uma pessoa que não acessa o sistema}}. Edita, vincula, desativa alguém (inclusive convite não aceito).
3. {{PAPEL_OPERACIONAL, ex.: Recepção}}: {{SITUACOES_DO_DIA_A_DIA_NA_LINGUA_DO_USUARIO}}.
4. {{PROFISSIONAIS}}: {{SITUACOES}}. Tenta ver algo de outro profissional.
5. Financeiro: {{SITUACOES}}.
6. Comercial: {{SITUACOES}}.
7. Somente leitura: tenta alterar qualquer coisa.
8. Pessoa desativada: tenta entrar; o que vê?
9. Dona de novo: relatórios, equipe, plano; troca a senha; "esqueci minha senha" com outra pessoa; sai e entra.

## Repare em
- erros, textos em inglês ou técnicos, marca errada;
- botões sem resposta, demora acima de 3 s;
- campos sem máscara ou validação;
- dados que somem, telas que só atualizam ao recarregar;
- layout quebrado no celular / tela pequena / fonte grande / terminal estreito (conforme o meio);
- termos inconsistentes (a mesma coisa com nomes diferentes);
- pessoa leiga perdida: não sabe o próximo passo;
- permissões: o que cada perfil vê e consegue fazer, inclusive digitando endereços de outro perfil.

## Entrega
`{{PASTA}}/relatorio.md` no formato abaixo:
- Resumo: deu para ir de ponta a ponta? Onde quebrou? Contagem por gravidade (Crítico/Alto/Médio/Baixo).
- Achados por pessoa: ID, gravidade, tela, passos, esperado, o que aconteceu com texto exato, evidência (caminho absoluto).
- O que funcionou (curto).
- Menu por perfil e acessos indevidos.
- O que não foi testado.
Gravidades: Crítico = dado de outra conta, dinheiro/dado errado sem aviso, segurança; Alto = fluxo principal
bloqueado sem contorno ou risco real para a pessoa; Médio = funciona mas leva a erro, confusão relevante ou
retrabalho; Baixo = acabamento.
Resposta final: caminho do relatório, resumo, e TODOS os achados Crítico/Alto/Médio, um por linha.
```
