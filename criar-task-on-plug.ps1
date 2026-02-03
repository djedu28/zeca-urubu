# V3+ - Script PowerShell para criar uma tarefa agendada que executa um script ao conectar um fone de ouvido (Evento ID 65)
# 1. Configurações Iniciais
$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$CaminhoDoSeuScript = Join-Path $ScriptPath "zeca-play.bat"

$NomeDaTarefa = "ExecutarAoConectarFone_ID65"
# 3. Registro da Tarefa no Sistema
$Usuario = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name

# 2. Definição do XML da Tarefa
# O filtro foca no EventID 65 onde o Data Name='NewState' é igual a 1 (Conectado). [[opcional]] pode alterar 'NewState' para 8 (Desconectado)
$taskXml = @"
<?xml version="1.0" encoding="UTF-16"?>
<Task version="1.2" xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task">
  <Triggers>
    <EventTrigger>
      <Enabled>true</Enabled>
      <Subscription>&lt;QueryList&gt;&lt;Query Id="0" Path="Microsoft-Windows-Audio/Operational"&gt;&lt;Select Path="Microsoft-Windows-Audio/Operational"&gt;*[System[(EventID=65)]] and *[EventData[Data[@Name='NewState']='1']]&lt;/Select&gt;&lt;/Query&gt;&lt;/QueryList&gt;</Subscription>
    </EventTrigger>
  </Triggers>
  <Principals>
    <Principal id="Author">
      <UserId>$Usuario</UserId>
      <LogonType>InteractiveToken</LogonType>
      <RunLevel>HighestAvailable</RunLevel>
    </Principal>
  </Principals>
  <Settings>
    <MultipleInstancesPolicy>IgnoreNew</MultipleInstancesPolicy>
    <DisallowStartIfOnBatteries>false</DisallowStartIfOnBatteries>
    <StopIfGoingOnBatteries>false</StopIfGoingOnBatteries>
    <AllowHardTerminate>true</AllowHardTerminate>
    <StartWhenAvailable>false</StartWhenAvailable>
    <RunOnlyIfNetworkAvailable>false</RunOnlyIfNetworkAvailable>
    <IdleSettings>
      <StopOnIdleEnd>true</StopOnIdleEnd>
      <RestartOnIdle>false</RestartOnIdle>
    </IdleSettings>
    <AllowStartOnDemand>true</AllowStartOnDemand>
    <Enabled>true</Enabled>
    <Hidden>false</Hidden>
    <RunOnlyIfIdle>false</RunOnlyIfIdle>
    <WakeToRun>false</WakeToRun>
    <ExecutionTimeLimit>PT72H</ExecutionTimeLimit>
    <Priority>7</Priority>
  </Settings>
  <Actions Context="Author">
    <Exec>
      <Command>$CaminhoDoSeuScript</Command>
    </Exec>
  </Actions>
</Task>
"@

# 3. Registro da Tarefa no Sistema
try {
    Register-ScheduledTask -Xml $taskXml -TaskName $NomeDaTarefa -Force
    Write-Host "Sucesso: Tarefa '$NomeDaTarefa' criada com o filtro de Evento 65." -ForegroundColor Green
} catch {
    Write-Host "Erro ao criar a tarefa: $($_.Exception.Message)" -ForegroundColor Red
}