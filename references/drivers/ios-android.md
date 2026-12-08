# Driver `ios` / `android` (app nativo, Expo, React Native)

Status: escrito a partir das regras de dispositivo do T3 Code; ainda sem rodada real registrada. Na primeira
rodada, anote no relatório o que precisou ajustar e atualize este arquivo.

## Pré-requisitos (orquestrador confere)
- Ferramentas de dispositivo do T3 carregadas: `ToolSearch` com
  `select:mcp__t3-code__device_list,mcp__t3-code__device_open,mcp__t3-code__device_screenshot,mcp__t3-code__device_close`.
- `device_list` mostra um simulador iOS ou emulador Android da plataforma pedida, nesta máquina ou num host de
  dispositivos por SSH (ex.: um Mac remoto). Anote `hostId` e `deviceId`.
- Se a plataforma não estiver disponível (Linux sem Mac para iOS, nenhum emulador Android), **avise e pare**. Não
  teste a versão web no lugar do app.
- Build de teste apontando para o backend isolado (URL da API de teste embutida no build ou na configuração do
  Expo). Confira a URL antes; um app de teste que fala com a API de produção estraga a rodada e os dados reais.

## Build e instalação (só o orquestrador)
- Pode usar o que o projeto já usa: `eas build --profile <teste>`/`expo run:ios|android`, `xcodebuild`,
  `./gradlew assembleDebug`, `xcrun simctl install`, `adb install`, Metro, `adb reverse`, logs. Isso é preparação.
- Prova do apontamento: bundle id/pacote, versão e build instalados, commit do build e URL da API de teste.
- Para a pessoa começar do zero: desinstale e instale de novo (ou limpe os dados do app) antes da primeira persona.

## Como abrir o produto (testador)
1. `device_open` com o `hostId` e o `deviceId` que o orquestrador passou. Ele devolve um comando `agent-device`
   amarrado àquele aparelho. Se perder o comando, chame `device_open` de novo.
2. Com esse comando: `open <app>` primeiro (as leituras, capturas e toques precisam do app aberto). `help <comando>`
   lista as opções; consulte antes de adivinhar.
3. Uma persona por vez no mesmo aparelho: sair da conta pela tela (como um humano faria) antes de trocar de pessoa.
   Se o app não tiver "Sair", isso é achado.

## Como ler a tela
- O snapshot/leitura de tela do comando `agent-device` (ver `help`) para saber o que há e onde tocar.
- `device_screenshot` para olhar a tela como imagem.

## Como agir
- Toque, digitação, rolagem, voltar, alertas do sistema, permissões, deep link: tudo pelo comando `agent-device`
  devolvido por `device_open`.
- Permissões do sistema (câmera, notificações, localização): responda como uma pessoa comum (primeiro "Permitir";
  numa segunda persona, teste "Não permitir" e veja se o app explica o que perdeu).

## Evidência
- Captura do comando `agent-device` (ou `device_screenshot`) salva em `{{PASTA}}/evidencias/NN-pessoa-o-que.png`,
  com caminho absoluto, mais o texto exato da tela.
- Gravação de vídeo quando o problema é de movimento ou demora (se o `help` oferecer).

## Passadas de acessibilidade e tamanho
- Fonte grande (tamanho de texto máximo ou próximo dele) e tema escuro, quando o sistema permitir mudar pelo
  comando `agent-device`. Se só der por fora (ajuste de sistema), o orquestrador ajusta antes da passada e
  registra no relatório.
- Aparelho pequeno, se houver um disponível na lista; senão, registre em "o que não foi testado".
- Teclado aberto cobrindo campo ou botão; rotação, se o app permitir paisagem.

## Proibido neste meio
- Para o testador: `xcrun simctl`, `idb`, `adb`, ssh ou scripts que os envolvam para tocar, digitar, abrir link,
  mudar ajuste ou capturar. Tudo isso vai pelo `agent-device`.
- Ler o banco do app, o AsyncStorage/keychain, logs do Metro ou do dispositivo.
- Chamar a API do app direto.
- Fechar ou reaproveitar sessão de dispositivo de outra conversa.

## Bloco para o ROTEIRO (copiar para a seção "Ferramentas")

```markdown
1. Aparelho: SOMENTE pelas ferramentas de dispositivo do T3. Carregue com ToolSearch
   `select:mcp__t3-code__device_open,mcp__t3-code__device_screenshot,mcp__t3-code__device_close`.
   - `device_open` com hostId `{{HOST_ID}}` e deviceId `{{DEVICE_ID}}`. Ele devolve um comando `agent-device`:
     use esse comando para tudo (abrir o app com `open {{APP}}`, tocar, digitar, alertas, ajustes, capturas).
     `help <comando>` mostra as opções.
   - `device_screenshot` para olhar a tela. Capturas em {{PASTA}}/evidencias/ com o nome `NN-pessoa-o-que.png`.
   - Uma pessoa por vez: saia da conta pela tela antes de trocar.
   - Passada com fonte grande e tema escuro nas telas principais, se o aparelho permitir.
   - Proibido: simctl, idb, adb, ssh, ler dados internos do app, chamar a API.
```

## Linha "Lembre" do prompt do testador
`só pelo aparelho, com device_open (hostId X, deviceId Y) e o comando agent-device que ele devolve; nada de simctl, adb, idb ou ssh`
