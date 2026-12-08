# Exemplo real (19 rodadas, dezembro de 2026)

Caso de onde a skill saiu: um sistema web de gestão de clínica, em produção com clientes. Nome do produto, hosts,
IDs, contas e senhas foram retirados de propósito; não copie nada daqui como configuração.

## O produto e o ambiente
- Sistema web de gestão de clínica (agenda, atendimento, receita, caixa). Driver `web`.
- Pasta da rodada: `~/<produto>-teste-cego/` com `ROTEIRO.md`, `ROTEIRO-r19*.md`, `bin/`, `evidencias/`,
  `logins.txt` (600), `relatorio.md`, `TODO-<dono>.md`, `rodada16/`…`rodada19/`.
- Stack de teste próprio (compose separado, porta local própria), com o proxy mandando **só** o host
  `teste-cego-…` para ele. O host da equipe (sem "teste-cego") continuou no stack da equipe e era proibido ao
  testador.
- Banco de teste próprio, conferido antes de cada etapa com `current_database()` e a versão da migration; a cópia
  de produção não foi tocada.
- Apoio: `bin/caixa <email>` (e-mails gravados em JSON numa pasta), `bin/avisar-implantacao` (chama a mesma função
  que a tela da equipe usa para liberar o portal da clínica), `LINK.txt` (link de começo), convênios semeados.

## Como uma rodada correu (r19)
1. **Parte 1** (escopo das telas novas de um redesenho, 8 itens): 1 crítico, 3 altos, 7 médios, 17 baixos.
2. Triagem: A-03 ("não existe encaixe") retirado, porque no design o encaixe é "Atender sem agendamento"; M-05
   (receita por WhatsApp) virou ambiente + decisão de produto. O resto, bug real.
3. Correções em frentes paralelas, um commit por achado, numa branch local de correções, sem push.
4. **Conferência 1** (11 itens): achou 1 crítico novo e 1 médio novo.
5. **Conferência 2** (7 itens, entidades "Conf2"): 2 médios novos; um rebaixado para baixo (segue o design, e o
   próprio testador disse que cairia para baixo).
6. **Conferência 3** (1 item): 0 crítico/alto/médio. Fim.
7. Consolidado: tabela por etapa, escopo, C/A/M todos fechados com commit e evidência; TODO com baixos e perguntas.

Exemplos de gravidade que saíram daí:
- Crítico: um envio de relatório financeiro oferecia como destinatário alguém de fora da conta. Um sinal já pago
  não era abatido da cobrança, e o paciente pagava a mais.
- Alto: receita de um remédio para paciente com alergia registrada a ele saiu sem aviso.
- Médio: conta não confirmada recebia "E-mail ou senha incorretos"; estorno deixava "A receber R$ 0,00".
- Baixo: "Nova receita" numa receita já emitida; "das 14:00 às 14:00".

## Prompt do testador usado nas rodadas 4–11
> Você é o testador de usabilidade às cegas (rodada N). Leia e siga integralmente as instruções em <ROTEIRO.md>
> [e <ROTEIRO-rN.md>]: elas são a sua tarefa completa. Sufixo dos e-mails: `.rN@exemplo.test`. Use SOMENTE o
> endereço <host de teste>; <host da equipe> é proibido. Lembre: só pelo navegador; sem ler código, banco, Docker,
> API, painel interno nem as pastas `rodada*`; sem subagentes; sem `eval` nem JavaScript na página (meça pela janela
> ou pela captura); só dados fictícios; capturas com caminho absoluto; logins só em logins.txt (chmod 600).
> [Situações que a dona quer experimentar, como usuária comum: …]. Resposta final conforme a seção "Entrega".

## Armadilhas que já aconteceram
| O que houve | Lição |
|---|---|
| Mudança numa configuração compartilhada bloqueou o login da equipe | Antes de mexer, ver quem mais usa |
| E-mails não chegavam: pasta da caixa sem permissão de escrita para o container (P-01) | Testar a caixa antes de disparar; falha de ambiente não é achado; retomar o mesmo testador |
| Links de começo de uso único gastos | Gerar um novo por etapa e dizer no roteiro |
| Item "encaixe" pedia função fora do design → falso Alto (A-03) | Só pedir o que está na especificação/design |
| Receita por WhatsApp "não existe": o ambiente não tem WhatsApp | Dizer no roteiro o que o ambiente não faz |
| Registros antigos de rodadas anteriores confundiram a conferência | Pedir entidades novas com "ConfK" no nome |
| Testador marcou Médio algo passageiro (aviso cobre botão por 4 s) | Rebaixar com justificativa na triagem |
| GitHub Actions / testadores mobile hospedados (testado na r19) | Abandonado; fora do escopo |
