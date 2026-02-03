# 1. Defina o caminho do script que você deseja que seja executado
$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$CaminhoDoSeuScript = Join-Path $ScriptPath "zeca-play.bat"

# 2. Nome da tarefa
$NomeDaTarefa = "ExecutarAoConectarFone"

# 3. Define o gatilho baseado no Event Log de Áudio do Windows
# Log: Microsoft-Windows-Audio/Operational | Source: Microsoft-Windows-Audio | Event ID: 2
$GatilhoEvento = Get-WinEvent -LogName "Microsoft-Windows-Audio/Operational" -MaxEvents 1 | Select-Object -First 1
$Query = @"
<QueryList>
  <Query Id="0" Path="Microsoft-Windows-Audio/Operational">
    <Select Path="Microsoft-Windows-Audio/Operational">*[System[(EventID=2)]]</Select>
  </Query>
</QueryList>
"@

# 4. Cria a ação e registra a tarefa
$Acao = New-ScheduledTaskAction -Execute $CaminhoDoSeuScript
$Trigger = New-ScheduledTaskTrigger -Event -Subscription $Query

Register-ScheduledTask -TaskName $NomeDaTarefa -Trigger $Trigger -Action $Acao -Description "Roda script ao detectar fone de ouvido" -Force

Write-Host "Tarefa agendada com sucesso!" -ForegroundColor Green