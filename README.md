# BlackBox Governance

## BlackBox Governance 2.1.0 · Windows x64 pilot · 7 December 2026 · R4

[Download the English walkthrough (MP4, 2 min 47 s)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox-Governance-Walkthrough-EN.mp4) to explore a sample investigation before installing the software.

**[Download the complete Windows package (ZIP, 57 MB)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance.zip)**

Choose **Extract All**, open **BlackBox Governance**, then read [START-HERE.txt](./test/BlackBox%20Governance/START-HERE.txt). The ZIP includes the installer, four English guides and reports, and file checksums. **If setup previously stopped while closing BlackBox**, run the December 7 R4 installer under the same Windows account. Keep your data folder. This update closes the matching tray and reconnects missing history, recovery and account links. Check your history and license after setup. See START-HERE for recovery steps.

[Standalone installer (EXE, 57 MB)](https://raw.githubusercontent.com/VoigtCore/VCore-BlackBox/main/test/BlackBox%20Governance/build/VCoreBlackBox2.1.0-en-20261207-r4-windows-x64.exe) · [Documentation](./test/BlackBox%20Governance/docs/) · [Earlier baseline report](./test/BlackBox%20Governance/docs/BlackBox-Governance-Test-Report-EN.pdf) · [R4 validation results](./test/BlackBox%20Governance/build/Windows-Validation-EN.json)

This unsigned installer passed 27 checks, including an update with BlackBox running, on Windows 10 Pro 22H2 x64. Independent Windows 11 validation is pending. Follow your IT team's software approval process. For partner activation, select **I have a license** and use the key provided privately by VoigtCore.

R4 starts quietly at Windows sign-in. Open the desktop shortcut to access the dashboard. The activity grid now uses the summary filter for useful file actions. Session metadata is optional and can be disabled in Activity time. An unavailable AI count indicates missing evidence. See the current validation report for test scope and remaining checks.

| File | SHA-256 |
| --- | --- |
| ZIP | `E3E77D8D3807618F81F1E52747CC33D53AB0AEC612089885D8CB343FCEF5811D` |
| EXE | `1400BA12DD3991A95FA693B0498EB986F03E7EF2835AA03686E44A22702F8D5F` |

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
