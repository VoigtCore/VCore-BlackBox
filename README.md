# BlackBox Governance

## BlackBox Governance 2.1.0 Â· Windows x64 pilot Â· 5 December 2026

[Download the English walkthrough (MP4, 2 min 47 s)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox-Governance-Walkthrough-EN.mp4) to explore a sample investigation before installing the software.

**[Download the complete Windows package (ZIP, 57 MB)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance.zip)**

Choose **Extract All**, open **BlackBox Governance**, then read [START-HERE.txt](./test/BlackBox%20Governance/START-HERE.txt). The ZIP includes the installer, four English guides and reports, and file checksums. **If setup previously stopped while closing BlackBox**, run the December 5 installer under the same Windows account. Keep your data folder. This update closes the matching tray and reconnects missing history, recovery and account links. Check your history and license after setup. See START-HERE for recovery steps.

[Standalone installer (EXE, 56 MB)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance/build/VCoreBlackBox2.1.0-en-20261205-windows-x64.exe) Â· [Documentation](./test/BlackBox%20Governance/docs/) Â· [Earlier baseline report](./test/BlackBox%20Governance/docs/BlackBox-Governance-Test-Report-EN.pdf) Â· [December 5 validation results](./test/BlackBox%20Governance/build/Windows-Validation-EN.json)

This unsigned installer passed 26 checks, including an update with BlackBox running, on Windows 10 Pro 22H2 x64. Independent Windows 11 validation is pending. Follow your IT team's software approval process. For partner activation, select **I have a license** and use the key provided privately by VoigtCore.

| File | SHA-256 |
| --- | --- |
| ZIP | `60276B0519F5ABB3586A462151DE41B6B8DA86EA70B7482734B9BB360BDE2AD9` |
| EXE | `E50DA95DDC38CA729D6331EBBB1F7257429F2A30CBEB1B2712D9483CE1E8B6B8` |

**RevisÃ£o:** 7 de novembro de 2026

**Checkout identificado:** 2.1.0

**EstÃ¡gio:** demonstraÃ§Ã£o assistida em Windows; venda aberta nÃ£o aprovada.

## Para que serve

O BlackBox organiza a memÃ³ria operacional local para investigar atividade de agentes de IA. A pessoa responsÃ¡vel comeÃ§a por um intervalo ou sessÃ£o, segue as chamadas e aÃ§Ãµes que tenham evidÃªncia, examina artefatos relacionados e confere o consumo com a fonte que o produziu.

O produto deve responder, de forma simples: o que foi observado, em que horÃ¡rio, por qual fonte, quais arquivos aparecem, o que foi aÃ§Ã£o confirmada e quanto do consumo Ã© medido, estimado ou indisponÃ­vel.

## FunÃ§Ãµes em desenvolvimento

- HistÃ³rico por sessÃ£o, turno, intervalo e dia.
- Atividade e contexto de aplicaÃ§Ã£o observados localmente.
- RelaÃ§Ãµes com arquivos e artefatos quando existe uma referÃªncia de evidÃªncia.
- Tokens por perÃ­odo e saldo de cota da conta em leituras separadas.
- Rankings locais de artefatos e trajetÃ³rias recorrentes.
- Primeiro contato VLP com o VCore Server em perfil de laboratÃ³rio.

Essas funÃ§Ãµes nÃ£o provam que toda a atividade foi capturada. Uma fonte indisponÃ­vel, um intervalo vazio ou um caminho declarado devem continuar identificados como lacunas.

## Estado de lanÃ§amento

A revisÃ£o de lanÃ§amento de 3â€“4 de novembro considera a demonstraÃ§Ã£o assistida adequada, mas mantÃ©m a venda aberta bloqueada. Antes de piloto pago, ainda Ã© preciso repetir numa instalaÃ§Ã£o limpa e licenciada o caminho sessÃ£o â†’ chamada â†’ aÃ§Ã£o â†’ arquivo â†’ evidÃªncia â†’ exportaÃ§Ã£o, inclusive apÃ³s falha de fonte e reinÃ­cio. TambÃ©m faltam reconciliaÃ§Ã£o de cobranÃ§a por provedor e consistÃªncia dos termos comerciais.

## Stack

Node.js no supervisor, API e coletores; React e Vite na interface; SQLite na instalaÃ§Ã£o observada; coleta local de contexto de aplicaÃ§Ãµes e metadados de arquivos. O sistema separa supervisor e pÃ¡gina web. Na homologaÃ§Ã£o, fechar a aba nÃ£o deve parar os coletores; o comando de saÃ­da da bandeja encerra o produto.

## Privacidade e seguranÃ§a

O escopo local pode conter tÃ­tulos de janela, caminhos e metadados de arquivos, nomes de processos e relaÃ§Ãµes temporais. Esses dados podem revelar informaÃ§Ãµes pessoais ou comerciais. A pÃ¡gina [InvestigaÃ§Ã£o, consumo e evidÃªncias](INVESTIGACAO_E_CUSTOS.md) descreve como ler a fonte; [SeguranÃ§a e SQLCipher](SEGURANCA_E_SQLCIPHER.md) diferencia a base ativa do cÃ³digo de desenvolvimento.

NÃ£o use esta versÃ£o para avaliaÃ§Ã£o automÃ¡tica de produtividade, comprovaÃ§Ã£o jurÃ­dica de autoria ou gestÃ£o centralizada entre clientes. O VLP de laboratÃ³rio nÃ£o habilita ingestÃ£o de evidÃªncias.

## PrÃ³ximas validaÃ§Ãµes

1. InstalaÃ§Ã£o limpa em Windows 10 e 11, retomada e saÃ­da pela bandeja.
2. Captura repetÃ­vel de sessÃ£o, chamadas, aÃ§Ãµes e arquivos com cobertura visÃ­vel.
3. Custos reconciliados com uma cobranÃ§a autorizada; cotas e tokens permanecem mÃ©tricas distintas.
4. Backup, recuperaÃ§Ã£o, retenÃ§Ã£o e banco ativo identificados por versÃ£o.
5. ResponsÃ¡vel, polÃ­tica e isolamento organizacional antes de gestÃ£o empresarial.

## Escopo deste repositÃ³rio

Este repositÃ³rio reÃºne a documentaÃ§Ã£o do produto e o instalador do primeiro teste assistido na pasta `test`. O pacote inclui o motor local e componentes JavaScript legÃ­veis. As chaves sÃ£o entregues em canal privado. O estÃ¡gio, as lacunas de cobertura e as condiÃ§Ãµes de lanÃ§amento acima continuam vÃ¡lidos.
