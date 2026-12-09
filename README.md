# BlackBox Governance

## BlackBox Governance 2.1.0 · Windows x64 pilot · 9 December 2026 · R9

[Download the English walkthrough (MP4, 2 min 47 s)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox-Governance-Walkthrough-EN.mp4) to explore a sample investigation before installing the software.

**[Download the complete Windows package (ZIP, 58 MB)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance.zip)**

Choose **Extract All**, open **BlackBox Governance** and read [START-HERE.txt](./test/BlackBox%20Governance/START-HERE.txt). Run **build/Instalar-BlackBox-R9.exe** under the same Windows account you used before. R9 preserves native timestamps, resumes interrupted trajectories and reconciles dashboard totals against the full selected period. Keep your existing history and license files in place.

[Standalone R9 installer (EXE)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance/build/Instalar-BlackBox-R9.exe) · [R9 test report](./test/BlackBox%20Governance/build/Windows-Validation-EN.json) · [Earlier reference PDFs](./test/BlackBox%20Governance/docs/) · [File checksums](./test/BlackBox%20Governance/SHA256SUMS.txt)

The ZIP includes an optional isolated test tool with Portuguese prompts. Run **Testar-BlackBox-R9.exe** beside the installer and check the generated report. **Remove-BlackBox.exe** archives the application and preserves local history and license files. You can update without removing the previous installation.

The unsigned R9 installer passed 38 checks on Windows 10 Pro 22H2 x64 in an isolated profile. Back up before upgrading. Recovery starts in batches when the licensed engine runs. Confirm the cursor, pending records and sampled coverage in Core Health. Windows 11 and the affected field computer still require validation. Automatic database segmentation remains disabled pending scale validation. Core-health Telegram alerts require explicit opt-in. Live external delivery was not tested. Follow your IT approval process. Enter partner keys only in the application.

[R9 engineering notes and Windows 11 test instructions](./test/BlackBox%20Governance/Release-Notes-R9-EN.md)

The package includes a two-phase Windows reboot test. Run **build/1-Testar-Antes.cmd**, restart Windows, then run **build/2-Testar-Depois.cmd** with the same Windows account. Share only Resultado-Windows-R9.json. Keep the .local.json file private. The test uses an isolated installation and does not activate a real license.

### AI activity

The fourth card shows actions linked to an AI tool when supporting evidence exists. Otherwise it shows observed Codex turns or actions recorded while an AI process was present. The label identifies the unit. Neither session timing nor process presence establishes who edited a file. Open the card for details. Activity time separates observed turns, overlap with human input and periods without observed input. Gaps remain unclassified.

Interactive setup preselects local Codex session metadata reading when no preference exists. Review the notice before installing. Clear the checkbox to decline. The choice persists across updates and can be changed in Activity time. Unattended setup requires explicit authorization for a new preference. The feature reads local session logs for timing, working directories, model and token counters. It does not authorize signed hooks or background account polling. Other supported AI tools may be detected as processes without turn-level data.

BlackBox supports discovery of resumed sessions, child sessions and large records. Counts may be incomplete where logs are inaccessible or limits are reached. Repeated or cached input contributes to processed token counts. Use the provider's statement to establish billed usage.

| File | SHA-256 |
| --- | --- |
| ZIP | `FA30DE8C5C0C365956BF3CB079E593882CDD3591B16FEC49E63542BBD27251E1` |
| EXE | `8AC90052DC0EAC892EB688DAD984F3EF39C81006FA03F5E5B7010D757DC24ABE` |

**Revisão:** 7 de novembro de 2026

**Checkout identificado:** 2.1.0

**Estágio:** demonstração assistida em Windows; venda aberta não aprovada.

## Para que serve

O BlackBox organiza a memória operacional local para investigar atividade de agentes de IA. A pessoa responsável começa por um intervalo ou sessão, segue as chamadas e ações que tenham evidência, examina artefatos relacionados e confere o consumo com a fonte que o produziu.

O produto deve responder, de forma simples: o que foi observado, em que horário, por qual fonte, quais arquivos aparecem, o que foi ação confirmada e quanto do consumo é medido, estimado ou indisponível.

## Funções em desenvolvimento

- Histórico por sessão, turno, intervalo e dia.
- Atividade e contexto de aplicação observados localmente.
- Relações com arquivos e artefatos quando existe uma referência de evidência.
- Tokens por período e saldo de cota da conta em leituras separadas.
- Rankings locais de artefatos e trajetórias recorrentes.
- Primeiro contato VLP com o VCore Server em perfil de laboratório.

Essas funções não provam que toda a atividade foi capturada. Uma fonte indisponível, um intervalo vazio ou um caminho declarado devem continuar identificados como lacunas.

## Estado de lançamento

A revisão de lançamento de 3–4 de novembro considera a demonstração assistida adequada, mas mantém a venda aberta bloqueada. Antes de piloto pago, ainda é preciso repetir numa instalação limpa e licenciada o caminho sessão → chamada → ação → arquivo → evidência → exportação, inclusive após falha de fonte e reinício. Também faltam reconciliação de cobrança por provedor e consistência dos termos comerciais.

## Stack

Node.js no supervisor, API e coletores; React e Vite na interface; SQLite na instalação observada; coleta local de contexto de aplicações e metadados de arquivos. O sistema separa supervisor e página web. Na homologação, fechar a aba não deve parar os coletores; o comando de saída da bandeja encerra o produto.

## Privacidade e segurança

O escopo local pode conter títulos de janela, caminhos e metadados de arquivos, nomes de processos e relações temporais. Esses dados podem revelar informações pessoais ou comerciais. A página [Investigação, consumo e evidências](INVESTIGACAO_E_CUSTOS.md) descreve como ler a fonte; [Segurança e SQLCipher](SEGURANCA_E_SQLCIPHER.md) diferencia a base ativa do código de desenvolvimento.

Não use esta versão para avaliação automática de produtividade, comprovação jurídica de autoria ou gestão centralizada entre clientes. O VLP de laboratório não habilita ingestão de evidências.

## Próximas validações

1. Instalação limpa em Windows 10 e 11, retomada e saída pela bandeja.
2. Captura repetível de sessão, chamadas, ações e arquivos com cobertura visível.
3. Custos reconciliados com uma cobrança autorizada; cotas e tokens permanecem métricas distintas.
4. Backup, recuperação, retenção e banco ativo identificados por versão.
5. Responsável, política e isolamento organizacional antes de gestão empresarial.

## Escopo deste repositório

Este repositório reúne a documentação do produto e o instalador do primeiro teste assistido na pasta `test`. O pacote inclui o motor local e componentes JavaScript legíveis. As chaves são entregues em canal privado. O estágio, as lacunas de cobertura e as condições de lançamento acima continuam válidos.
