# BlackBox Governance

## BlackBox Governance 2.1.0 Â· Windows x64 pilot Â· 7 December 2026 Â· R5

[Download the English walkthrough (MP4, 2 min 47 s)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox-Governance-Walkthrough-EN.mp4) to explore a sample investigation before installing the software.

**[Download the complete Windows package (ZIP, 58 MB)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance.zip)**

Choose **Extract All**, open **BlackBox Governance** and read [START-HERE.txt](./test/BlackBox%20Governance/START-HERE.txt). Run **build/Instalar-BlackBox-R7.exe** under the same Windows account you used before. R7 installs directly into a verified empty folder when Windows blocks renaming it. Keep your existing history and license files in place.

[Standalone R7 installer (EXE)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance/build/Instalar-BlackBox-R7.exe) · [R7 test report](./test/BlackBox%20Governance/build/Windows-Validation-EN.json) · [Earlier reference PDFs](./test/BlackBox%20Governance/docs/) · [File checksums](./test/BlackBox%20Governance/SHA256SUMS.txt)

The ZIP includes an optional isolated test tool with Portuguese prompts. Run **Testar-BlackBox-R7.exe** beside the installer and check the generated report. **Remove-BlackBox.exe** archives the application and preserves local history and license files. You can update without removing the previous installation.

The unsigned R7 installer passed 37 checks on Windows 10 Pro 22H2 x64, including a locked empty folder, a live update and reinstallation with encrypted history. Windows 11 and the affected computer still require independent testing. Follow your IT team's approval process. For partner activation, select **I have a license** and enter the key supplied privately by VoigtCore.

### AI activity

The fourth card shows actions linked to an AI tool when supporting evidence exists. Otherwise it shows observed Codex turns or actions recorded while an AI process was present. The label identifies the unit. Neither session timing nor process presence establishes who edited a file. Open the card for details. Activity time separates observed turns, overlap with human input and periods without observed input. Gaps remain unclassified.

Interactive setup preselects local Codex session metadata reading when no preference exists. Review the notice before installing. Clear the checkbox to decline. The choice persists across updates and can be changed in Activity time. Unattended setup requires explicit authorization for a new preference. The feature reads local session logs for timing, working directories, model and token counters. It does not authorize signed hooks or background account polling. Other supported AI tools may be detected as processes without turn-level data.

BlackBox supports discovery of resumed sessions, child sessions and large records. Counts may be incomplete where logs are inaccessible or limits are reached. Repeated or cached input contributes to processed token counts. Use the provider's statement to establish billed usage.

| File | SHA-256 |
| --- | --- |
| ZIP | `FA30DE8C5C0C365956BF3CB079E593882CDD3591B16FEC49E63542BBD27251E1` |
| EXE | `7CFCC234813F67210651C4C61CCF5282D5E7969ACC828DBBD907BB37F0A02F7F` |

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
