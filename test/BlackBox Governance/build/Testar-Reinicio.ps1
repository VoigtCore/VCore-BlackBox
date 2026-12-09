[CmdletBinding()]
param([ValidateSet('Antes','Depois')][string]$Fase='Antes')
$ErrorActionPreference='Stop'
$statePath=Join-Path $PSScriptRoot 'Reinicio-R9.local.json'
$resultPath=Join-Path $PSScriptRoot 'Resultado-Windows-R9.json'
$manifest=Get-Content -LiteralPath (Join-Path $PSScriptRoot 'build-manifest.json') -Raw|ConvertFrom-Json
$installer=Join-Path $PSScriptRoot 'Instalar-BlackBox-R9.exe'
if((Get-FileHash -LiteralPath $installer).Hash -ne $manifest.sha256){throw 'Instalador diferente do manifesto.'}
$os=Get-CimInstance Win32_OperatingSystem
$boot=$os.LastBootUpTime.ToUniversalTime().ToString('o')
$owner=[Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$checks=[ordered]@{installerHash=$true;windows11=([int]$os.BuildNumber -ge 22000);bootChanged=$false;encryptedHistory=$false;sqliteIntegrity=$false}
$original=@{}
$names=@('VCORE_BLACKBOX_INSTALL_ROOT','VCORE_BLACKBOX_DATA_ROOT','VCORE_TEST_PROFILE_ROOT','VCORE_RC_AUTOMATION','CAIXA_PRETA_ROOT','BLACKBOX_DATABASE_KEY_ROOT','BLACKBOX_DATABASE_PATH','BLACKBOX_COMMERCE_KEYRING_PATH','BLACKBOX_DATABASE_READ_ONLY','TELEGRAM_TOKEN','TELEGRAM_BOT_TOKEN','TELEGRAM_CHAT_ID','VCORE_TRACE_VLP_TRANSPORT','TELEGRAM_GOVERNANCE_POLLING')
foreach($name in $names){$original[$name]=[Environment]::GetEnvironmentVariable($name,'Process');[Environment]::SetEnvironmentVariable($name,$null,'Process')}
try{
 if($Fase -eq 'Antes'){
  if(Test-Path -LiteralPath $statePath){throw 'Ja existe um ensaio. Conclua com -Fase Depois ou arquive o arquivo .local.json antes de iniciar outro.'}
  $root=Join-Path $env:TEMP ('BB-RemoveQA-'+[guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory -Force $root | Out-Null
 }else{
  $saved=Get-Content -LiteralPath $statePath -Raw|ConvertFrom-Json
  if($saved.owner -ne $owner -or $saved.sha256 -ne $manifest.sha256){throw 'Conta ou versao diferente do primeiro ensaio.'}
  if([DateTime]$boot -le [DateTime]$saved.boot){throw 'Reinicie o Windows usando Reiniciar, depois repita -Fase Depois.'}
  $root=[IO.Path]::GetFullPath($saved.root)
  $tmp=[IO.Path]::GetFullPath($env:TEMP).TrimEnd('\')+'\'
  if(!$root.StartsWith($tmp,[StringComparison]::OrdinalIgnoreCase) -or [IO.Path]::GetFileName($root) -notmatch '^BB-RemoveQA-[a-f0-9]{32}$'){throw 'Diretorio do ensaio invalido.'}
  $checks.bootChanged=$true
 }
 $env:VCORE_BLACKBOX_INSTALL_ROOT=Join-Path $root 'Programs\VCoreBlackBox'
 $env:VCORE_BLACKBOX_DATA_ROOT=Join-Path $root 'VoigtCore\BlackBox'
 $env:VCORE_TEST_PROFILE_ROOT=Join-Path $root 'Profile'
 $env:VCORE_RC_AUTOMATION='1'
 $env:CAIXA_PRETA_ROOT=$env:VCORE_BLACKBOX_INSTALL_ROOT
 $env:BLACKBOX_DATABASE_KEY_ROOT=Join-Path $env:VCORE_BLACKBOX_DATA_ROOT 'memory'
 if($Fase -eq 'Antes'){
  $p=Start-Process -FilePath $installer -ArgumentList '--silent --codex-metadata=decline' -WindowStyle Hidden -PassThru -Wait
  if($p.ExitCode){throw 'Instalacao de teste falhou. Preserve o install.log da pasta de ensaio.'}
 }
 $node=Join-Path $env:CAIXA_PRETA_ROOT 'runtime\node22\node-v22.23.2-win-x64\node.exe'
 $db=Join-Path $env:BLACKBOX_DATABASE_KEY_ROOT 'blackbox.db'
 if($Fase -eq 'Depois' -and (Get-FileHash -LiteralPath $db).Hash -ne $saved.dbHash){throw 'Banco de teste mudou entre as etapas. Investigue antes de continuar.'}
 $program=Join-Path $root 'read-verify.mjs'
 @'
import {pathToFileURL} from 'node:url';
import path from 'node:path';
const {default:DB}=await import(pathToFileURL(path.join(process.env.CAIXA_PRETA_ROOT,'shared/database.js')));
const db=new DB(process.argv[2],{readonly:true,fileMustExist:true});db.pragma('query_only=ON');
if(!db.pragma('cipher_version',{simple:true})||db.pragma('quick_check',{simple:true})!=='ok')throw Error('DATABASE_INVALID');
db.prepare('SELECT count(*) FROM catalog_actions').get();db.close();console.log('SQLCIPHER_PASS');
'@ | Set-Content -LiteralPath $program -Encoding utf8
 $r=& $node $program $db
 if($LASTEXITCODE -or $r -notcontains 'SQLCIPHER_PASS'){throw 'Falha ao verificar SQLCipher.'}
 $checks.encryptedHistory=$true;$checks.sqliteIntegrity=$true
 if($Fase -eq 'Antes'){
  [ordered]@{owner=$owner;root=$root;boot=$boot;sha256=$manifest.sha256;dbHash=(Get-FileHash -LiteralPath $db).Hash}|ConvertTo-Json|Set-Content -LiteralPath $statePath -Encoding utf8
 }
 [ordered]@{revision='R9';phase=$Fase;status=if($Fase -eq 'Antes'){'AWAITING_REBOOT'}elseif($checks.windows11){'PASS'}else{'PASS_WINDOWS10_ONLY'};checks=$checks;windowsBuild=$os.BuildNumber;observedAt=(Get-Date).ToUniversalTime().ToString('o');limitations=@('No real license activation','No physical reboot is claimed during the first phase','Native acquisition and licensed application launch require separate validation')}|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $resultPath -Encoding utf8
 if($Fase -eq 'Antes'){Write-Host 'Primeira etapa concluida. Reinicie o Windows e execute este arquivo com -Fase Depois.'}else{Write-Host 'Ensaio de reinicio concluido. Envie somente Resultado-Windows-R9.json. O arquivo .local.json e os logs sao privados.'}
}finally{
 foreach($name in $names){[Environment]::SetEnvironmentVariable($name,$original[$name],'Process')}
}
