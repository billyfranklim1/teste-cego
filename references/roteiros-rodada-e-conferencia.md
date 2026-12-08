# Modelos: ROTEIRO-rN.md e ROTEIRO-rN-conferenciaK.md

## ROTEIRO-rN.md (diferenças da rodada)

```markdown
# Rodada N: instruções para o testador

Valem TODAS as regras, ferramentas, o ponto de partida e o formato de entrega de {{PASTA}}/ROTEIRO.md (leia
primeiro). As diferenças desta rodada estão abaixo.

## Diferenças
- Sufixo dos e-mails: `rN` (ex.: `renata.rN@exemplo.test`). Nome da conta: "{{NOME_DA_CONTA}} RN".
- Ponto de partida novo em `{{PASTA}}/LINK.txt` (se houver). Alvo: {{ALVO}} (SÓ esse).
- Data e fuso: {{DATA}}, {{FUSO}}. {{O que fazer se "hoje" não for dia útil}}.
- Já preparado pela equipe (não é achado): {{LISTA}}.
- Limitações do ambiente (não são achados): {{EX.: não envia WhatsApp; avalie só o que a tela mostra}}.

## Escopo
Setup mínimo para chegar lá: {{passos curtos}}. Não precisa repetir a exploração ampla das rodadas anteriores.

Depois, teste com atenção (OK ou NÃO, com evidência e texto exato):
1. **{{Situação em linguagem de usuário}}** ({{persona}}): {{o que fazer}}; {{o que conferir depois e onde}}.
2. …
N. **Tela pequena / acessibilidade** nas telas principais: {{passadas do driver}}.

## Entrega
`relatorio.md` no formato do ROTEIRO.md, com a tabela de conferência dos N itens no topo. Separe visto de suposto.
Resposta final: caminho do relatório, resumo e TODOS os achados Crítico/Alto/Médio em uma linha cada, mais a lista
curta dos baixos.
```

Checklist antes de disparar:
- Cada item do escopo existe na especificação ou no design? (Se não, tire. Ver A-03 em `exemplo-real.md`.)
- Algum item usa nome interno (rota, tabela, ID de tela, nome de componente)? Reescreva como situação.
- O resultado esperado é observável pelo meio do driver?

## ROTEIRO-rN-conferenciaK.md (conferência)

```markdown
# Rodada N — conferência K: instruções para o testador

Valem TODAS as regras, ferramentas, o ponto de partida e o formato de entrega de {{PASTA}}/ROTEIRO.md e de
{{PASTA}}/ROTEIRO-rN.md (leia os dois primeiro). Isto é uma conferência, não exploração ampla.

## Situação
- A conta "{{NOME}} RN" já existe, com a equipe da etapa anterior. Os logins estão em `{{PASTA}}/logins.txt`.
  Entre com eles numa sessão nova por pessoa.
- Use entidades NOVAS criadas por você nesta conferência, com "ConfK" no nome. Não use registros antigos.
- Data: {{DATA}}. Numere as evidências a partir de {{PROXIMO_NUMERO}}. Não apague as anteriores.
- O relatório da etapa anterior foi arquivado. Crie `relatorio.md` NOVO, com a seção "Conferência" no topo.
- Mudou desde a etapa anterior e não é achado: {{EX.: a equipe configurou o Pix}}.

## Conferir (OK ou NÃO, com evidência e texto exato)
1. **{{Situação}}.** {{Passos curtos}}. {{Resultado esperado observável: "nada fica em 'A receber' com R$ 0,00"}}.
2. …
K. **Regressão rápida.** {{Críticos e Altos fechados antes, um por linha, com o esperado}}.
K+1. **Tela pequena / acessibilidade** nas telas usadas acima.

## Entrega
`relatorio.md` com a tabela dos itens no topo (item, OK/NÃO, evidência). Achados novos só se forem Crítico, Alto
ou Médio; os baixos vão numa lista curta no fim.
Resposta final: caminho do relatório, tabela OK/NÃO e os achados novos Crítico/Alto/Médio, um por linha.
```

Dicas:
- O item descreve o comportamento corrigido, não a correção ("a tela diz que falta confirmar o e-mail e oferece o
  reenvio", e não "o endpoint de login agora devolve 403 com código X").
- Se um item precisa de uma conta em estado especial (não confirmada, desativada), prepare antes e diga onde está.
- Conferência de um item só é válida (ex.: conf. 3 da r19). Barato e rápido.
